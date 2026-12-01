"""Hybrid AI (Bayes Opponent Predictor + Q-Learning) for Ikemen GO (th123_Meirin).

Reads live P1/P2 telemetry from ``shared_telemetry.json`` (written by
``external/mods/shared_telemetry.lua``), predicts the opponent's next behavior
using Laplace-smoothed conditional probabilities, combines that with a Q-table
trained from HP/guard rewards, and sends keyboard inputs via ``pynput``.

Includes:
- Hong Meiling (th123_Meirin) skill & Spell Card actions with Power gating.
- Automatic pause on macOS when Ikemen GO is not the frontmost window.
"""

from __future__ import annotations

import argparse
import json
import os
import random
import subprocess
import sys
import tempfile
import time
from pathlib import Path
from typing import Any, Callable

# ============================================================================
# 1. Constants & Key Mappings (aligned with save/config.ini & Meirin.cmd)
# ============================================================================

ACTIONS: list[str] = [
    "IDLE",
    "APPROACH",
    "RETREAT_GUARD",
    "CROUCH_GUARD",
    "JUMP_FWD",
    "HIGH_JUMP_BACK",
    "HIGH_JUMP_FWD",
    "BACKDASH",
    "AIR_FLY_BACK",
    "AIR_SHOOT_B",
    "AIR_SHOOT_C",
    "ATK_A",
    "ATK_B",
    "ATK_C",
    "ATK_6C",
    "COMBO_AAA",
    "COMBO_KOUHOU",
    "COMBO_SUPER",
    "SPECIAL_HOUHA",
    "SPECIAL_KOUHOU",
    "SPECIAL_REKKOKEN",
    "SPELL_LV1",
    "SPELL_MAX",
    "GUARD_COUNTER",
    "BORDER_ESCAPE",
    # v5: the remaining skill inputs, stance-B air skills and the other spell cards.
    # Which move an input gives depends on Meirin's skill stance (Meirin_profile.txt):
    #   input  stance A (colour 1-5)        stance B (colour 6-12)
    #   236    Houha 1000/1010              Colorful Rain 1040/1050 (air 1045/1055)
    #   623    Kouhou 1100/1110             Tiger's Strength 1140 (623C: nothing)
    #   214    Rakkouho dash 1200/1210      Descending Flower Kick 1240/1250 (air 1245/1255)
    #   22     Earth-Shaking Stomp 1300/1310  Heavenly Dragon Kick 1340/1350
    "SKILL_236C",
    "SKILL_623C",
    "SKILL_214C",
    "SKILL_22B",
    "SKILL_22C",
    "AIR_DIVE_KICK",  # air 214B, stance B: flip up then heel-drop (1245)
    "AIR_RAIN",  # air 236B, stance B: Colorful Rain from the air (1045)
    "SPELL_4Y",  # 4+y  Colorful Wind Chimes 2200
    "SPELL_6Y",  # 6+y  Star Pulse Bullet 2300
    "SPELL_2Y",  # 2+y  Great Peng Fist 2400
    "SPELL_4Z",  # 4+z  Colorful Chaotic Dance 2800
    "SPELL_6Z",  # 6+z  Earth-Turning Star Pulse Bullet 2900
]

# Power requirements verified in chars/th123_Meirin/Meirin.cmd
SPELL_POWER_COST: dict[str, float] = {
    "GUARD_COUNTER": 1000.0,
    "SPELL_LV1": 2000.0,
    "SPELL_MAX": 4000.0,
    "COMBO_SUPER": 5000.0,
    "SPELL_4Y": 3000.0,
    "SPELL_6Y": 3000.0,
    "SPELL_2Y": 3000.0,
    "SPELL_4Z": 5000.0,
    "SPELL_6Z": 5000.0,
}

# Spirit gauge (fvar(10), telemetry "spirit") needed: every B/C shot and skill checks
# fvar(10) >= 220 in Meirin.cmd. Pressing them with less does nothing.
SPIRIT_COST: dict[str, float] = {
    action: 220.0
    for action in (
        "ATK_B", "ATK_C", "ATK_6C", "AIR_SHOOT_B", "AIR_SHOOT_C",
        "SPECIAL_HOUHA", "SPECIAL_KOUHOU", "SPECIAL_REKKOKEN",
        "SKILL_236C", "SKILL_623C", "SKILL_214C", "SKILL_22B", "SKILL_22C",
        "AIR_DIVE_KICK", "AIR_RAIN",
    )
}

# v5.4 Spirit guess for telemetry without "spirit" (the teacher's schema 1): a Spirit move pressed
# with ctrl that does not start any move within SPIRIT_CHECK_SEC means "no Spirit" -> no Spirit
# moves for SPIRIT_COOLDOWN_SEC (the gauge refills over time).
SPIRIT_CHECK_SEC: float = 0.35
SPIRIT_COOLDOWN_SEC: float = 1.2


class SpiritGuess:
    """Guess the hidden Spirit gauge from whether Spirit moves actually come out."""

    def __init__(self) -> None:
        self.pending: tuple[float, int] | None = None  # (press time, state_no at press)
        self.blocked_until: float = 0.0
        self.fails = 0

    def blocked(self, now: float) -> bool:
        return now < self.blocked_until

    def on_press(self, action: str, now: float, self_snap: dict[str, Any]) -> None:
        if action in SPIRIT_COST and bool(self_snap.get("ctrl")) and str(self_snap.get("move_type") or "I") != "H":
            self.pending = (now, int(self_snap.get("state_no") or 0))

    def on_poll(self, now: float, self_snap: dict[str, Any]) -> None:
        if self.pending is None:
            return
        pressed_at, start_state = self.pending
        state_no = int(self_snap.get("state_no") or 0)
        move = str(self_snap.get("move_type") or "I")
        if move == "H":
            self.pending = None  # got hit: says nothing about Spirit
        elif move == "A" or (state_no != start_state and state_no >= 200):
            self.pending = None  # the move came out
        elif now - pressed_at > SPIRIT_CHECK_SEC:
            self.pending = None
            self.blocked_until = now + SPIRIT_COOLDOWN_SEC
            self.fails += 1

    def reset(self) -> None:
        self.pending = None
        self.blocked_until = 0.0


# Skill-stance gating (see the table in ACTIONS)
STANCE_B_ONLY_ACTIONS: set[str] = {"AIR_DIVE_KICK", "AIR_RAIN"}
STANCE_A_ONLY_ACTIONS: set[str] = {"SKILL_623C"}
# Inputs whose move changes in stance B; their hand-written A-stance bonuses are skipped there
STANCE_REMAPPED_ACTIONS: set[str] = {"SPECIAL_HOUHA", "SPECIAL_KOUHOU", "SPECIAL_REKKOKEN", "COMBO_KOUHOU"}

# Actions only legal during blockstun (States 150-159)
BLOCKSTUN_ONLY_ACTIONS: set[str] = {"GUARD_COUNTER", "BORDER_ESCAPE"}

# Air-only and air-legal action sets (Meirin Flight State 907, J2B State 730, JC State 750)
AIR_ONLY_ACTIONS: set[str] = {"AIR_FLY_BACK", "AIR_SHOOT_B", "AIR_SHOOT_C", "AIR_DIVE_KICK", "AIR_RAIN"}
AIR_LEGAL_ACTIONS: set[str] = AIR_ONLY_ACTIONS | {"RETREAT_GUARD", "IDLE", "BORDER_ESCAPE"}

# Offensive & melee-range action sets for whiff penalty and range scoring
OFFENSIVE_ACTIONS: set[str] = {
    "ATK_A",
    "ATK_B",
    "ATK_C",
    "ATK_6C",
    "AIR_SHOOT_B",
    "AIR_SHOOT_C",
    "COMBO_AAA",
    "COMBO_KOUHOU",
    "COMBO_SUPER",
    "SPECIAL_HOUHA",
    "SPECIAL_KOUHOU",
    "SPECIAL_REKKOKEN",
    "SPELL_LV1",
    "SPELL_MAX",
    "SKILL_236C",
    "SKILL_623C",
    "SKILL_214C",
    "SKILL_22B",
    "SKILL_22C",
    "AIR_DIVE_KICK",
    "AIR_RAIN",
    "SPELL_4Y",
    "SPELL_6Y",
    "SPELL_2Y",
    "SPELL_4Z",
    "SPELL_6Z",
}
MELEE_ONLY_ACTIONS: set[str] = {
    "ATK_A",
    "COMBO_AAA",
    "COMBO_KOUHOU",
    "COMBO_SUPER",
    "SPECIAL_KOUHOU",
    "SPECIAL_REKKOKEN",
}

# Max seconds to wait for an active animation/combo to finish before updating Q
MAX_BUSY_WAIT_SEC: float = 1.0

# --- v4 Opponent Book / safe-commit / reflex settings ---
NEAR_BUCKETS: tuple[str, ...] = ("POINT_BLANK", "CLOSE")
# ~10+ frame startup moves that a jab stuffs (measured in ai_state_reader.log: 22-26% interrupted).
# Kouhou (State 1100) has NO NotHitBy in Meirin_Skill.st, so it is not a safe reversal.
SLOW_ACTIONS: set[str] = {
    "SPECIAL_HOUHA", "SPECIAL_KOUHOU", "SPECIAL_REKKOKEN", "ATK_6C", "ATK_C",
    "SKILL_236C", "SKILL_623C", "SKILL_214C", "SKILL_22B", "SKILL_22C",
}
# Reflex candidate sets. Backdash (State 105) and Spell (y -> State 2000) are invulnerable.
REFLEX_CANDIDATES: dict[str, set[str]] = {
    "BLOCKSTUN": {"GUARD_COUNTER", "BORDER_ESCAPE", "CROUCH_GUARD", "RETREAT_GUARD"},
    "RECOVER": {"BACKDASH", "SPELL_LV1", "RETREAT_GUARD", "CROUCH_GUARD", "HIGH_JUMP_BACK"},
    "PUNISH": {"ATK_A", "ATK_B", "COMBO_AAA", "COMBO_KOUHOU", "COMBO_SUPER", "SPELL_LV1"},
    # v5.3: opponent jumping/diving in. Air attacks are overheads, so stand guard only (no CROUCH_GUARD).
    "ANTI_AIR": {"RETREAT_GUARD", "BACKDASH", "SPELL_LV1", "ATK_A"},
}
# v5.3 jump-in defence. Measured vs Chirno: 31 of 43 combo openers were air attacks (630) or the
# rising/dropping attack (1110->1115), mostly while Meirin was in Houha (25f) or an air shot (16-18f).
INCOMING_RANGE_PX: float = 200.0  # centre distance at which an airborne, closing opponent counts as a threat
INCOMING_MIN_CLOSE_PX: float = 0.5  # gap must shrink by at least this much between two polls
RISK_LIMIT: float = 0.45  # P(opponent attacks next) above this blocks slow moves up close
INTERRUPT_LIMIT: float = 0.35  # learned interrupt rate above this blocks a slow move up close
MIN_BOOK_SAMPLES: int = 10  # use the per-opponent prediction once a context has this many samples
MOVE_PRIOR_WEIGHT: float = 4.0
CATEGORY_SHRINK: float = 2.0
MOVE_SHRINK: float = 3.0

ENEMY_CATEGORIES: list[str] = ["ATTACK", "HIT", "AIR", "IDLE"]

# Consecutive guard/retreat steps (~0.1s each) before offense is forced
GUARD_STREAK_LIMIT: int = 8

# Common MUGEN/Ikemen GO guard-hit states (stand/crouch/air blockstun)
GUARD_HIT_STATES: set[int] = {150, 151, 152, 153, 154, 155, 156, 157, 158, 159}
AIR_FALL_RECOVERY_STATES: set[int] = {5050}
WAKEUP_STATES: set[int] = {5120}
ENEMY_DOWN_STATES: set[int] = {5100, 5101, 5110, 5120}

BASE_DIR = Path(__file__).resolve().parent
DEFAULT_TELEMETRY_PATH = BASE_DIR / "shared_telemetry.json"
DEFAULT_MODEL_PATH = BASE_DIR / "ai_model.json"
DEFAULT_BOOK_PATH = BASE_DIR / "opponent_profiles.json"

# --- v5.2 Frame data: what each of Meirin's moves can do (built by build_frame_data.py) ---
FRAME_DATA_PATH = BASE_DIR / "meirin_frame_data.json"
SLOW_STARTUP_FRAMES = 9  # a move needing this many frames or more gets stuffed by a 5-frame jab
RANGE_MARGIN_PX = 15.0  # slack on top of the measured reach before a move counts as out of range


def load_frame_data(path: Path) -> dict[str, Any] | None:
    """Read meirin_frame_data.json; None (old behaviour) if it is missing or broken."""
    try:
        return json.loads(path.read_text(encoding="utf-8"))
    except (OSError, json.JSONDecodeError):
        return None


FRAME_DATA = load_frame_data(FRAME_DATA_PATH)


def move_frames(action: str, stance: str, frame_data: dict[str, Any] | None = None) -> dict[str, Any] | None:
    """Frame data of the move this action gives in this stance: startup, hitbox_startup, total, reach."""
    data = frame_data if frame_data is not None else FRAME_DATA
    if not data:
        return None
    state = data.get("actions", {}).get(stance, {}).get(action)
    return data.get("states", {}).get(str(state)) if state is not None else None


def can_reach(action: str, stance: str, dist: float, frame_data: dict[str, Any] | None = None) -> bool:
    """False only when the frame data says this move cannot reach `dist` (centre-to-centre px)."""
    frames = move_frames(action, stance, frame_data)
    return frames is None or dist <= float(frames["reach"]) + RANGE_MARGIN_PX


def slow_actions_from(frame_data: dict[str, Any] | None) -> set[str]:
    """Ground attacks whose startup is SLOW_STARTUP_FRAMES or more in either stance (spells excluded:
    Spell Lv1 is our invulnerable escape)."""
    if not frame_data:
        return set(SLOW_ACTIONS)
    slow = set()
    for action in OFFENSIVE_ACTIONS - AIR_ONLY_ACTIONS:
        if action.startswith("SPELL"):
            continue
        for stance in ("A", "B"):
            frames = move_frames(action, stance, frame_data)
            if frames and frames.get("startup") is not None and frames["startup"] >= SLOW_STARTUP_FRAMES:
                slow.add(action)
    return slow


def punish_window(enemy_snap: dict[str, Any]) -> int | None:
    """Frames left before the opponent can act, while it is finishing a move (no ctrl, not being hit).
    Needs telemetry schema 3 (anim_time); None when unknown."""
    anim_time = enemy_snap.get("anim_time")
    if anim_time is None or bool(enemy_snap.get("ctrl")) or str(enemy_snap.get("move_type") or "I") == "H":
        return None
    return max(0, -int(anim_time))


def punish_candidates(actions: list[str], stance: str, dist: float, window: int) -> list[str]:
    """Attacks whose own hit box comes out within `window` frames and that reach `dist`."""
    fast = []
    for action in actions:
        frames = move_frames(action, stance)
        if (
            action in OFFENSIVE_ACTIONS
            and frames is not None
            and frames.get("hitbox_startup") is not None
            and frames["hitbox_startup"] <= window
            and dist <= float(frames["reach"]) + RANGE_MARGIN_PX
        ):
            fast.append(action)
    return fast


SLOW_ACTIONS = slow_actions_from(FRAME_DATA)

# Symbolic key definitions; Key.* tokens are resolved lazily when pynput loads.
# v5.4: read from the game's own save/config.ini, so the bot presses whatever keys the game on THIS
# machine uses (the tournament PC will likely have the defaults). Missing file/entries -> engine defaults.
KEY_FIELDS: tuple[str, ...] = ("up", "down", "left", "right", "a", "b", "c", "x", "y", "z")
# Ikemen GO 1.0 built-in defaults (strings in the engine binary: [Keys_P1] / [Keys_P2])
ENGINE_DEFAULT_KEYS: dict[int, dict[str, str]] = {
    1: {"up": "UP", "down": "DOWN", "left": "LEFT", "right": "RIGHT",
        "a": "z", "b": "x", "c": "c", "x": "a", "y": "s", "z": "d"},
    2: {"up": "i", "down": "k", "left": "j", "right": "l",
        "a": "f", "b": "g", "c": "h", "x": "r", "y": "t", "z": "y"},
}
CONFIG_SPECIAL_KEYS: dict[str, str] = {"UP": "KEY_UP", "DOWN": "KEY_DOWN", "LEFT": "KEY_LEFT", "RIGHT": "KEY_RIGHT"}
GAME_CONFIG_PATH = BASE_DIR / "save" / "config.ini"


def config_key_to_token(value: str) -> str | None:
    """Ikemen config key name -> our token ('UP' -> 'KEY_UP', 'U' -> 'u'); None if unsupported."""
    v = value.strip()
    if v.upper() in CONFIG_SPECIAL_KEYS:
        return CONFIG_SPECIAL_KEYS[v.upper()]
    if len(v) == 1 and v.isalnum():
        return v.lower()
    return None


def load_key_specs(config_path: Path) -> tuple[dict[int, dict[str, str]], str]:
    """Key map for P1/P2 from the game's config.ini [Keys_P1]/[Keys_P2]; returns (specs, source)."""
    sections: dict[int, dict[str, str]] = {1: {}, 2: {}}
    try:
        current = None
        for raw in config_path.read_text(encoding="utf-8", errors="replace").splitlines():
            line = raw.split(";")[0].strip()
            if line.startswith("["):
                current = {"[keys_p1]": 1, "[keys_p2]": 2}.get(line.lower())
            elif current and "=" in line:
                k, v = (part.strip() for part in line.split("=", 1))
                sections[current][k.lower()] = v
        source = str(config_path)
    except OSError:
        source = "engine defaults (config.ini not found)"
    specs: dict[int, dict[str, str]] = {}
    for slot in (1, 2):
        specs[slot] = {}
        for field in KEY_FIELDS:
            token = config_key_to_token(sections[slot].get(field, ""))
            specs[slot][field] = token or config_key_to_token(ENGINE_DEFAULT_KEYS[slot][field]) or ""
    return specs, source


PLAYER_KEY_SPECS, KEY_SPEC_SOURCE = load_key_specs(GAME_CONFIG_PATH)

# macOS ANSI physical virtual keycodes so inputs work regardless of Thai/English layout
MAC_ANSI_VK: dict[str, int] = {
    "a": 0, "s": 1, "d": 2, "f": 3, "h": 4, "g": 5, "z": 6, "x": 7, "c": 8, "v": 9,
    "b": 11, "q": 12, "w": 13, "e": 14, "r": 15, "y": 16, "t": 17, "1": 18, "2": 19,
    "3": 20, "4": 21, "6": 22, "5": 23, "9": 25, "7": 26, "8": 28, "0": 29, "o": 31,
    "u": 32, "i": 34, "p": 35, "l": 37, "j": 38, "k": 40, "n": 45, "m": 46,
}


# ============================================================================
# 2. Window Focus Check, Telemetry Reader & State Discretizer
# ============================================================================

def is_game_focused(target_keywords: tuple[str, ...] = ("ikemen", "i.k.e.m.e.n")) -> bool:
    """Return True if Ikemen GO is the frontmost window (macOS and Windows; other systems: always True)."""
    if sys.platform == "win32":
        # v5.4: Windows title of the foreground window via user32 (no extra packages needed)
        try:
            import ctypes

            user32 = ctypes.windll.user32
            hwnd = user32.GetForegroundWindow()
            length = user32.GetWindowTextLengthW(hwnd)
            buf = ctypes.create_unicode_buffer(length + 1)
            user32.GetWindowTextW(hwnd, buf, length + 1)
            title = buf.value.lower()
            return any(k in title for k in target_keywords)
        except Exception:
            return True  # cannot tell: do not block the bot
    if sys.platform != "darwin":
        return True
    try:
        front = subprocess.run(
            ["lsappinfo", "front"],
            capture_output=True,
            text=True,
            timeout=1.0,
            check=False,
        )
        asn = front.stdout.strip()
        if not asn:
            return True
        info = subprocess.run(
            ["lsappinfo", "info", "-only", "name", asn],
            capture_output=True,
            text=True,
            timeout=1.0,
            check=False,
        )
        if info.returncode != 0:
            return True
        app_name = info.stdout.lower()
        return any(kw in app_name for kw in target_keywords)
    except Exception:
        return True


def has_input_permission() -> bool:
    """Return False on macOS when this process may not send keys (Accessibility not granted).

    Without it, pynput key presses are dropped silently and the bot plays a whole
    match without moving. The permission belongs to the app that launched Python
    (Terminal, iTerm, VS Code, ...), not to Python itself.
    """
    if sys.platform != "darwin":
        return True
    try:
        import ctypes
        import ctypes.util

        lib = ctypes.cdll.LoadLibrary(ctypes.util.find_library("ApplicationServices"))
        lib.AXIsProcessTrusted.restype = ctypes.c_bool
        return bool(lib.AXIsProcessTrusted())
    except Exception:
        return True


def read_telemetry(path: Path) -> tuple[dict[str, Any] | None, float | None, str | None]:
    """Safely read shared_telemetry.json without crashing on partial writes."""
    try:
        stat = path.stat()
        raw = path.read_text(encoding="utf-8").strip()
        if not raw:
            return None, stat.st_mtime, "empty telemetry file"
        data = json.loads(raw)
        if not isinstance(data, dict) or "p1" not in data or "p2" not in data:
            return None, stat.st_mtime, "missing p1/p2 fields"
        if not isinstance(data["p1"], dict) or not isinstance(data["p2"], dict):
            return None, stat.st_mtime, "invalid p1/p2 snapshot"
        return data, stat.st_mtime, None
    except (OSError, json.JSONDecodeError, ValueError) as exc:
        return None, None, str(exc)


def extract_players(data: dict[str, Any], player_slot: int) -> tuple[dict[str, Any], dict[str, Any]]:
    """Return (self_snap, enemy_snap) for player_slot 1 or 2."""
    if player_slot == 1:
        return data["p1"], data["p2"]
    return data["p2"], data["p1"]


def is_enemy_down(enemy_snap: dict[str, Any]) -> bool:
    """Return True when the opponent is knocked down or waking up (invulnerable)."""
    state_type = str(enemy_snap.get("state_type") or "")
    state_no = int(enemy_snap.get("state_no") or 0)
    return state_type == "L" or state_no in ENEMY_DOWN_STATES


def skill_stance(self_snap: dict[str, Any]) -> str:
    """Meirin's skill stance: 'B' when var(48) = 1, else 'A'.

    Falls back to the colour (6-12 starts in B) when var(48) is missing (old telemetry).
    """
    skill_set = self_snap.get("skill_set")
    if skill_set is not None:
        return "B" if int(skill_set) == 1 else "A"
    palno = self_snap.get("palno")
    return "B" if palno is not None and 6 <= int(palno) <= 12 else "A"


def get_valid_actions(
    self_snap: dict[str, Any],
    dist_bucket: str | None = None,
    enemy_down: bool = False,
    dist: float | None = None,
) -> list[str]:
    """Filter actions by Power, Spirit, stance, blockstun, air/ground, range, and enemy knockdown.
    With `dist` (centre-to-centre px) moves the frame data says cannot reach are dropped too."""
    power = float(self_snap.get("power") or 0.0)
    spirit = self_snap.get("spirit")  # None with old telemetry -> no Spirit gating
    stance = skill_stance(self_snap)
    state_no = int(self_snap.get("state_no") or 0)
    state_type = str(self_snap.get("state_type") or "S")
    in_blockstun = state_no in GUARD_HIT_STATES
    is_air = state_type == "A"
    out_of_melee_range = dist_bucket in ("MID", "FAR")
    filtered = [
        action
        for action in ACTIONS
        if power >= SPELL_POWER_COST.get(action, 0.0)
        and (spirit is None or float(spirit) >= SPIRIT_COST.get(action, 0.0))
        and not (stance == "A" and action in STANCE_B_ONLY_ACTIONS)
        and not (stance == "B" and action in STANCE_A_ONLY_ACTIONS)
        and (in_blockstun or action not in BLOCKSTUN_ONLY_ACTIONS)
        and ((action in AIR_LEGAL_ACTIONS) if is_air else (action not in AIR_ONLY_ACTIONS))
        and not (out_of_melee_range and action in MELEE_ONLY_ACTIONS)
        and not (enemy_down and action in OFFENSIVE_ACTIONS)
        and (dist is None or action not in OFFENSIVE_ACTIONS or can_reach(action, stance, dist))
    ]
    return filtered or ["IDLE"]


def discretize_state(
    self_snap: dict[str, Any],
    enemy_snap: dict[str, Any],
) -> tuple[str, str, str, str, float]:
    """Convert raw coordinates and flags into a compact discrete state key."""
    self_x = float(self_snap.get("x") or 0.0)
    enemy_x = float(enemy_snap.get("x") or 0.0)
    dist = abs(self_x - enemy_x)

    if dist < 75.0:
        dist_bucket = "POINT_BLANK"
    elif dist < 135.0:
        dist_bucket = "CLOSE"
    elif dist <= 240.0:
        dist_bucket = "MID"
    else:
        dist_bucket = "FAR"

    enemy_move = str(enemy_snap.get("move_type") or "I")
    enemy_state_type = str(enemy_snap.get("state_type") or "S")
    if enemy_move == "A":
        enemy_cat = "ATTACK"
    elif enemy_move == "H":
        enemy_cat = "HIT"
    elif enemy_state_type == "A":
        enemy_cat = "AIR"
    else:
        enemy_cat = "IDLE"

    self_state_type = str(self_snap.get("state_type") or "S")
    self_ctrl = bool(self_snap.get("ctrl"))
    if self_state_type == "A":
        self_cat = "AIR"
    elif self_ctrl:
        self_cat = "READY"
    else:
        self_cat = "BUSY"

    state_key = f"{dist_bucket}|{enemy_cat}|{self_cat}"
    # Stance B gets its own Q rows: same input, different move. Stance A keys are unchanged,
    # so the 5,128 updates trained in stance A still apply.
    if skill_stance(self_snap) == "B":
        state_key += "|B"
    return state_key, dist_bucket, enemy_cat, self_cat, dist


def update_corner_stuck_count(
    stuck_count: int,
    prev_action: str | None,
    prev_self: dict[str, Any] | None,
    curr_self: dict[str, Any],
    move_eps: float = 2.0,
) -> int:
    """Track consecutive steps where retreating/guarding produces no X movement."""
    if prev_action in ("RETREAT_GUARD", "CROUCH_GUARD") and prev_self is not None:
        prev_x = float(prev_self.get("x") or 0.0)
        curr_x = float(curr_self.get("x") or 0.0)
        if abs(curr_x - prev_x) < move_eps:
            return stuck_count + 1
    return 0


# ============================================================================
# 3. Hybrid Brain: Bayes Opponent Predictor + Q-Learning
# ============================================================================

class HybridBrain:
    """Combines a Bayesian transition predictor with tabular Q-learning."""

    def __init__(self, rng: random.Random | None = None) -> None:
        self.rng = rng or random.Random()
        self.transition_counts: dict[str, dict[str, int]] = {}
        self.q_table: dict[str, dict[str, float]] = {}
        self.action_stats: dict[str, dict[str, dict[str, float]]] = {}
        self.stats: dict[str, int] = {
            "updates": 0,
            "transitions": 0,
        }

    def record_action_outcome(self, state_key: str, action: str, dmg_dealt: float) -> None:
        """Track how often an action lands and total HP damage dealt from a state."""
        state_row = self.action_stats.setdefault(state_key, {})
        entry = state_row.setdefault(action, {"tries": 0.0, "hits": 0.0, "total_dmg": 0.0})
        entry["tries"] += 1.0
        if dmg_dealt > 0.0:
            entry["hits"] += 1.0
            entry["total_dmg"] += float(dmg_dealt)

    def record_enemy_transition(
        self,
        dist_bucket: str,
        enemy_prev: str,
        enemy_next: str,
    ) -> None:
        """Record observed opponent state transition given distance bucket."""
        ctx = f"{dist_bucket}|{enemy_prev}"
        counts = self.transition_counts.setdefault(ctx, {})
        counts[enemy_next] = int(counts.get(enemy_next, 0)) + 1
        self.stats["transitions"] = int(self.stats.get("transitions", 0)) + 1

    def predict_enemy_next(self, dist_bucket: str, enemy_curr: str) -> dict[str, float]:
        """Return Laplace-smoothed P(E_{t+1} | D, E_t) over ENEMY_CATEGORIES."""
        ctx = f"{dist_bucket}|{enemy_curr}"
        counts = self.transition_counts.get(ctx, {})
        smoothed = {cat: float(counts.get(cat, 0)) + 1.0 for cat in ENEMY_CATEGORIES}
        total = sum(smoothed.values())
        return {cat: val / total for cat, val in smoothed.items()}

    def bayes_bonus(
        self,
        dist_bucket: str,
        enemy_curr: str,
        action: str,
        probs: dict[str, float],
        corner_stuck: bool = False,
        guard_streak: int = 0,
        in_blockstun: bool = False,
        waking_up: bool = False,
        self_cat: str = "READY",
        enemy_down: bool = False,
        stance: str = "A",
    ) -> float:
        """Compute interpretable Hit & Run / Air Zoning tactical bonus."""
        # These bonuses were written for stance A moves; in stance B the same input is a
        # different move, so let the Q-table and counter table judge it instead.
        if stance == "B" and action in STANCE_REMAPPED_ACTIONS:
            return 0.0
        p_atk = probs.get("ATTACK", 0.0)
        p_idle = probs.get("IDLE", 0.0)
        p_air = probs.get("AIR", 0.0)
        near_range = dist_bucket in ("POINT_BLANK", "CLOSE")
        bonus = 0.0

        # Airborne branch: short-burst Flight escape or aerial zoning (J2B / JC)
        if self_cat == "AIR":
            if in_blockstun:
                if action == "BORDER_ESCAPE":
                    bonus += 3.0
            elif near_range and (enemy_curr == "ATTACK" or p_atk >= 0.45):
                if action == "AIR_FLY_BACK":
                    bonus += 2.0
                elif action == "RETREAT_GUARD":
                    bonus += 1.4
            elif dist_bucket in ("POINT_BLANK", "CLOSE", "MID"):
                if action == "AIR_SHOOT_B":
                    bonus += 1.8
                elif action == "AIR_SHOOT_C":
                    bonus += 1.6
            return bonus

        # Opponent knocked down / waking up: create space instead of whiffing into invuln
        if enemy_down:
            if near_range:
                if action == "BACKDASH":
                    bonus += 3.0
                elif action == "RETREAT_GUARD":
                    bonus += 1.5
                elif action == "HIGH_JUMP_BACK":
                    bonus += 1.0
            else:
                if action == "IDLE":
                    bonus += 1.5
                elif action == "RETREAT_GUARD":
                    bonus += 1.0
            return bonus

        # Discourage swinging short-range melee/combos from MID or FAR
        if dist_bucket in ("MID", "FAR") and action in MELEE_ONLY_ACTIONS:
            bonus -= 1.5

        # Fast blockstun escape: Guard Counter (i+o) or Border Escape (j,j) under pressure
        if in_blockstun and (corner_stuck or guard_streak >= 2):
            if action == "GUARD_COUNTER":
                bonus += 3.5
            elif action == "BORDER_ESCAPE":
                bonus += 3.0

        # Wakeup options at close range: invulnerable Backdash / Spell over Kouhou (no invuln)
        if waking_up and near_range:
            if action == "BACKDASH":
                bonus += 2.6
            elif action == "SPELL_LV1":
                bonus += 2.0
            elif action == "HIGH_JUMP_BACK":
                bonus += 1.6

        # Anti-passivity: after too many guard steps in a row, backdash or zone out.
        if guard_streak >= GUARD_STREAK_LIMIT and not corner_stuck:
            if action in ("RETREAT_GUARD", "CROUCH_GUARD"):
                bonus -= 3.0
            elif action == "IDLE":
                bonus -= 1.5
            if dist_bucket in ("POINT_BLANK", "CLOSE"):
                if action == "BACKDASH":
                    bonus += 2.8
                elif action == "SPELL_LV1":
                    bonus += 2.6
                elif action == "HIGH_JUMP_BACK":
                    bonus += 2.2
                elif action == "COMBO_KOUHOU":
                    bonus += 1.8
            elif action == "APPROACH":
                bonus += 2.0

        # Ground Mage spacing when enemy is idle at close range.
        if dist_bucket == "POINT_BLANK" and enemy_curr == "IDLE" and not corner_stuck:
            if action == "BACKDASH":
                bonus += 2.2
            elif action == "SPELL_LV1":
                bonus += 1.8
            elif action == "COMBO_KOUHOU":
                bonus += 1.2
            elif action == "HIGH_JUMP_BACK":
                bonus += 0.8
        elif dist_bucket == "CLOSE" and enemy_curr == "IDLE" and not corner_stuck:
            if action == "ATK_B":
                bonus += 1.8
            elif action == "SPECIAL_HOUHA":
                bonus += 1.6
            elif action == "BACKDASH":
                bonus += 1.4
            elif action == "ATK_6C":
                bonus += 1.2

        if corner_stuck:
            if action in ("RETREAT_GUARD", "CROUCH_GUARD"):
                bonus -= 2.0
            elif action == "IDLE":
                bonus -= 1.5
            elif action == "HIGH_JUMP_FWD":
                bonus += 3.6
            elif action == "SPELL_LV1":
                bonus += 2.8
            elif action == "SPELL_MAX":
                bonus += 2.8
            elif action == "SPECIAL_KOUHOU":
                bonus += 2.4
            elif action == "JUMP_FWD":
                bonus += 2.2
            elif action == "SPECIAL_REKKOKEN":
                bonus += 1.8
        elif near_range and (enemy_curr == "ATTACK" or p_atk >= 0.45):
            scale = max(p_atk, 0.5)
            if action == "BACKDASH":
                bonus += 2.4 * scale
            elif action == "SPELL_LV1":
                bonus += 1.8
            elif action == "HIGH_JUMP_BACK":
                bonus += 1.4 * scale
            elif enemy_curr == "ATTACK" and action == "RETREAT_GUARD":
                bonus += 1.3 * p_atk
            elif enemy_curr == "ATTACK" and action == "CROUCH_GUARD":
                bonus += 1.1 * p_atk
            elif action == "IDLE":
                bonus -= 1.0 * p_atk
            elif action in ("ATK_A", "COMBO_AAA", "SPECIAL_REKKOKEN"):
                bonus -= 1.2

        if near_range and enemy_curr == "HIT":
            if action == "COMBO_SUPER":
                bonus += 3.8 if dist_bucket == "POINT_BLANK" else 2.5
            elif action == "SPELL_MAX":
                bonus += 3.0
            elif action == "COMBO_KOUHOU":
                bonus += 3.0 if dist_bucket == "POINT_BLANK" else 2.0
            elif action == "COMBO_AAA":
                bonus += 2.8 if dist_bucket == "POINT_BLANK" else 1.8
            elif action == "SPECIAL_REKKOKEN":
                bonus += 2.2
            elif action == "ATK_B":
                bonus += 1.5
            elif action == "ATK_A":
                bonus += 1.0

        # Jump-ins up close: block standing instead of a slow, non-invulnerable Kouhou
        if near_range and (enemy_curr == "AIR" or p_air >= 0.40):
            if action == "RETREAT_GUARD":
                bonus += 1.2

        if dist_bucket == "MID" and (enemy_curr == "IDLE" or p_idle >= 0.45):
            if action == "SPELL_LV1":
                bonus += 2.5
            elif action == "SPECIAL_HOUHA":
                bonus += 2.4
            elif action == "ATK_6C":
                bonus += 2.2
            elif action == "ATK_C":
                bonus += 1.8
            elif action == "ATK_B":
                bonus += 1.2

        if dist_bucket == "FAR" and (enemy_curr == "IDLE" or p_idle >= 0.45):
            if action == "ATK_C":
                bonus += 2.4
            elif action == "ATK_6C":
                bonus += 2.4
            elif action == "SPECIAL_HOUHA":
                bonus += 2.0
            elif action == "SPELL_LV1":
                bonus += 1.4

        if dist_bucket == "MID" and p_air >= 0.40:
            if action in ("RETREAT_GUARD", "ATK_B"):
                bonus += 1.5 * p_air

        return bonus

    def get_q(self, state_key: str, action: str) -> float:
        """Q(s, a). A stance-B state with no value yet borrows the stance-A value (warm start)
        for moves that are the same in both stances; remapped inputs start from 0."""
        row = self.q_table.get(state_key, {})
        if action in row:
            return float(row[action])
        if state_key.endswith("|B") and action not in STANCE_REMAPPED_ACTIONS:
            return float(self.q_table.get(state_key[:-2], {}).get(action, 0.0))
        return 0.0

    def choose_action(
        self,
        state_key: str,
        dist_bucket: str,
        enemy_cat: str,
        training: bool = True,
        epsilon: float = 0.25,
        valid_actions: list[str] | None = None,
        corner_stuck: bool = False,
        guard_streak: int = 0,
        in_blockstun: bool = False,
        waking_up: bool = False,
        self_cat: str = "READY",
        enemy_down: bool = False,
        probs: dict[str, float] | None = None,
        eu: dict[str, float] | None = None,
        stance: str = "A",
    ) -> tuple[str, float, float, dict[str, float], bool]:
        """Select an action using epsilon-greedy over Q(s, a) + Bayes bonus + EU(a).

        ``probs`` overrides the global enemy-category prediction (e.g. per-opponent),
        and ``eu`` adds the opponent-specific expected utility from OpponentBook.
        Exploration is count-based: actions tried less often in this state are picked
        more often, so newly added moves get tested instead of waiting for luck.
        """
        candidates = valid_actions or ACTIONS
        if probs is None:
            probs = self.predict_enemy_next(dist_bucket, enemy_cat)
        eu = eu or {}

        if training and epsilon > 0.0 and self.rng.random() < epsilon:
            tried = self.action_stats.get(state_key, {})
            weights = [1.0 / (1.0 + float(tried.get(a, {}).get("tries", 0.0))) for a in candidates]
            action = self.rng.choices(candidates, weights=weights, k=1)[0]
            q_val = self.get_q(state_key, action)
            b_val = self.bayes_bonus(
                dist_bucket,
                enemy_cat,
                action,
                probs,
                corner_stuck=corner_stuck,
                guard_streak=guard_streak,
                in_blockstun=in_blockstun,
                waking_up=waking_up,
                self_cat=self_cat,
                enemy_down=enemy_down,
                stance=stance,
            )
            return action, q_val, b_val, probs, True

        scored: list[tuple[float, str, float, float]] = []
        for action in candidates:
            q_val = self.get_q(state_key, action)
            b_val = self.bayes_bonus(
                dist_bucket,
                enemy_cat,
                action,
                probs,
                corner_stuck=corner_stuck,
                guard_streak=guard_streak,
                in_blockstun=in_blockstun,
                waking_up=waking_up,
                self_cat=self_cat,
                enemy_down=enemy_down,
                stance=stance,
            )
            scored.append((q_val + b_val + eu.get(action, 0.0), action, q_val, b_val))

        max_score = max(item[0] for item in scored)
        best_items = [item for item in scored if abs(item[0] - max_score) < 1e-9]
        _, best_action, best_q, best_b = self.rng.choice(best_items)
        return best_action, best_q, best_b, probs, False

    def update_q(
        self,
        prev_state: str,
        action: str,
        reward: float,
        next_state: str,
        alpha: float = 0.2,
        gamma: float = 0.85,
        next_actions: list[str] | None = None,
    ) -> float:
        """Apply standard Q-learning update and return the updated Q value.

        The max is taken only over actions legal in next_state (e.g. no SPELL_MAX
        without Power), otherwise Q gets inflated by moves we could not use.
        """
        old_q = self.get_q(prev_state, action)
        row = self.q_table.setdefault(prev_state, {})
        next_max_q = max((self.get_q(next_state, a) for a in (next_actions or ACTIONS)), default=0.0)
        new_q = old_q + alpha * (reward + gamma * next_max_q - old_q)
        row[action] = new_q
        self.stats["updates"] = int(self.stats.get("updates", 0)) + 1
        return new_q

    def save(self, path: Path) -> None:
        """Atomically persist transition counts, Q-table, and hit-rate stats to JSON."""
        payload = {
            "version": 3,
            "stats": self.stats,
            "transition_counts": self.transition_counts,
            "q_table": self.q_table,
            "action_stats": self.action_stats,
        }
        tmp_path = path.with_name(f"{path.name}.tmp")
        tmp_path.write_text(
            json.dumps(payload, indent=2, ensure_ascii=False) + "\n",
            encoding="utf-8",
        )
        os.replace(tmp_path, path)

    @classmethod
    def load(cls, path: Path, rng: random.Random | None = None) -> "HybridBrain":
        """Load saved model JSON if present, otherwise return a fresh brain."""
        brain = cls(rng=rng)
        if not path.exists():
            return brain
        try:
            data = json.loads(path.read_text(encoding="utf-8"))
        except (OSError, json.JSONDecodeError):
            return brain
        if not isinstance(data, dict):
            return brain
        if isinstance(data.get("stats"), dict):
            brain.stats.update({k: int(v) for k, v in data["stats"].items()})
        if isinstance(data.get("transition_counts"), dict):
            brain.transition_counts = {
                str(ctx): {str(k): int(v) for k, v in counts.items()}
                for ctx, counts in data["transition_counts"].items()
                if isinstance(counts, dict)
            }
        if isinstance(data.get("q_table"), dict):
            brain.q_table = {
                str(state): {str(act): float(val) for act, val in row.items()}
                for state, row in data["q_table"].items()
                if isinstance(row, dict)
            }
        if isinstance(data.get("action_stats"), dict):
            brain.action_stats = {
                str(state): {
                    str(act): {
                        "tries": float(rec.get("tries", 0.0)),
                        "hits": float(rec.get("hits", 0.0)),
                        "total_dmg": float(rec.get("total_dmg", 0.0)),
                    }
                    for act, rec in row.items()
                    if isinstance(rec, dict)
                }
                for state, row in data["action_stats"].items()
                if isinstance(row, dict)
            }
        return brain


# ============================================================================
# 3b. Opponent Book: per-opponent move memory + learned counters (v4)
# ============================================================================

def opponent_move_id(enemy_snap: dict[str, Any], enemy_cat: str) -> str:
    """Name what the opponent is doing: 'ATK<state_no>' while attacking, else its category."""
    if enemy_cat == "ATTACK":
        return f"ATK{int(enemy_snap.get('state_no') or 0)}"
    return enemy_cat


def move_category(move_id: str) -> str:
    """Map a move id back to one of ENEMY_CATEGORIES."""
    return "ATTACK" if move_id.startswith("ATK") else move_id


def category_probs(move_probs: dict[str, float]) -> dict[str, float]:
    """Sum per-move probabilities into the 4 enemy categories used by bayes_bonus."""
    probs = {cat: 0.0 for cat in ENEMY_CATEGORIES}
    for move_id, p in move_probs.items():
        probs[move_category(move_id)] += p
    return probs


class OpponentBook:
    """Remembers, per opponent character, what they do and which of our actions beat it.

    Learns in both train and play mode, so the bot keeps adapting during a real match.
    - moves:    counts for P(next opponent move | distance, current opponent move)
    - counters: total reward of our action against each opponent move (utility table U)
    - commits:  OLD interrupt counts (v4-v5.4; written at the next decision, so they undercount)
    - commits_v2: v5.5 interrupt counts, written by CommitTracker when the move has really ended
    - rounds:   rounds won / lost against this opponent
    """

    def __init__(self) -> None:
        self.profiles: dict[str, dict[str, Any]] = {}

    def profile(self, opp: str) -> dict[str, Any]:
        return self.profiles.setdefault(
            opp,
            {"moves": {}, "counters": {}, "commits": {}, "commits_v2": {}, "rounds": {"won": 0, "lost": 0}},
        )

    # --- Opponent move prediction ------------------------------------------
    def record_move(self, opp: str, dist_bucket: str, prev_id: str, next_id: str) -> None:
        row = self.profile(opp)["moves"].setdefault(f"{dist_bucket}|{prev_id}", {})
        row[next_id] = int(row.get(next_id, 0)) + 1

    def predict_moves(self, opp: str, dist_bucket: str, curr_id: str) -> tuple[dict[str, float], int]:
        """Return (P(next move | dist, current move), number of samples in that context).

        Smoothed toward how often the opponent uses each move at this distance overall.
        """
        moves = self.profile(opp)["moves"]
        row = moves.get(f"{dist_bucket}|{curr_id}", {})
        overall: dict[str, int] = {}
        for ctx, counts in moves.items():
            if ctx.startswith(f"{dist_bucket}|"):
                for move_id, count in counts.items():
                    overall[move_id] = overall.get(move_id, 0) + int(count)
        candidates = {"IDLE", "HIT", "AIR"} | set(overall) | set(row)
        overall_total = sum(overall.values())
        prior = {m: (overall.get(m, 0) + 1.0) / (overall_total + len(candidates)) for m in candidates}
        n = sum(int(c) for c in row.values())
        probs = {
            m: (row.get(m, 0) + MOVE_PRIOR_WEIGHT * prior[m]) / (n + MOVE_PRIOR_WEIGHT)
            for m in candidates
        }
        return probs, n

    # --- Counter table: U(our action | opponent move) ----------------------
    def record_counter(self, opp: str, dist_bucket: str, move_id: str, action: str, reward: float) -> None:
        counters = self.profile(opp)["counters"]
        for key in {f"{dist_bucket}|{move_id}", f"{dist_bucket}|{move_category(move_id)}"}:
            cell = counters.setdefault(key, {}).setdefault(action, [0, 0.0])
            cell[0] += 1
            cell[1] += float(reward)

    def utility(self, opp: str, dist_bucket: str, move_id: str, action: str) -> float:
        """Average reward of `action` against `move_id`, shrunk toward the category average, then 0."""
        counters = self.profile(opp)["counters"]
        n_cat, sum_cat = counters.get(f"{dist_bucket}|{move_category(move_id)}", {}).get(action, (0, 0.0))
        cat_mean = sum_cat / (n_cat + CATEGORY_SHRINK)
        n_move, sum_move = counters.get(f"{dist_bucket}|{move_id}", {}).get(action, (0, 0.0))
        return (sum_move + MOVE_SHRINK * cat_mean) / (n_move + MOVE_SHRINK)

    def expected_utility(
        self, opp: str, dist_bucket: str, move_probs: dict[str, float], actions: list[str]
    ) -> dict[str, float]:
        """Bayes decision score: EU(a) = sum_m P(m) * U(a, m)."""
        return {
            a: sum(p * self.utility(opp, dist_bucket, m, a) for m, p in move_probs.items())
            for a in actions
        }

    # --- Interruption tracking ---------------------------------------------
    def record_commit(self, opp: str, dist_bucket: str, action: str, interrupted: bool) -> None:
        cell = self.profile(opp)["commits_v2"].setdefault(f"{dist_bucket}|{action}", [0, 0])
        cell[0] += 1
        cell[1] += int(interrupted)

    def interrupt_rate(self, opp: str, dist_bucket: str, action: str) -> float:
        """Smoothed P(interrupted | action, dist); starts at 0.25 with no data."""
        tries, hits = self.profile(opp)["commits_v2"].get(f"{dist_bucket}|{action}", (0, 0))
        return (hits + 1.0) / (tries + 4.0)

    def record_round(self, opp: str, won: bool) -> None:
        self.profile(opp)["rounds"]["won" if won else "lost"] += 1

    # --- Persistence --------------------------------------------------------
    def save(self, path: Path) -> None:
        tmp_path = path.with_name(f"{path.name}.tmp")
        tmp_path.write_text(
            json.dumps({"version": 1, "profiles": self.profiles}, indent=1, ensure_ascii=False) + "\n",
            encoding="utf-8",
        )
        os.replace(tmp_path, path)

    @classmethod
    def load(cls, path: Path) -> "OpponentBook":
        book = cls()
        try:
            data = json.loads(path.read_text(encoding="utf-8"))
        except (OSError, json.JSONDecodeError):
            return book
        if isinstance(data, dict) and isinstance(data.get("profiles"), dict):
            for opp, prof in data["profiles"].items():
                if isinstance(prof, dict):
                    merged = book.profile(str(opp))
                    for key in merged:
                        if isinstance(prof.get(key), dict):
                            merged[key] = prof[key]
        return book


# v5.6: air-only shots with slow startup, gated by the learned per-opponent interrupt rate only
RATE_GATED_AIR_ACTIONS: set[str] = {"AIR_SHOOT_B", "AIR_SHOOT_C"}


def filter_risky_actions(
    actions: list[str],
    book: OpponentBook,
    opp: str,
    dist_bucket: str,
    enemy_cat: str,
    p_attack: float,
    incoming: bool = False,
) -> list[str]:
    """Safe-commit check: drop slow moves at close range when they are likely to be interrupted.

    v5.3: an opponent jumping in (incoming) counts as under fire at MID too, because the jump starts
    there and lands on a slow move before it comes out.
    """
    # v5.5: the learned interrupt rate (now counted correctly) applies at every distance; the blanket
    # "under fire" block stays for close range (or an opponent jumping in).
    near = dist_bucket in NEAR_BUCKETS
    under_fire = (near and (enemy_cat == "ATTACK" or p_attack >= RISK_LIMIT)) or incoming
    kept = []
    for a in actions:
        if a in SLOW_ACTIONS:
            if under_fire or book.interrupt_rate(opp, dist_bucket, a) >= INTERRUPT_LIMIT:
                continue
        elif a in RATE_GATED_AIR_ACTIONS:
            # v5.6: air shots (16-18f startup) were never checked; only the learned rate gates them
            if book.interrupt_rate(opp, dist_bucket, a) >= INTERRUPT_LIMIT:
                continue
        kept.append(a)
    return kept or actions


# v5.5 commit tracking: follow each pressed attack until it has really ended.
COMMIT_GRACE_SEC: float = 0.2  # after the move ends, a hit this soon still counts against it
COMMIT_TIMEOUT_SEC: float = 2.0  # give up on a record that never ends
COMMIT_NO_START_SEC: float = 0.6  # the move never came out (no Spirit, eaten input): not a commit
INPUT_GUARD_SEC: float = 0.25  # no new normal decision until the pressed move starts, up to this long
COMMIT_DMG_WEIGHT: float = 0.12  # same damage weight as compute_reward


class CommitTracker:
    """One record per pressed attack: did it start, did we get hit before it was over, how much damage."""

    def __init__(self) -> None:
        self.rec: dict[str, Any] | None = None

    def open(
        self, action: str, dist_bucket: str, opp: str, state_key: str, now: float, self_snap: dict[str, Any]
    ) -> dict[str, Any] | None:
        """Start tracking a new attack; returns the previous record if it was still open (closed as is)."""
        prev = self.close()
        self.rec = {
            "action": action, "bucket": dist_bucket, "opp": opp, "state_key": state_key, "t0": now,
            "started": False, "ended_at": None, "interrupted": False, "dmg_taken": 0.0,
            "hp": float(self_snap.get("hp") or 0.0),
            # v5.6: pressed while still in an earlier attack or in hitstun -> wait for a new state first,
            # otherwise the old move's A (or the old combo's H) is charged to this action
            "state0": self_snap.get("state_no"),
            "wait_new": str(self_snap.get("move_type") or "I") in ("A", "H"),
        }
        return prev

    def close(self) -> dict[str, Any] | None:
        rec, self.rec = self.rec, None
        return rec

    def waiting_start(self, now: float) -> bool:
        """Input guard: pressed, move not started yet, still inside INPUT_GUARD_SEC."""
        return self.rec is not None and not self.rec["started"] and now - self.rec["t0"] < INPUT_GUARD_SEC

    def poll(self, now: float, self_snap: dict[str, Any]) -> dict[str, Any] | None:
        """Update the open record; returns it once it is finished."""
        rec = self.rec
        if rec is None:
            return None
        hp = float(self_snap.get("hp") or 0.0)
        move = str(self_snap.get("move_type") or "I")
        if rec.get("wait_new"):
            rec["hp"] = hp  # damage from the earlier move/combo is not this action's
            if move != "H" and self_snap.get("state_no") != rec["state0"]:
                rec["wait_new"] = False
            elif now - rec["t0"] > COMMIT_NO_START_SEC:
                return self.close()  # never left the old state: the press did nothing
            else:
                return None
        if hp < rec["hp"]:
            rec["dmg_taken"] += rec["hp"] - hp
        rec["hp"] = hp
        if move == "H":
            if rec["started"] and (rec["ended_at"] is None or now - rec["ended_at"] <= COMMIT_GRACE_SEC):
                rec["interrupted"] = True
            elif not rec["started"]:
                rec["interrupted"] = True  # hit before the move even came out
                rec["started"] = True
            if not rec["interrupted"]:
                return self.close()  # hit long after the move: not its fault
            if now - rec["t0"] > 3 * COMMIT_TIMEOUT_SEC:
                return self.close()  # safety cap for very long combos / knockdowns
            return None  # stay open while the combo lasts, to count its damage
        if rec["interrupted"]:
            return self.close()  # combo over
        if move == "A":
            rec["started"] = True
            rec["ended_at"] = None
        elif rec["started"] and rec["ended_at"] is None:
            rec["ended_at"] = now
        if rec["ended_at"] is not None and now - rec["ended_at"] > COMMIT_GRACE_SEC:
            return self.close()
        if not rec["started"] and now - rec["t0"] > COMMIT_NO_START_SEC:
            return self.close()
        if now - rec["t0"] > COMMIT_TIMEOUT_SEC:
            return self.close()
        return None


def track_jump_in(
    closing: bool,
    prev_self: dict[str, Any] | None,
    prev_enemy: dict[str, Any] | None,
    self_snap: dict[str, Any],
    enemy_snap: dict[str, Any],
) -> tuple[bool, bool]:
    """Follow one opponent jump. Returns (closing, incoming).

    closing turns on once the airborne opponent is seen getting nearer and stays on until it lands
    or gets hit: telemetry updates slower than we poll, so a single poll often shows no movement.
    incoming = closing and within INCOMING_RANGE_PX.
    """
    airborne = str(enemy_snap.get("state_type") or "S") == "A"
    if not airborne or str(enemy_snap.get("move_type") or "I") == "H":
        return False, False
    gap = abs(float(self_snap.get("x") or 0.0) - float(enemy_snap.get("x") or 0.0))
    if not closing and prev_self is not None and prev_enemy is not None:
        prev_gap = abs(float(prev_self.get("x") or 0.0) - float(prev_enemy.get("x") or 0.0))
        # vx is along the opponent's facing, so vx > 0 means moving forward (towards us)
        closing = prev_gap - gap >= INCOMING_MIN_CLOSE_PX or float(enemy_snap.get("vx") or 0.0) > INCOMING_MIN_CLOSE_PX
    return closing, closing and gap < INCOMING_RANGE_PX


def detect_reflex(
    prev_self: dict[str, Any] | None,
    prev_enemy: dict[str, Any] | None,
    self_snap: dict[str, Any],
    enemy_snap: dict[str, Any],
    dist_bucket: str,
    anti_air: bool = False,
) -> str | None:
    """Spot frame-critical moments that need an immediate decision (checked every poll).

    anti_air: the caller saw an opponent jump in for the first time in this jump (track_jump_in).
    """
    if prev_self is None or prev_enemy is None:
        return None
    state_no = int(self_snap.get("state_no") or 0)
    prev_state_no = int(prev_self.get("state_no") or 0)
    if state_no in GUARD_HIT_STATES and prev_state_no not in GUARD_HIT_STATES:
        return "BLOCKSTUN"
    if anti_air and bool(self_snap.get("ctrl")) and str(self_snap.get("state_type") or "S") != "A":
        return "ANTI_AIR"
    if dist_bucket not in NEAR_BUCKETS or str(self_snap.get("state_type") or "S") == "A":
        return None
    enemy_move = str(enemy_snap.get("move_type") or "I")
    regained_ctrl = bool(self_snap.get("ctrl")) and not bool(prev_self.get("ctrl"))
    was_hurt = str(prev_self.get("move_type") or "I") == "H" or 5000 <= prev_state_no < 5300
    if regained_ctrl and was_hurt and enemy_move == "A":
        return "RECOVER"
    if bool(self_snap.get("ctrl")) and str(prev_enemy.get("move_type") or "I") == "A" and enemy_move == "I":
        return "PUNISH"
    return None


def compute_train_epsilon(updates: int, start: float = 0.30, end: float = 0.08, decay_updates: int = 6000) -> float:
    """Linearly decay exploration rate from start -> end over decay_updates."""
    frac = min(1.0, max(0.0, float(updates) / float(max(1, decay_updates))))
    return start - (start - end) * frac


def compute_reward(
    prev_self: dict[str, Any],
    prev_enemy: dict[str, Any],
    curr_self: dict[str, Any],
    curr_enemy: dict[str, Any],
    prev_dist: float,
    curr_dist: float,
    action: str = "",
    prev_enemy_cat: str = "IDLE",
    corner_stuck: bool = False,
    dmg_dealt_override: float | None = None,
    dmg_taken_override: float | None = None,
    enemy_hit: bool = False,
    enemy_blocked: bool = False,
) -> float | None:
    """Compute step reward from HP delta, whiffs, successful blocks, and spacing.

    Returns ``None`` on round reset (when HP jumps up significantly without
    accumulated combo damage) so the brain does not learn across round boundaries.
    """
    prev_self_hp = float(prev_self.get("hp") or 0.0)
    curr_self_hp = float(curr_self.get("hp") or 0.0)
    prev_enemy_hp = float(prev_enemy.get("hp") or 0.0)
    curr_enemy_hp = float(curr_enemy.get("hp") or 0.0)

    if dmg_dealt_override is None and dmg_taken_override is None:
        if curr_self_hp > prev_self_hp + 50.0 or curr_enemy_hp > prev_enemy_hp + 50.0:
            return None
        dmg_dealt = max(0.0, prev_enemy_hp - curr_enemy_hp)
        dmg_taken = max(0.0, prev_self_hp - curr_self_hp)
    else:
        dmg_dealt = max(0.0, float(dmg_dealt_override or 0.0))
        dmg_taken = max(0.0, float(dmg_taken_override or 0.0))

    reward = dmg_dealt * 0.25 - dmg_taken * 0.12

    curr_state_no = int(curr_self.get("state_no") or 0)
    if curr_state_no in GUARD_HIT_STATES and dmg_taken <= 20.0:
        reward += 0.5

    curr_enemy_state_no = int(curr_enemy.get("state_no") or 0)
    curr_enemy_move = str(curr_enemy.get("move_type") or "I")
    landed_or_blocked = (
        dmg_dealt > 0.0
        or enemy_hit
        or enemy_blocked
        or curr_enemy_move == "H"
        or curr_enemy_state_no in GUARD_HIT_STATES
    )
    if action in OFFENSIVE_ACTIONS and not landed_or_blocked:
        if prev_dist > 135.0 and action in MELEE_ONLY_ACTIONS:
            reward -= 0.80
        else:
            reward -= 0.35

    if (
        action in ("IDLE", "RETREAT_GUARD", "CROUCH_GUARD")
        and prev_enemy_cat != "ATTACK"
        and dmg_dealt == 0.0
        and curr_state_no not in GUARD_HIT_STATES
    ):
        reward -= 0.15

    if corner_stuck and action in ("RETREAT_GUARD", "CROUCH_GUARD", "IDLE") and dmg_dealt == 0.0:
        reward -= 0.4

    if (
        prev_dist < 85.0
        and curr_dist > prev_dist + 25.0
        and dmg_taken == 0.0
        and action in ("BACKDASH", "HIGH_JUMP_BACK", "HIGH_JUMP_FWD", "AIR_FLY_BACK")
    ):
        reward += 0.25

    return reward


# ============================================================================
# 4. Keyboard Actuator (Lazy pynput import)
# ============================================================================

def resolve_key_token(
    token: str,
    special_keys: dict[str, Any],
    keycode_cls: Any,
    platform: str = sys.platform,
) -> Any:
    """Resolve a key spec token to a pynput key, using ANSI vk on macOS."""
    if token in special_keys:
        return special_keys[token]
    if platform == "darwin" and token in MAC_ANSI_VK:
        return keycode_cls.from_vk(MAC_ANSI_VK[token])
    return token


class KeyboardActuator:
    """Translates high-level AI actions into keyboard presses for P1 or P2."""

    def __init__(self, player_slot: int) -> None:
        from pynput.keyboard import Controller, Key, KeyCode

        self.keyboard = Controller()
        self.held_keys: set[Any] = set()
        special_keys = {
            "KEY_UP": Key.up,
            "KEY_DOWN": Key.down,
            "KEY_LEFT": Key.left,
            "KEY_RIGHT": Key.right,
        }
        raw_spec = PLAYER_KEY_SPECS[player_slot]
        self.keys: dict[str, Any] = {
            name: resolve_key_token(val, special_keys, KeyCode)
            for name, val in raw_spec.items()
        }

    def _set_held(self, desired: set[Any]) -> None:
        for key in list(self.held_keys - desired):
            self.keyboard.release(key)
            self.held_keys.remove(key)
        for key in desired - self.held_keys:
            self.keyboard.press(key)
            self.held_keys.add(key)

    def _tap(self, key: Any, hold_sec: float = 0.04) -> None:
        self.keyboard.press(key)
        time.sleep(hold_sec)
        self.keyboard.release(key)

    def _double_tap(self, key: Any, hold_sec: float = 0.03, gap_sec: float = 0.03) -> None:
        """Double-tap a key (e.g., B,B backdash or x,x Border Escape)."""
        self._set_held(set())
        self._tap(key, hold_sec=hold_sec)
        time.sleep(gap_sec)
        self._tap(key, hold_sec=hold_sec + 0.01)

    def _motion_input(self, dir_key: Any, button_key: Any, step_sec: float = 0.03) -> None:
        """Execute a quarter-circle motion (Down -> Down+Dir -> Dir + Button)."""
        self._set_held(set())
        down_key = self.keys["down"]
        self.keyboard.press(down_key)
        time.sleep(step_sec)
        self.keyboard.press(dir_key)
        time.sleep(step_sec)
        self.keyboard.release(down_key)
        time.sleep(step_sec)
        self._tap(button_key, hold_sec=0.04)
        self.keyboard.release(dir_key)

    def _dp_input(self, forward_key: Any, button_key: Any, step_sec: float = 0.03) -> None:
        """Execute a Dragon Punch motion (Forward -> Down -> Down+Forward + Button)."""
        self._set_held(set())
        down_key = self.keys["down"]
        self._tap(forward_key, hold_sec=step_sec)
        self.keyboard.press(down_key)
        time.sleep(step_sec)
        self.keyboard.press(forward_key)
        time.sleep(step_sec)
        self._tap(button_key, hold_sec=0.04)
        self.keyboard.release(forward_key)
        self.keyboard.release(down_key)

    def _down_down(self, button_key: Any, step_sec: float = 0.03) -> None:
        """Execute 22+button (Meirin.cmd: ~D, D, b within 15 ticks)."""
        self._set_held(set())
        down_key = self.keys["down"]
        self._tap(down_key, hold_sec=step_sec)
        time.sleep(step_sec)
        self.keyboard.press(down_key)
        time.sleep(step_sec)
        self._tap(button_key, hold_sec=0.04)
        self.keyboard.release(down_key)

    def _dir_button(self, dir_key: Any, button_key: Any, step_sec: float = 0.03) -> None:
        """Hold a direction and press a button (spell cards 4y/6y/2y/4z/6z: holdback,y etc.)."""
        self._set_held(set())
        self.keyboard.press(dir_key)
        time.sleep(step_sec)
        self._tap(button_key, hold_sec=0.05)
        self.keyboard.release(dir_key)

    def _opener_confirmed(self, confirm: Callable[[], bool] | None) -> bool:
        """Tap 5A, wait for it to connect, then hit-confirm before committing the rest."""
        self._tap(self.keys["a"], hold_sec=0.04)
        time.sleep(0.10)
        return confirm is None or confirm()

    def _combo_aaa(self, forward_key: Any, confirm: Callable[[], bool] | None = None) -> None:
        """Execute Meirin's 5A > 5AA > 5AAA > 6A > 236+B (Houha cancel) chain."""
        self._set_held(set())
        atk_a = self.keys["a"]
        if not self._opener_confirmed(confirm):
            return
        for gap_sec in (0.11, 0.13):
            self._tap(atk_a, hold_sec=0.04)
            time.sleep(gap_sec)
        self.keyboard.press(forward_key)
        self._tap(atk_a, hold_sec=0.04)
        self.keyboard.release(forward_key)
        time.sleep(0.10)
        self._motion_input(forward_key, self.keys["b"])

    def _combo_kouhou(self, forward_key: Any, confirm: Callable[[], bool] | None = None) -> None:
        """Execute 5A > 5AA > 623+B (Rising Dragon DP cancel, 0 Power cost)."""
        self._set_held(set())
        atk_a = self.keys["a"]
        if not self._opener_confirmed(confirm):
            return
        self._tap(atk_a, hold_sec=0.04)
        time.sleep(0.11)
        self._dp_input(forward_key, self.keys["b"])

    def _combo_super(self, forward_key: Any, confirm: Callable[[], bool] | None = None) -> None:
        """Execute 5A > 5AA > 6A > 2+Z (Colorful Lotus Palm, State 3000, Power >= 5000)."""
        self._set_held(set())
        atk_a = self.keys["a"]
        if not self._opener_confirmed(confirm):
            return
        self._tap(atk_a, hold_sec=0.04)
        time.sleep(0.11)
        self.keyboard.press(forward_key)
        self._tap(atk_a, hold_sec=0.04)
        self.keyboard.release(forward_key)
        time.sleep(0.10)
        down_key = self.keys["down"]
        self.keyboard.press(down_key)
        time.sleep(0.03)
        self._tap(self.keys["z"], hold_sec=0.05)
        self.keyboard.release(down_key)

    def air_tech(self, facing: int) -> None:
        """Fast mid-air recovery (State 5050 -> 5210) holding back + A."""
        back = self.keys["left"] if facing >= 0 else self.keys["right"]
        self._set_held(set())
        self.keyboard.press(back)
        self._tap(self.keys["a"], hold_sec=0.04)
        self.keyboard.release(back)

    def apply_action(self, action: str, facing: int, confirm: Callable[[], bool] | None = None) -> None:
        """Apply an action relative to character facing (1=right, -1=left).

        ``confirm`` returns True when the opponent is in hitstun; combos stop after
        the first 5A if it did not connect (hit-confirm).
        """
        forward = self.keys["right"] if facing >= 0 else self.keys["left"]
        back = self.keys["left"] if facing >= 0 else self.keys["right"]

        if action == "IDLE":
            self._set_held(set())
        elif action == "APPROACH":
            self._set_held({forward})
        elif action == "RETREAT_GUARD":
            self._set_held({back})
        elif action == "CROUCH_GUARD":
            self._set_held({self.keys["down"], back})
        elif action == "JUMP_FWD":
            self._set_held({self.keys["up"], forward})
        elif action == "HIGH_JUMP_BACK":
            self._set_held(set())
            self.keyboard.press(self.keys["x"])
            self.keyboard.press(back)
            time.sleep(0.02)
            self.keyboard.press(self.keys["up"])
            time.sleep(0.06)
            self.keyboard.release(self.keys["up"])
            self.keyboard.release(self.keys["x"])
            self.keyboard.release(back)
        elif action == "HIGH_JUMP_FWD":
            self._set_held(set())
            self.keyboard.press(self.keys["x"])
            self.keyboard.press(forward)
            time.sleep(0.02)
            self.keyboard.press(self.keys["up"])
            time.sleep(0.06)
            self.keyboard.release(self.keys["up"])
            self.keyboard.release(self.keys["x"])
            self.keyboard.release(forward)
        elif action == "BACKDASH":
            self._double_tap(back)
        elif action == "AIR_FLY_BACK":
            self._set_held(set())
            self.keyboard.press(self.keys["x"])
            self.keyboard.press(self.keys["up"])
            self.keyboard.press(back)
            time.sleep(0.10)
            self.keyboard.release(back)
            self.keyboard.release(self.keys["up"])
            self.keyboard.release(self.keys["x"])
        elif action == "AIR_SHOOT_B":
            self._set_held(set())
            self.keyboard.press(self.keys["down"])
            time.sleep(0.02)
            self._tap(self.keys["b"])
            self.keyboard.release(self.keys["down"])
        elif action == "AIR_SHOOT_C":
            self._set_held(set())
            self._tap(self.keys["c"])
        elif action == "ATK_A":
            self._set_held(set())
            self._tap(self.keys["a"])
        elif action == "ATK_B":
            self._set_held(set())
            self._tap(self.keys["b"])
        elif action == "ATK_C":
            self._set_held(set())
            self._tap(self.keys["c"])
        elif action == "ATK_6C":
            self._set_held(set())
            self.keyboard.press(forward)
            time.sleep(0.02)
            self._tap(self.keys["c"])
            self.keyboard.release(forward)
        elif action == "COMBO_AAA":
            self._combo_aaa(forward, confirm)
        elif action == "COMBO_KOUHOU":
            self._combo_kouhou(forward, confirm)
        elif action == "COMBO_SUPER":
            self._combo_super(forward, confirm)
        elif action == "SPECIAL_HOUHA":
            self._motion_input(forward, self.keys["b"])
        elif action == "SPECIAL_KOUHOU":
            self._dp_input(forward, self.keys["b"])
        elif action == "SPECIAL_REKKOKEN":
            self._motion_input(back, self.keys["b"])
        elif action == "SPELL_LV1":
            self._set_held(set())
            self._tap(self.keys["y"])
        elif action == "SPELL_MAX":
            self._set_held(set())
            self._tap(self.keys["z"])
        elif action == "GUARD_COUNTER":
            self._set_held(set())
            self.keyboard.press(self.keys["b"])
            self.keyboard.press(self.keys["c"])
            time.sleep(0.05)
            self.keyboard.release(self.keys["c"])
            self.keyboard.release(self.keys["b"])
        elif action == "BORDER_ESCAPE":
            self._double_tap(self.keys["x"])
        elif action == "SKILL_236C":
            self._motion_input(forward, self.keys["c"])
        elif action == "SKILL_623C":
            self._dp_input(forward, self.keys["c"])
        elif action == "SKILL_214C":
            self._motion_input(back, self.keys["c"])
        elif action == "SKILL_22B":
            self._down_down(self.keys["b"])
        elif action == "SKILL_22C":
            self._down_down(self.keys["c"])
        elif action == "AIR_DIVE_KICK":
            self._motion_input(back, self.keys["b"])
        elif action == "AIR_RAIN":
            self._motion_input(forward, self.keys["b"])
        elif action == "SPELL_4Y":
            self._dir_button(back, self.keys["y"])
        elif action == "SPELL_6Y":
            self._dir_button(forward, self.keys["y"])
        elif action == "SPELL_2Y":
            self._dir_button(self.keys["down"], self.keys["y"])
        elif action == "SPELL_4Z":
            self._dir_button(back, self.keys["z"])
        elif action == "SPELL_6Z":
            self._dir_button(forward, self.keys["z"])

    def release_all(self) -> None:
        self._set_held(set())


# ============================================================================
# 5. Built-in Self-Test
# ============================================================================

def run_self_test(telemetry_path: Path) -> int:
    """Verify telemetry parsing, Bayes prediction, Q-learning, and persistence."""
    print("[SELF-TEST] Running Hybrid AI checks (th123_Meirin)...")

    with tempfile.TemporaryDirectory() as tmpdir:
        tmp = Path(tmpdir)
        # (a) Read real shared_telemetry.json if available, else mock JSON
        if telemetry_path.exists():
            data, _, err = read_telemetry(telemetry_path)
            assert err is None and data is not None, f"Real telemetry read failed: {err}"
            print(f"[PASS] Read real telemetry: {telemetry_path.name} (tick={data.get('tick')})")
        else:
            mock_path = tmp / "mock_telemetry.json"
            mock_data = {
                "schema_version": 1,
                "tick": 100,
                "p1": {"x": -100, "hp": 1000, "power": 3000, "state_no": 0, "state_type": "S", "move_type": "I", "ctrl": True, "facing": 1},
                "p2": {"x": -20, "hp": 1000, "power": 3000, "state_no": 0, "state_type": "S", "move_type": "I", "ctrl": True, "facing": -1},
            }
            mock_path.write_text(json.dumps(mock_data), encoding="utf-8")
            data, _, err = read_telemetry(mock_path)
            assert err is None and data is not None, f"Mock telemetry read failed: {err}"
            print("[PASS] Read mock telemetry JSON")

        # (b) State discretization
        p1, p2 = extract_players(data, 1)
        state_key, dist_bucket, enemy_cat, self_cat, dist = discretize_state(p1, p2)
        assert state_key.startswith(f"{dist_bucket}|{enemy_cat}|{self_cat}")
        assert dist >= 0.0
        print(f"[PASS] State discretization -> {state_key} (dist={dist:.1f})")

        # (c) Power, blockstun, and air/ground gating
        valid_0 = get_valid_actions({"power": 0, "state_no": 0, "state_type": "S"})
        valid_2500 = get_valid_actions({"power": 2500, "state_no": 0, "state_type": "S"})
        valid_4500 = get_valid_actions({"power": 4500, "state_no": 0, "state_type": "S"})
        valid_5000 = get_valid_actions({"power": 5000, "state_no": 0, "state_type": "S"})
        valid_block_0 = get_valid_actions({"power": 0, "state_no": 150, "state_type": "S"})
        valid_block_1500 = get_valid_actions({"power": 1500, "state_no": 150, "state_type": "S"})
        valid_air_0 = get_valid_actions({"power": 0, "state_no": 50, "state_type": "A"})
        assert "SPELL_LV1" not in valid_0 and "SPELL_MAX" not in valid_0 and "COMBO_SUPER" not in valid_0
        assert "GUARD_COUNTER" not in valid_0 and "BORDER_ESCAPE" not in valid_0
        assert all(a not in valid_0 for a in AIR_ONLY_ACTIONS)
        assert set(valid_air_0) == {"AIR_FLY_BACK", "AIR_SHOOT_B", "AIR_SHOOT_C", "RETREAT_GUARD", "IDLE"}
        assert "COMBO_AAA" not in valid_air_0 and "HIGH_JUMP_BACK" not in valid_air_0 and "ATK_6C" not in valid_air_0
        assert "SPELL_LV1" in valid_2500 and "SPELL_MAX" not in valid_2500
        assert "SPELL_LV1" in valid_4500 and "SPELL_MAX" in valid_4500 and "COMBO_SUPER" not in valid_4500
        assert "COMBO_SUPER" in valid_5000
        assert "BORDER_ESCAPE" in valid_block_0 and "GUARD_COUNTER" not in valid_block_0
        assert "BORDER_ESCAPE" in valid_block_1500 and "GUARD_COUNTER" in valid_block_1500
        assert is_enemy_down({"state_type": "L", "state_no": 5110}) is True
        assert is_enemy_down({"state_type": "S", "state_no": 5120}) is True
        assert is_enemy_down({"state_type": "S", "state_no": 0}) is False
        valid_mid = get_valid_actions({"power": 0, "state_no": 0, "state_type": "S"}, dist_bucket="MID")
        assert "SPECIAL_KOUHOU" not in valid_mid and "SPECIAL_REKKOKEN" not in valid_mid and "ATK_6C" in valid_mid
        valid_down = get_valid_actions({"power": 5000, "state_no": 0, "state_type": "S"}, dist_bucket="POINT_BLANK", enemy_down=True)
        assert all(a not in valid_down for a in OFFENSIVE_ACTIONS) and "BACKDASH" in valid_down
        print("[PASS] Power, blockstun, air/ground, range & knockdown gating verified")

        # (d) macOS focus check returns bool without raising
        focused = is_game_focused()
        assert isinstance(focused, bool)
        print(f"[PASS] Focus check returned bool ({focused})")

        # (d2) macOS ANSI hardware keycode resolution (layout-independent)
        if sys.platform == "darwin":
            from pynput.keyboard import Key, KeyCode

            special = {
                "KEY_UP": Key.up,
                "KEY_DOWN": Key.down,
                "KEY_LEFT": Key.left,
                "KEY_RIGHT": Key.right,
            }
            for slot, spec in PLAYER_KEY_SPECS.items():
                for name, token in spec.items():
                    resolved = resolve_key_token(token, special, KeyCode, platform="darwin")
                    if token in MAC_ANSI_VK:
                        assert isinstance(resolved, KeyCode) and resolved.vk == MAC_ANSI_VK[token], (
                            f"P{slot} {name} ({token}) failed vk resolution: {resolved}"
                        )
            print("[PASS] macOS hardware ANSI keycodes verified (immune to Thai keyboard layout)")

        # (v5.4-a) Keys come from the game's config.ini; engine defaults when missing
        with tempfile.TemporaryDirectory() as key_tmp:
            cfg = Path(key_tmp) / "config.ini"
            cfg.write_text(
                "[Keys_P1]\nup = W\ndown = s\nleft = a\nright = d\na = u\nb = i\nc = o\nx = j\ny = k\nz = l\n"
                "[Keys_P2]\nup = UP\ndown = DOWN\nleft = LEFT\nright = RIGHT\na = f\nb = g\nc = h\nx = r\ny = t\n"
                "z = Not used\n[Keys_P3]\nup = 8\n",
                encoding="utf-8",
            )
            custom, _ = load_key_specs(cfg)
            assert custom[1]["up"] == "w" and custom[1]["a"] == "u" and custom[2]["left"] == "KEY_LEFT"
            assert custom[2]["z"] == "y", "unsupported entry falls back to the engine default"
            default, src = load_key_specs(Path(key_tmp) / "missing.ini")
            assert "engine defaults" in src
            assert default[1]["left"] == "KEY_LEFT" and default[1]["a"] == "z" and default[1]["x"] == "a"
            assert default[2]["left"] == "j" and default[2]["right"] == "l" and default[2]["a"] == "f"
        all_tokens = {t for spec in PLAYER_KEY_SPECS.values() for t in spec.values()}
        assert all(t.startswith("KEY_") or t in MAC_ANSI_VK for t in all_tokens), all_tokens
        print(f"[PASS] Keys from config.ini (now P1 {PLAYER_KEY_SPECS[1]['left']}/{PLAYER_KEY_SPECS[1]['a']}); defaults when missing")

        # (v5.4-b) Spirit guess for telemetry without Spirit
        sg = SpiritGuess()
        ready_me = {"state_no": 0, "move_type": "I", "ctrl": True}
        sg.on_press("SPECIAL_HOUHA", 10.0, ready_me)
        sg.on_poll(10.1, ready_me)
        assert not sg.blocked(10.1), "still waiting"
        sg.on_poll(10.5, ready_me)
        assert sg.blocked(10.6) and not sg.blocked(10.5 + SPIRIT_COOLDOWN_SEC + 0.01), "no move -> empty for a while"
        sg2 = SpiritGuess()
        sg2.on_press("SPECIAL_HOUHA", 0.0, ready_me)
        sg2.on_poll(0.1, {"state_no": 1000, "move_type": "A", "ctrl": False})
        sg2.on_poll(1.0, ready_me)
        assert not sg2.blocked(1.0), "move came out -> Spirit was there"
        sg3 = SpiritGuess()
        sg3.on_press("ATK_A", 0.0, ready_me)
        sg3.on_press("SPECIAL_HOUHA", 0.0, dict(ready_me, ctrl=False))
        sg3.on_poll(1.0, ready_me)
        assert not sg3.blocked(1.0), "non-Spirit move or no ctrl at press is not counted"
        hidden = get_valid_actions(dict(ready_me, power=0.0, state_type="S", spirit=0.0))
        assert "SPECIAL_HOUHA" not in hidden and "ATK_A" in hidden
        print("[PASS] Spirit guess: no move in 0.35s -> Spirit moves hidden 1.2s; real move or no ctrl -> not counted")

        # (e) Bayes probability convergence & corner escape override
        brain = HybridBrain(rng=random.Random(42))
        for _ in range(12):
            brain.record_enemy_transition("CLOSE", "IDLE", "ATTACK")
        probs = brain.predict_enemy_next("CLOSE", "IDLE")
        assert probs["ATTACK"] > 0.70, f"Expected P(ATTACK) > 0.70, got {probs['ATTACK']:.3f}"
        bonus_guard = brain.bayes_bonus("CLOSE", "ATTACK", "RETREAT_GUARD", probs)
        assert bonus_guard > 0.7, f"Expected positive guard bonus, got {bonus_guard:.2f}"
        assert brain.bayes_bonus("CLOSE", "IDLE", "RETREAT_GUARD", probs) <= 0.0, "No guard bonus when enemy idle"
        streak_scores = {
            a: brain.bayes_bonus("CLOSE", "IDLE", a, probs, guard_streak=GUARD_STREAK_LIMIT)
            for a in ("RETREAT_GUARD", "CROUCH_GUARD", "HIGH_JUMP_BACK", "BACKDASH")
        }
        assert streak_scores["HIGH_JUMP_BACK"] > streak_scores["RETREAT_GUARD"] + 4.0, streak_scores
        assert streak_scores["BACKDASH"] > streak_scores["CROUCH_GUARD"] + 4.0, streak_scores
        print("[PASS] Anti-passivity: guard streak forces escape/zoning over guarding")
        print(f"[PASS] Bayes prediction P(ATTACK|CLOSE,IDLE)={probs['ATTACK']:.2f}, guard_bonus=+{bonus_guard:.2f}")

        # (e2) Corner-stuck detection & escape priority
        stuck = 0
        for _ in range(3):
            stuck = update_corner_stuck_count(stuck, "RETREAT_GUARD", {"x": -200.0}, {"x": -200.5})
        assert stuck == 3, f"Expected stuck=3, got {stuck}"
        assert update_corner_stuck_count(stuck, "RETREAT_GUARD", {"x": -200.0}, {"x": -210.0}) == 0
        assert update_corner_stuck_count(stuck, "HIGH_JUMP_FWD", {"x": -200.0}, {"x": -200.0}) == 0
        esc_action, _, _, _, _ = brain.choose_action(
            "CLOSE|ATTACK|READY",
            "CLOSE",
            "IDLE",
            training=False,
            valid_actions=["RETREAT_GUARD", "CROUCH_GUARD", "HIGH_JUMP_FWD", "JUMP_FWD", "ATK_A"],
            corner_stuck=True,
        )
        assert esc_action == "HIGH_JUMP_FWD", f"Expected HIGH_JUMP_FWD on corner escape, got {esc_action}"
        print(f"[PASS] Corner-stuck detection & escape prioritized {esc_action}")

        # (e3) Blockstun escape, wakeup reversal, air zoning, and hard combo priorities
        blk_action, _, _, _, _ = brain.choose_action(
            "CLOSE|ATTACK|BUSY",
            "CLOSE",
            "ATTACK",
            training=False,
            valid_actions=get_valid_actions({"power": 1500, "state_no": 150, "state_type": "S"}),
            guard_streak=2,
            in_blockstun=True,
        )
        assert blk_action == "GUARD_COUNTER", f"Expected GUARD_COUNTER in blockstun, got {blk_action}"
        blk_no_meter, _, _, _, _ = brain.choose_action(
            "CLOSE|ATTACK|BUSY",
            "CLOSE",
            "ATTACK",
            training=False,
            valid_actions=get_valid_actions({"power": 0, "state_no": 150, "state_type": "S"}),
            guard_streak=2,
            in_blockstun=True,
        )
        assert blk_no_meter == "BORDER_ESCAPE", f"Expected BORDER_ESCAPE with 0 power, got {blk_no_meter}"
        wakeup_action, _, _, _, _ = brain.choose_action(
            "CLOSE|ATTACK|BUSY",
            "CLOSE",
            "ATTACK",
            training=False,
            valid_actions=get_valid_actions({"power": 0, "state_no": 5120, "state_type": "S"}),
            waking_up=True,
        )
        assert wakeup_action == "BACKDASH", f"Expected BACKDASH on wakeup, got {wakeup_action}"
        air_mid_action, _, _, _, _ = brain.choose_action(
            "MID|IDLE|AIR",
            "MID",
            "IDLE",
            training=False,
            valid_actions=get_valid_actions({"power": 0, "state_no": 50, "state_type": "A"}),
            self_cat="AIR",
        )
        assert air_mid_action == "AIR_SHOOT_B", f"Expected AIR_SHOOT_B in MID|AIR, got {air_mid_action}"
        air_pb_action, _, _, _, _ = brain.choose_action(
            "POINT_BLANK|ATTACK|AIR",
            "POINT_BLANK",
            "ATTACK",
            training=False,
            valid_actions=get_valid_actions({"power": 0, "state_no": 50, "state_type": "A"}),
            self_cat="AIR",
        )
        assert air_pb_action == "AIR_FLY_BACK", f"Expected AIR_FLY_BACK in POINT_BLANK|ATTACK|AIR, got {air_pb_action}"
        hit_action, _, _, _, _ = brain.choose_action(
            "POINT_BLANK|HIT|READY",
            "POINT_BLANK",
            "HIT",
            training=False,
            valid_actions=get_valid_actions({"power": 5000, "state_no": 0, "state_type": "S"}),
        )
        assert hit_action == "COMBO_SUPER", f"Expected COMBO_SUPER at POINT_BLANK 5000 power on HIT, got {hit_action}"
        mid_melee_bonus = brain.bayes_bonus("MID", "IDLE", "COMBO_AAA", probs)
        assert mid_melee_bonus < 0.0, f"Expected negative melee bonus at MID, got {mid_melee_bonus}"
        down_action, _, _, _, _ = brain.choose_action(
            "POINT_BLANK|HIT|READY",
            "POINT_BLANK",
            "HIT",
            training=False,
            valid_actions=get_valid_actions({"power": 5000, "state_no": 0, "state_type": "S"}, dist_bucket="POINT_BLANK", enemy_down=True),
            enemy_down=True,
        )
        assert down_action == "BACKDASH", f"Expected BACKDASH on enemy_down, got {down_action}"
        print(
            f"[PASS] Escapes, air zoning, knockdown spacing & anti-whiff verified "
            f"(block={blk_action}/{blk_no_meter}, wakeup={wakeup_action}, air={air_mid_action}/{air_pb_action}, hit={hit_action}, down={down_action})"
        )

        # (f) Q-learning update raises rewarding action & lowers punished action
        s_close = "CLOSE|IDLE|READY"
        q_combo = brain.update_q(s_close, "COMBO_AAA", reward=5.0, next_state=s_close)
        q_idle = brain.update_q(s_close, "IDLE", reward=-4.0, next_state=s_close)
        assert q_combo > 0.0 and q_idle < 0.0
        print(f"[PASS] Q-learning update: COMBO_AAA={q_combo:+.2f}, IDLE={q_idle:+.2f}")

        # (g) Round-reset detection returns None reward
        reset_reward = compute_reward(
            {"hp": 120, "state_no": 0},
            {"hp": 80},
            {"hp": 1000, "state_no": 0},
            {"hp": 1000},
            prev_dist=100.0,
            curr_dist=100.0,
        )
        assert reset_reward is None, f"Expected None on round reset, got {reset_reward}"
        print("[PASS] Round-reset detection returned None")

        # (g2) Anti-turtle, whiff penalty, hit-rate stats, & epsilon decay
        turtle_reward = compute_reward(
            {"hp": 1000, "state_no": 11},
            {"hp": 1000},
            {"hp": 1000, "state_no": 11},
            {"hp": 1000},
            prev_dist=100.0,
            curr_dist=100.0,
            action="CROUCH_GUARD",
            prev_enemy_cat="IDLE",
        )
        assert turtle_reward is not None and abs(turtle_reward - (-0.15)) < 1e-9, f"Expected -0.15, got {turtle_reward}"
        hit_reward = compute_reward(
            {"hp": 1000, "state_no": 200},
            {"hp": 1000},
            {"hp": 1000, "state_no": 200},
            {"hp": 960},
            prev_dist=60.0,
            curr_dist=60.0,
            action="ATK_A",
            prev_enemy_cat="IDLE",
        )
        assert hit_reward is not None and abs(hit_reward - 10.0) < 1e-9, f"Expected +10.0, got {hit_reward}"
        whiff_close = compute_reward(
            {"hp": 1000, "state_no": 200},
            {"hp": 1000},
            {"hp": 1000, "state_no": 0},
            {"hp": 1000, "state_no": 0, "move_type": "I"},
            prev_dist=60.0,
            curr_dist=60.0,
            action="COMBO_AAA",
            prev_enemy_cat="IDLE",
        )
        assert whiff_close is not None and abs(whiff_close - (-0.35)) < 1e-9, f"Expected -0.35, got {whiff_close}"
        whiff_far = compute_reward(
            {"hp": 1000, "state_no": 200},
            {"hp": 1000},
            {"hp": 1000, "state_no": 0},
            {"hp": 1000, "state_no": 0, "move_type": "I"},
            prev_dist=200.0,
            curr_dist=200.0,
            action="COMBO_AAA",
            prev_enemy_cat="IDLE",
        )
        assert whiff_far is not None and abs(whiff_far - (-0.80)) < 1e-9, f"Expected -0.80, got {whiff_far}"
        assert abs(compute_train_epsilon(0) - 0.30) < 1e-9
        assert abs(compute_train_epsilon(6000) - 0.08) < 1e-9
        escape_reward = compute_reward(
            {"hp": 1000, "state_no": 0},
            {"hp": 1000},
            {"hp": 1000, "state_no": 41},
            {"hp": 1000},
            prev_dist=60.0,
            curr_dist=100.0,
            action="HIGH_JUMP_BACK",
            prev_enemy_cat="ATTACK",
        )
        assert escape_reward is not None and abs(escape_reward - 0.25) < 1e-9, f"Expected +0.25, got {escape_reward}"
        brain.record_action_outcome(s_close, "COMBO_AAA", 120.0)
        brain.record_action_outcome(s_close, "COMBO_AAA", 0.0)
        print(
            f"[PASS] Reward & whiff tuning: turtle={turtle_reward:+.2f}, dmg_40={hit_reward:+.2f}, "
            f"whiff_close={whiff_close:+.2f}, whiff_far={whiff_far:+.2f}"
        )

        # (h) Save & reload model JSON preserving exact values & action_stats
        model_path = tmp / "ai_model.json"
        brain.save(model_path)
        reloaded = HybridBrain.load(model_path)
        assert reloaded.transition_counts == brain.transition_counts
        assert abs(reloaded.get_q(s_close, "COMBO_AAA") - q_combo) < 1e-9
        assert abs(reloaded.get_q(s_close, "IDLE") - q_idle) < 1e-9
        assert reloaded.stats["updates"] == 2
        st_rec = reloaded.action_stats[s_close]["COMBO_AAA"]
        assert st_rec["tries"] == 2.0 and st_rec["hits"] == 1.0 and st_rec["total_dmg"] == 120.0
        print("[PASS] Atomic save & reload preserved Bayes + Q-table + hit-rate stats exactly")

        # (v4-a) Opponent Book remembers what this opponent spams
        book = OpponentBook()
        kfm = "Kung Fu Man"
        for _ in range(20):
            book.record_move(kfm, "POINT_BLANK", "ATK200", "ATK200")
        book.record_move(kfm, "POINT_BLANK", "ATK200", "IDLE")
        move_probs, n_ctx = book.predict_moves(kfm, "POINT_BLANK", "ATK200")
        cat = category_probs(move_probs)
        assert n_ctx == 21 and move_probs["ATK200"] > 0.75, move_probs
        assert abs(sum(move_probs.values()) - 1.0) < 1e-9 and cat["ATTACK"] > 0.75, cat
        unknown_probs, unknown_n = book.predict_moves("New Guy", "POINT_BLANK", "IDLE")
        assert unknown_n == 0 and abs(sum(unknown_probs.values()) - 1.0) < 1e-9
        print(f"[PASS] Opponent Book: P(ATK200 | PB, ATK200)={move_probs['ATK200']:.2f}, P(ATTACK)={cat['ATTACK']:.2f}")

        # (v4-b) Counter table learns that Backdash beats the jab and Houha loses to it
        for _ in range(6):
            book.record_counter(kfm, "POINT_BLANK", "ATK200", "SPECIAL_HOUHA", -4.8)
            book.record_counter(kfm, "POINT_BLANK", "ATK200", "BACKDASH", 0.25)
        eu_pb = book.expected_utility(kfm, "POINT_BLANK", move_probs, ["SPECIAL_HOUHA", "BACKDASH", "IDLE"])
        assert eu_pb["BACKDASH"] > eu_pb["IDLE"] > eu_pb["SPECIAL_HOUHA"], eu_pb
        # Category-level fallback: an unseen jab variant still inherits the ATTACK-level lesson
        assert book.utility(kfm, "POINT_BLANK", "ATK240", "SPECIAL_HOUHA") < 0.0
        counter_pick, _, _, _, _ = brain.choose_action(
            "POINT_BLANK|ATTACK|READY",
            "POINT_BLANK",
            "ATTACK",
            training=False,
            valid_actions=["SPECIAL_HOUHA", "BACKDASH"],
            probs=cat,
            eu=eu_pb,
        )
        assert counter_pick == "BACKDASH", counter_pick
        print(f"[PASS] Counter EU: BACKDASH={eu_pb['BACKDASH']:+.2f} > HOUHA={eu_pb['SPECIAL_HOUHA']:+.2f} -> picked {counter_pick}")

        # (v4-c) Safe-commit: no slow moves up close under fire; learned interrupt rate also blocks
        acts = ["SPECIAL_HOUHA", "ATK_6C", "BACKDASH", "ATK_A"]
        under_fire = filter_risky_actions(acts, book, kfm, "POINT_BLANK", "ATTACK", 0.9)
        assert "SPECIAL_HOUHA" not in under_fire and "ATK_6C" not in under_fire and "BACKDASH" in under_fire
        assert filter_risky_actions(acts, book, kfm, "MID", "ATTACK", 0.9) == acts
        assert filter_risky_actions(acts, book, kfm, "CLOSE", "IDLE", 0.1) == acts
        for i in range(8):
            book.record_commit(kfm, "CLOSE", "ATK_6C", interrupted=i < 6)
        calm = filter_risky_actions(acts, book, kfm, "CLOSE", "IDLE", 0.1)
        assert "ATK_6C" not in calm and "SPECIAL_HOUHA" in calm, calm
        assert filter_risky_actions(["ATK_6C"], book, kfm, "CLOSE", "ATTACK", 0.9) == ["ATK_6C"]
        print(f"[PASS] Safe-commit: under fire kept {under_fire}; 6C interrupt rate={book.interrupt_rate(kfm, 'CLOSE', 'ATK_6C'):.2f} blocked")

        # (v5.5) Commit tracker: a move is judged only once it has really ended
        jump = {"hp": 1000, "move_type": "I", "ctrl": True, "state_no": 40}
        shot = {"hp": 1000, "move_type": "A", "ctrl": False, "state_no": 730}
        idle = {"hp": 1000, "move_type": "I", "ctrl": True, "state_no": 0}
        ct = CommitTracker()
        ct.open("AIR_SHOOT_C", "POINT_BLANK", "X", "POINT_BLANK|IDLE|READY", 0.0, jump)
        assert ct.waiting_start(0.1) and not ct.waiting_start(0.3), "input guard 0.25 s"
        assert ct.poll(0.10, jump) is None, "jumping: shot not started, still open"
        assert ct.poll(0.30, shot) is None and not ct.waiting_start(0.30)
        assert ct.poll(0.40, {"hp": 900, "move_type": "H", "ctrl": False, "state_no": 5000}) is None, "combo: stay open"
        assert ct.poll(0.60, {"hp": 700, "move_type": "H", "ctrl": False, "state_no": 5001}) is None
        done = ct.poll(1.00, idle)
        assert done and done["interrupted"] and done["dmg_taken"] == 300.0 and done["started"], done
        ct.open("SPECIAL_HOUHA", "MID", "X", "MID|IDLE|READY", 0.0, idle)
        ct.poll(0.2, dict(shot, state_no=1000))
        assert ct.poll(1.0, idle) is None, "ended, inside grace"
        late = ct.poll(1.5, idle)
        assert late and not late["interrupted"], "finished cleanly"
        ct.open("SPECIAL_HOUHA", "MID", "X", "MID|IDLE|READY", 0.0, idle)
        ct.poll(0.3, shot)
        ct.poll(0.5, idle)
        after = ct.poll(1.2, {"hp": 950, "move_type": "H", "ctrl": False, "state_no": 5000})
        assert after is not None and not after["interrupted"], "hit long after the move is not its fault"
        ct.open("SPECIAL_HOUHA", "MID", "X", "MID|IDLE|READY", 0.0, idle)
        never = ct.poll(0.7, idle)
        assert never and not never["started"], "never came out -> not a commit"
        ct.open("ATK_A", "CLOSE", "X", "k", 0.0, idle)
        prev = ct.open("ATK_B", "CLOSE", "X", "k", 0.1, idle)
        assert prev and prev["action"] == "ATK_A", "a new press closes the open record"
        # corrected rates now block slow moves at MID too (per opponent)
        mid_book = OpponentBook()
        for i in range(10):
            mid_book.record_commit("Chirno", "MID", "SPECIAL_HOUHA", interrupted=i < 6)
            mid_book.record_commit("Nakoruru", "MID", "SPECIAL_HOUHA", interrupted=i < 2)
        mid_acts = ["SPECIAL_HOUHA", "ATK_A"]
        assert filter_risky_actions(mid_acts, mid_book, "Chirno", "MID", "IDLE", 0.1) == ["ATK_A"]
        assert filter_risky_actions(mid_acts, mid_book, "Nakoruru", "MID", "IDLE", 0.1) == mid_acts
        assert "commits_v2" in mid_book.profile("Chirno") and mid_book.profile("Chirno")["commits"] == {}
        print(f"[PASS] Commit tracker: jump->shot->hit = interrupted (300 dmg); clean / late hit / never started handled; "
              f"MID Houha blocked vs Chirno ({mid_book.interrupt_rate('Chirno', 'MID', 'SPECIAL_HOUHA'):.2f}), "
              f"kept vs Nakoruru ({mid_book.interrupt_rate('Nakoruru', 'MID', 'SPECIAL_HOUHA'):.2f})")

        # (v5.6) Air shots gated by the learned rate; press during an old move waits for a new state
        air_acts = ["AIR_FLY_BACK", "AIR_SHOOT_B", "AIR_SHOOT_C", "RETREAT_GUARD", "IDLE"]
        air_book = OpponentBook()
        assert filter_risky_actions(air_acts, air_book, "Chirno", "POINT_BLANK", "ATTACK", 0.9) == air_acts, \
            "no data: air shots not blanket-blocked"
        for i in range(10):
            air_book.record_commit("Chirno", "POINT_BLANK", "AIR_SHOOT_C", interrupted=i < 7)
            air_book.record_commit("Lilly", "POINT_BLANK", "AIR_SHOOT_C", interrupted=i < 1)
        assert "AIR_SHOOT_C" not in filter_risky_actions(air_acts, air_book, "Chirno", "POINT_BLANK", "IDLE", 0.1)
        assert "AIR_SHOOT_C" in filter_risky_actions(air_acts, air_book, "Lilly", "POINT_BLANK", "IDLE", 0.1)
        old_atk = {"hp": 1000, "move_type": "A", "ctrl": False, "state_no": 750}
        ct = CommitTracker()
        ct.open("SPELL_LV1", "POINT_BLANK", "X", "k", 0.0, old_atk)
        assert ct.poll(0.1, old_atk) is None and not ct.rec["started"], "old move's A is not the spell starting"
        assert ct.poll(0.2, {"hp": 900, "move_type": "H", "ctrl": False, "state_no": 5000}) is None
        assert ct.rec is not None and not ct.rec["interrupted"], "hit while still in the old move: not the spell's"
        stuck = ct.poll(0.7, {"hp": 800, "move_type": "H", "ctrl": False, "state_no": 5001})
        assert stuck and not stuck["started"], "spell never came out -> not a commit"
        ct.open("SPELL_LV1", "POINT_BLANK", "X", "k", 0.0, old_atk)
        assert ct.poll(0.1, dict(old_atk, state_no=3000)) is None and ct.rec["started"], "new attack state = started"
        print("[PASS] v5.6: air shot C blocked vs Chirno (rate "
              f"{air_book.interrupt_rate('Chirno', 'POINT_BLANK', 'AIR_SHOOT_C'):.2f}), kept vs Lilly; "
              "press during an old move waits for a new state")

        # (v4-d) Reflex events
        idle_me = {"state_no": 0, "state_type": "S", "move_type": "I", "ctrl": True}
        hurt_me = {"state_no": 5000, "state_type": "S", "move_type": "H", "ctrl": False}
        guard_me = {"state_no": 150, "state_type": "S", "move_type": "I", "ctrl": False}
        atk_en = {"state_no": 200, "move_type": "A"}
        idle_en = {"state_no": 0, "move_type": "I"}
        assert detect_reflex(idle_me, atk_en, guard_me, atk_en, "POINT_BLANK") == "BLOCKSTUN"
        assert detect_reflex(hurt_me, atk_en, idle_me, atk_en, "POINT_BLANK") == "RECOVER"
        assert detect_reflex(idle_me, atk_en, idle_me, idle_en, "CLOSE") == "PUNISH"
        assert detect_reflex(idle_me, atk_en, idle_me, idle_en, "FAR") is None
        assert detect_reflex(idle_me, idle_en, idle_me, idle_en, "POINT_BLANK") is None
        assert detect_reflex(None, None, idle_me, idle_en, "POINT_BLANK") is None
        print("[PASS] Reflex events: BLOCKSTUN / RECOVER / PUNISH detected, none when calm or far")

        # (v5.3) Jump-in defence: track one jump, ANTI_AIR reflex, safe-commit at MID
        me_x = {"x": 0.0, "state_type": "S", "move_type": "I", "ctrl": True, "state_no": 0}
        def jumper(x: float, vx: float = 0.0, st: str = "A", mv: str = "A") -> dict[str, Any]:
            return {"x": x, "vx": vx, "state_type": st, "move_type": mv, "state_no": 630}
        c, inc = track_jump_in(False, me_x, jumper(180.0), me_x, jumper(170.0))
        assert c and inc, "air + gap shrinking -> incoming"
        c2, inc2 = track_jump_in(c, me_x, jumper(170.0), me_x, jumper(170.0))
        assert c2 and inc2, "no movement on a repeated telemetry frame keeps the jump incoming"
        assert track_jump_in(False, me_x, jumper(170.0), me_x, jumper(180.0)) == (False, False), "leaving"
        assert track_jump_in(False, me_x, jumper(300.0), me_x, jumper(250.0)) == (True, False), "closing but too far"
        assert track_jump_in(False, me_x, jumper(170.0), me_x, jumper(170.0, vx=2.0)) == (True, True), "vx forward"
        assert track_jump_in(True, me_x, jumper(170.0), me_x, jumper(160.0, st="S")) == (False, False), "landed"
        assert track_jump_in(True, me_x, jumper(170.0), me_x, jumper(160.0, mv="H")) == (False, False), "juggled"
        assert detect_reflex(idle_me, idle_en, idle_me, idle_en, "MID", anti_air=True) == "ANTI_AIR"
        air_me = dict(idle_me, state_type="A")
        assert detect_reflex(idle_me, idle_en, air_me, idle_en, "MID", anti_air=True) is None, "we are airborne"
        busy_me = dict(idle_me, ctrl=False)
        assert detect_reflex(idle_me, idle_en, busy_me, idle_en, "MID", anti_air=True) is None, "no ctrl"
        assert "CROUCH_GUARD" not in REFLEX_CANDIDATES["ANTI_AIR"]
        mid_in = filter_risky_actions(acts, book, kfm, "MID", "AIR", 0.1, incoming=True)
        assert "SPECIAL_HOUHA" not in mid_in and "BACKDASH" in mid_in, mid_in
        assert filter_risky_actions(acts, book, kfm, "MID", "AIR", 0.1) == acts, "MID without jump-in unchanged"
        print(f"[PASS] Jump-in: incoming tracked across repeated frames; ANTI_AIR on ground+ctrl; MID safe-commit kept {mid_in}")

        # (v5.2) Frame data: range filter, slow moves, punish window (uses meirin_frame_data.json)
        if FRAME_DATA:
            ready = {"power": 0.0, "spirit": 1000.0, "skill_set": 0, "palno": 1, "state_no": 0,
                     "state_type": "S", "ctrl": True}
            far = get_valid_actions(ready, dist_bucket="MID", dist=200.0)
            assert "ATK_A" not in far and "COMBO_AAA" not in far, far   # 5A reaches ~83 px
            assert "SPECIAL_HOUHA" in far and "ATK_6C" in far, far     # shots are never range-limited
            near = get_valid_actions(ready, dist_bucket="POINT_BLANK", dist=50.0)
            assert "ATK_A" in near, near
            assert "ATK_6C" in SLOW_ACTIONS and "ATK_A" not in SLOW_ACTIONS and "SPELL_LV1" not in SLOW_ACTIONS
            stuck_en = {"move_type": "I", "ctrl": False, "anim_time": -6}
            assert punish_window(stuck_en) == 6
            assert punish_window({"move_type": "I", "ctrl": True, "anim_time": -6}) is None
            assert punish_window({"move_type": "I", "ctrl": False}) is None   # schema 2: unknown
            fast = punish_candidates(["ATK_A", "ATK_6C", "SPECIAL_KOUHOU", "SPECIAL_HOUHA"], "A", 50.0, 6)
            assert fast == ["ATK_A"], fast   # 5A hits on frame 5; Kouhou (10) and shots are too slow
            assert "SPECIAL_KOUHOU" in punish_candidates(["ATK_A", "SPECIAL_KOUHOU"], "A", 50.0, 12)
            assert punish_candidates(["ATK_A"], "A", 200.0, 30) == []   # fast enough but out of reach
            print(f"[PASS] Frame data: 5A dropped at 200px, shots kept; slow={len(SLOW_ACTIONS)} moves; "
                  f"opponent stuck 6f -> {fast}")
        else:
            print("[SKIP] Frame data: meirin_frame_data.json not found")

        # (v4-e) Wakeup no longer rewards non-invulnerable Kouhou
        wake_kouhou = brain.bayes_bonus("CLOSE", "ATTACK", "SPECIAL_KOUHOU", probs, waking_up=True)
        wake_spell = brain.bayes_bonus("CLOSE", "ATTACK", "SPELL_LV1", probs, waking_up=True)
        assert wake_spell > wake_kouhou, (wake_spell, wake_kouhou)
        print(f"[PASS] Wakeup bonus: SPELL_LV1={wake_spell:+.2f} > KOUHOU={wake_kouhou:+.2f}")

        # (v4-f) Q max ignores actions that are illegal in the next state
        q_brain = HybridBrain(rng=random.Random(0))
        q_brain.q_table["NEXT"] = {"SPELL_MAX": 100.0, "IDLE": 1.0}
        q_legal = q_brain.update_q("PREV", "IDLE", 0.0, "NEXT", alpha=1.0, gamma=0.5, next_actions=["IDLE"])
        assert abs(q_legal - 0.5) < 1e-9, q_legal
        print(f"[PASS] Q target uses legal next actions only (got {q_legal:+.2f}, not +50.00)")

        # (v4-g) Hit-confirm stops the combo after a whiffed 5A (fake keyboard, no real keys)
        class FakeKeyboard:
            def __init__(self) -> None:
                self.presses: list[Any] = []

            def press(self, key: Any) -> None:
                self.presses.append(key)

            def release(self, key: Any) -> None:
                pass

        actuator = KeyboardActuator(1)
        fake = FakeKeyboard()
        actuator.keyboard = fake
        actuator.apply_action("COMBO_AAA", 1, confirm=lambda: False)
        assert fake.presses == [actuator.keys["a"]], fake.presses
        fake.presses.clear()
        actuator.apply_action("COMBO_AAA", 1, confirm=lambda: True)
        assert len(fake.presses) > 3, fake.presses
        print(f"[PASS] Hit-confirm: whiff -> 1 key press, confirmed -> {len(fake.presses)} presses")

        # (v4-h) Book save & reload
        book.record_round(kfm, won=True)
        book_path = tmp / "opponent_profiles.json"
        book.save(book_path)
        book2 = OpponentBook.load(book_path)
        assert book2.predict_moves(kfm, "POINT_BLANK", "ATK200") == book.predict_moves(kfm, "POINT_BLANK", "ATK200")
        assert abs(book2.utility(kfm, "POINT_BLANK", "ATK200", "BACKDASH") - book.utility(kfm, "POINT_BLANK", "ATK200", "BACKDASH")) < 1e-9
        assert book2.profile(kfm)["rounds"] == {"won": 1, "lost": 0}
        assert OpponentBook.load(tmp / "missing.json").profiles == {}
        print("[PASS] Opponent Book save & reload preserved moves, counters, commits, rounds")

        # (v5-a) Skill stance from var(48), with colour fallback; stance B gets its own state keys
        assert skill_stance({"skill_set": 1}) == "B" and skill_stance({"skill_set": 0, "palno": 7}) == "A"
        assert skill_stance({"palno": 7}) == "B" and skill_stance({"palno": 1}) == "A" and skill_stance({}) == "A"
        me_a = {"x": -50, "state_type": "S", "ctrl": True, "skill_set": 0}
        me_b = dict(me_a, skill_set=1)
        en = {"x": 0, "move_type": "I", "state_type": "S"}
        key_a = discretize_state(me_a, en)[0]
        key_b = discretize_state(me_b, en)[0]
        assert key_a == "POINT_BLANK|IDLE|READY" and key_b == "POINT_BLANK|IDLE|READY|B", (key_a, key_b)
        print(f"[PASS] Stance keys: A={key_a}, B={key_b}")

        # (v5-b) Spirit, stance and Power gating for the new moves
        ground_a = get_valid_actions({"power": 0, "state_type": "S", "spirit": 500, "skill_set": 0})
        ground_b = get_valid_actions({"power": 0, "state_type": "S", "spirit": 500, "skill_set": 1})
        air_a = get_valid_actions({"power": 0, "state_type": "A", "spirit": 500, "skill_set": 0})
        air_b = get_valid_actions({"power": 0, "state_type": "A", "spirit": 500, "skill_set": 1})
        low_sp = get_valid_actions({"power": 0, "state_type": "S", "spirit": 100, "skill_set": 1})
        assert {"SKILL_22B", "SKILL_22C", "SKILL_236C", "SKILL_214C", "SKILL_623C"} <= set(ground_a)
        assert "SKILL_623C" not in ground_b and "SKILL_22B" in ground_b
        assert "AIR_DIVE_KICK" in air_b and "AIR_RAIN" in air_b
        assert "AIR_DIVE_KICK" not in air_a and "AIR_RAIN" not in air_a
        assert all(a not in low_sp for a in SPIRIT_COST), [a for a in low_sp if a in SPIRIT_COST]
        assert "ATK_A" in low_sp and "BACKDASH" in low_sp
        p3000 = get_valid_actions({"power": 3000, "state_type": "S", "spirit": 500})
        p5000 = get_valid_actions({"power": 5000, "state_type": "S", "spirit": 500})
        assert {"SPELL_4Y", "SPELL_6Y", "SPELL_2Y"} <= set(p3000) and "SPELL_4Z" not in p3000
        assert {"SPELL_4Z", "SPELL_6Z"} <= set(p5000)
        print(
            f"[PASS] Gating: stance A ground={len(ground_a)} / B air has dive kick; "
            f"Spirit 100 blocks {len(SPIRIT_COST)} B/C moves; spells need 3000/5000 Power"
        )

        # (v5-c) Stance-A bonuses are skipped for inputs that change meaning in stance B
        wake_a = brain.bayes_bonus("CLOSE", "ATTACK", "SPECIAL_HOUHA", probs, waking_up=False)
        mid_houha_a = brain.bayes_bonus("MID", "IDLE", "SPECIAL_HOUHA", probs)
        mid_houha_b = brain.bayes_bonus("MID", "IDLE", "SPECIAL_HOUHA", probs, stance="B")
        assert mid_houha_a > 0.0 and mid_houha_b == 0.0, (mid_houha_a, mid_houha_b, wake_a)
        print(f"[PASS] Stance B skips A-only bonus (Houha at MID: A={mid_houha_a:+.2f}, B={mid_houha_b:+.2f})")

        # (v5-d) Key sequences of the new moves (fake keyboard, no real keys)
        k = actuator.keys
        expected = {
            "SKILL_22B": [k["down"], k["down"], k["b"]],
            "SKILL_22C": [k["down"], k["down"], k["c"]],
            "SKILL_236C": [k["down"], k["right"], k["c"]],
            "SKILL_214C": [k["down"], k["left"], k["c"]],
            "AIR_DIVE_KICK": [k["down"], k["left"], k["b"]],
            "AIR_RAIN": [k["down"], k["right"], k["b"]],
            "SPELL_4Y": [k["left"], k["y"]],
            "SPELL_6Y": [k["right"], k["y"]],
            "SPELL_2Y": [k["down"], k["y"]],
            "SPELL_4Z": [k["left"], k["z"]],
            "SPELL_6Z": [k["right"], k["z"]],
        }
        for act, keys in expected.items():
            fake.presses.clear()
            actuator.apply_action(act, 1)
            assert fake.presses == keys, (act, fake.presses, keys)
        fake.presses.clear()
        actuator.apply_action("SPELL_4Y", -1)  # facing left: back is the right key
        assert fake.presses == [k["right"], k["y"]], fake.presses
        print(f"[PASS] Key sequences verified for {len(expected)} new moves (and facing flip)")

        # (v5-e) Count-based exploration favours moves that have not been tried in this state
        ex_brain = HybridBrain(rng=random.Random(7))
        ex_brain.action_stats["S"] = {"ATK_A": {"tries": 200.0, "hits": 0.0, "total_dmg": 0.0}}
        picks = [
            ex_brain.choose_action("S", "CLOSE", "IDLE", training=True, epsilon=1.0,
                                   valid_actions=["ATK_A", "SKILL_22B"])[0]
            for _ in range(400)
        ]
        new_share = picks.count("SKILL_22B") / len(picks)
        assert new_share > 0.9, new_share
        print(f"[PASS] Count-based exploration: untried SKILL_22B picked {new_share:.0%} vs ATK_A tried 200x")

        # (v5-f) Stance-B warm start from stance-A Q values (except remapped inputs)
        ws = HybridBrain(rng=random.Random(0))
        ws.q_table["CLOSE|IDLE|READY"] = {"ATK_B": 20.0, "SPECIAL_HOUHA": 30.0}
        assert ws.get_q("CLOSE|IDLE|READY|B", "ATK_B") == 20.0
        assert ws.get_q("CLOSE|IDLE|READY|B", "SPECIAL_HOUHA") == 0.0
        new_q = ws.update_q("CLOSE|IDLE|READY|B", "ATK_B", reward=0.0, next_state="X", alpha=0.5, gamma=0.0)
        assert abs(new_q - 10.0) < 1e-9 and ws.q_table["CLOSE|IDLE|READY"]["ATK_B"] == 20.0, new_q
        print(f"[PASS] Stance-B warm start: ATK_B borrows A's +20.00, update -> {new_q:+.2f}; A row untouched")

        # (i) Existing real ai_model.json backward compatibility
        if DEFAULT_MODEL_PATH.exists():
            real_brain = HybridBrain.load(DEFAULT_MODEL_PATH)
            assert isinstance(real_brain.get_q("CLOSE|IDLE|READY", "COMBO_AAA"), float)
            print(f"[PASS] Loaded existing {DEFAULT_MODEL_PATH.name} (updates={real_brain.stats['updates']})")

    print("[SELF-TEST] All checks passed!")
    return 0


# ============================================================================
# 6. Main Loop & CLI
# ============================================================================

def main() -> int:
    parser = argparse.ArgumentParser(
        description="Hybrid Bayes + Q-Learning AI for Ikemen GO (th123_Meirin)",
    )
    parser.add_argument(
        "--player",
        type=int,
        choices=[1, 2],
        default=1,
        help="Player slot controlled by AI (1 or 2, default: 1)",
    )
    parser.add_argument(
        "--mode",
        choices=["train", "play"],
        default="train",
        help="train updates model & explores; play uses learned policy (default: train)",
    )
    parser.add_argument(
        "--telemetry",
        type=Path,
        default=DEFAULT_TELEMETRY_PATH,
        help="Path to shared_telemetry.json",
    )
    parser.add_argument(
        "--model",
        type=Path,
        default=DEFAULT_MODEL_PATH,
        help="Path to ai_model.json",
    )
    parser.add_argument(
        "--step-sec",
        type=float,
        default=0.10,
        help="Normal decision interval in seconds (default: 0.10)",
    )
    parser.add_argument(
        "--poll-sec",
        type=float,
        default=0.016,
        help="Telemetry poll interval; reflex events decide immediately (default: 0.016 = 1 frame)",
    )
    parser.add_argument(
        "--book",
        type=Path,
        default=DEFAULT_BOOK_PATH,
        help="Path to opponent_profiles.json (per-opponent memory, learns in play mode too)",
    )
    parser.add_argument(
        "--stale-sec",
        type=float,
        default=2.0,
        help="Release keys if telemetry is older than this many seconds (default: 2.0)",
    )
    parser.add_argument(
        "--epsilon",
        type=float,
        default=None,
        help="Override exploration rate (default: 0.25 in train, 0.0 in play)",
    )
    parser.add_argument(
        "--no-focus-check",
        action="store_true",
        help="Disable macOS frontmost-window Auto-Pause check",
    )
    parser.add_argument(
        "--self-test",
        action="store_true",
        help="Run built-in verification tests without opening keyboard control",
    )
    args = parser.parse_args()

    if args.self_test:
        return run_self_test(args.telemetry)

    if not has_input_permission():
        print(
            "ERROR: macOS is blocking key presses from this terminal (Accessibility not granted).\n"
            "The bot would stand still for the whole match. Fix: run from macOS Terminal.app, and in\n"
            "System Settings > Privacy & Security > Accessibility turn ON the app you run Python from\n"
            "(Terminal / iTerm / VS Code), then reopen that app and run this command again.",
            file=sys.stderr,
        )
        return 2

    training = args.mode == "train"
    brain = HybridBrain.load(args.model)
    book = OpponentBook.load(args.book)
    actuator = KeyboardActuator(args.player)

    initial_eps = (
        args.epsilon
        if args.epsilon is not None
        else (compute_train_epsilon(brain.stats["updates"]) if training else 0.0)
    )
    eps_desc = f"{initial_eps:.2f}" if args.epsilon is not None or not training else f"{initial_eps:.2f} (auto-decay->0.08)"
    print(
        f"Hybrid AI v5.2 (th123_Meirin) started | player=P{args.player} mode={args.mode} "
        f"epsilon={eps_desc} auto_pause={not args.no_focus_check} model={args.model.name} "
        f"(updates={brain.stats['updates']}, transitions={brain.stats['transitions']}) "
        f"book={args.book.name} (opponents={len(book.profiles)})"
    )
    if FRAME_DATA:
        print(f"Frame data: {FRAME_DATA_PATH.name} ({len(FRAME_DATA.get('states', {}))} moves), "
              f"slow moves: {', '.join(sorted(SLOW_ACTIONS))}", flush=True)
    else:
        print(f"Frame data: {FRAME_DATA_PATH.name} not found; range filter and punish windows are off", flush=True)
    keys = PLAYER_KEY_SPECS[args.player]
    print(
        f"Keys P{args.player} from {KEY_SPEC_SOURCE}: "
        + " ".join(f"{k}={keys[k].replace('KEY_', '')}" for k in KEY_FIELDS),
        flush=True,
    )
    print(f"Watching {args.telemetry}; click Ikemen GO window to activate. Ctrl+C to stop.")

    def enemy_got_hit() -> bool:
        """Hit-confirm: re-read telemetry and check the opponent is in hitstun."""
        data, _, _ = read_telemetry(args.telemetry)
        if data is None:
            return False
        _, enemy = extract_players(data, args.player)
        return str(enemy.get("move_type") or "") == "H"

    # Decision-level memory (the previous decision and what happened since)
    prev_state: str | None = None
    prev_action: str | None = None
    prev_self: dict[str, Any] | None = None
    prev_enemy: dict[str, Any] | None = None
    prev_dist_bucket: str | None = None
    prev_enemy_cat: str | None = None
    prev_opp_id: str | None = None
    prev_dist: float = 0.0
    corner_stuck_steps: int = 0
    guard_streak: int = 0
    busy_since: float | None = None
    pending_dmg_dealt: float = 0.0
    pending_dmg_taken: float = 0.0
    pending_enemy_hit: bool = False
    pending_enemy_blocked: bool = False
    pending_opp_attack: str | None = None
    pending_interrupted: bool = False
    # Poll-level memory (the previous telemetry frame)
    poll_self: dict[str, Any] | None = None
    poll_enemy: dict[str, Any] | None = None
    last_self_hp: float | None = None
    last_enemy_hp: float | None = None
    # v5.3 jump-in tracking: closing = this jump has come nearer; armed = ANTI_AIR not yet used this jump
    jump_closing: bool = False
    anti_air_armed: bool = True
    # v5.4 Spirit guess, used only when the telemetry has no "spirit" (teacher's schema 1)
    spirit_guess = SpiritGuess()
    # v5.5 follows each pressed attack until it is really over (commit stats + delayed Q penalty)
    commit_tracker = CommitTracker()
    last_decision_time: float = 0.0
    last_air_tech_time: float = 0.0
    last_wait_msg: str | None = None
    round_over: bool = False
    decisions: int = 0

    def reset_tracking() -> None:
        nonlocal prev_state, prev_opp_id, corner_stuck_steps, guard_streak, busy_since
        nonlocal pending_dmg_dealt, pending_dmg_taken, pending_enemy_hit, pending_enemy_blocked
        nonlocal pending_opp_attack, pending_interrupted, poll_self, poll_enemy
        nonlocal last_self_hp, last_enemy_hp, jump_closing, anti_air_armed
        jump_closing = False
        anti_air_armed = True
        spirit_guess.reset()
        commit_tracker.close()
        prev_state = None
        prev_opp_id = None
        corner_stuck_steps = 0
        guard_streak = 0
        busy_since = None
        pending_dmg_dealt = 0.0
        pending_dmg_taken = 0.0
        pending_enemy_hit = False
        pending_enemy_blocked = False
        pending_opp_attack = None
        pending_interrupted = False
        poll_self = None
        poll_enemy = None
        last_self_hp = None
        last_enemy_hp = None

    def finish_commit(rec: dict[str, Any] | None) -> None:
        """A tracked attack is over: count it in the Opponent Book; in training, charge the damage to it."""
        if rec is None or not rec["started"]:
            return  # never came out: says nothing about being interrupted
        book.record_commit(rec["opp"], rec["bucket"], rec["action"], rec["interrupted"])
        if rec["interrupted"]:
            msg = f"COMMIT {rec['action']} @{rec['bucket']} INTERRUPTED (took {rec['dmg_taken']:.0f})"
            if training and rec["dmg_taken"] > 0.0:
                # The normal Q step was already done at the next decision, usually before this damage.
                new_q = brain.update_q(
                    rec["state_key"], rec["action"], -COMMIT_DMG_WEIGHT * rec["dmg_taken"],
                    rec["state_key"], gamma=0.0,
                )
                msg += f" -> Q({rec['state_key']},{rec['action']})={new_q:+.2f}"
            rate = book.interrupt_rate(rec["opp"], rec["bucket"], rec["action"])
            print(f"{msg} | rate now {rate:.2f}", flush=True)

    try:
        while True:
            if not args.no_focus_check and not is_game_focused():
                actuator.release_all()
                reset_tracking()
                msg = "PAUSED: Ikemen GO not focused (click game window to resume)"
                if msg != last_wait_msg:
                    print(msg, flush=True)
                    last_wait_msg = msg
                time.sleep(args.step_sec)
                continue

            data, mtime, error = read_telemetry(args.telemetry)
            if data is None or mtime is None:
                actuator.release_all()
                reset_tracking()
                msg = f"WAITING: {error}"
                if msg != last_wait_msg:
                    print(msg, flush=True)
                    last_wait_msg = msg
                time.sleep(args.poll_sec)
                continue

            age = time.time() - mtime
            if age > args.stale_sec:
                actuator.release_all()
                reset_tracking()
                msg = f"WAITING: telemetry stale ({age:.1f}s); game paused or not running"
                if msg != last_wait_msg:
                    print(msg, flush=True)
                    last_wait_msg = msg
                time.sleep(args.step_sec)
                continue

            last_wait_msg = None
            self_snap, enemy_snap = extract_players(data, args.player)
            self_hp = float(self_snap.get("hp") or 0.0)
            enemy_hp = float(enemy_snap.get("hp") or 0.0)
            opp_name = str(enemy_snap.get("char_name") or "unknown")

            if self_hp <= 0.0 or enemy_hp <= 0.0:
                if not round_over and (self_hp > 0.0 or enemy_hp > 0.0):
                    won = self_hp > 0.0
                    book.record_round(opp_name, won)
                    book.save(args.book)
                    rounds = book.profile(opp_name)["rounds"]
                    print(
                        f"ROUND {'WON' if won else 'LOST'} vs {opp_name} "
                        f"(total won={rounds['won']} lost={rounds['lost']})",
                        flush=True,
                    )
                round_over = True
                actuator.release_all()
                reset_tracking()
                time.sleep(args.poll_sec)
                continue
            round_over = False

            state_key, dist_bucket, enemy_cat, self_cat, dist = discretize_state(self_snap, enemy_snap)
            self_state_no = int(self_snap.get("state_no") or 0)
            self_ctrl = bool(self_snap.get("ctrl"))
            facing = int(self_snap.get("facing") or 1)
            enemy_state_no = int(enemy_snap.get("state_no") or 0)
            enemy_move = str(enemy_snap.get("move_type") or "I")
            opp_id_now = opponent_move_id(enemy_snap, enemy_cat)

            spirit_known = self_snap.get("spirit") is not None
            if not spirit_known:
                spirit_guess.on_poll(time.monotonic(), self_snap)
            finish_commit(commit_tracker.poll(time.monotonic(), self_snap))

            # --- Every poll: accumulate what happens during the current action ---
            if last_enemy_hp is not None and enemy_hp < last_enemy_hp:
                pending_dmg_dealt += last_enemy_hp - enemy_hp
            if last_self_hp is not None and self_hp < last_self_hp:
                pending_dmg_taken += last_self_hp - self_hp
            if enemy_move == "H":
                pending_enemy_hit = True
            if enemy_state_no in GUARD_HIT_STATES:
                pending_enemy_blocked = True
            if pending_opp_attack is None and enemy_cat == "ATTACK":
                pending_opp_attack = opp_id_now
            if (
                poll_self is not None
                and str(poll_self.get("move_type") or "I") == "A"
                and str(self_snap.get("move_type") or "I") == "H"
            ):
                pending_interrupted = True
            last_self_hp = self_hp
            last_enemy_hp = enemy_hp
            jump_closing, incoming = track_jump_in(jump_closing, poll_self, poll_enemy, self_snap, enemy_snap)
            if str(enemy_snap.get("state_type") or "S") != "A":
                anti_air_armed = True  # opponent landed: the next jump may trigger ANTI_AIR again
            reflex = detect_reflex(
                poll_self, poll_enemy, self_snap, enemy_snap, dist_bucket, anti_air=incoming and anti_air_armed
            )
            if reflex == "ANTI_AIR":
                anti_air_armed = False
            poll_self, poll_enemy = self_snap, enemy_snap

            # Reflex Layer: Auto Air-Tech when tumbling in mid-air (State 5050), rate-limited
            if self_state_no in AIR_FALL_RECOVERY_STATES:
                now = time.monotonic()
                if now - last_air_tech_time >= args.step_sec:
                    actuator.air_tech(facing)
                    last_air_tech_time = now
                    print(f"state=({state_key}) | REFLEX=AIR_TECH (state_no={self_state_no})", flush=True)
                time.sleep(args.poll_sec)
                continue

            in_blockstun = self_state_no in GUARD_HIT_STATES
            waking_up = self_state_no in WAKEUP_STATES

            # Normal decisions every step_sec; reflex events decide immediately
            now = time.monotonic()
            if reflex is None and (now - last_decision_time < args.step_sec or commit_tracker.waiting_start(now)):
                time.sleep(args.poll_sec)
                continue

            # Wait for an active move/combo or hitstun to finish so damage is credited correctly
            if prev_state is not None and not self_ctrl and not in_blockstun and not waking_up:
                busy_since = busy_since if busy_since is not None else now
                if now - busy_since < MAX_BUSY_WAIT_SEC:
                    time.sleep(args.poll_sec)
                    continue

            corner_stuck_steps = update_corner_stuck_count(
                corner_stuck_steps, prev_action, prev_self, self_snap
            )
            corner_stuck = corner_stuck_steps >= 3
            enemy_down = is_enemy_down(enemy_snap)
            stance = skill_stance(self_snap)
            gate_snap = self_snap
            if not spirit_known and spirit_guess.blocked(time.monotonic()):
                gate_snap = dict(self_snap, spirit=0.0)  # guessed empty: hide Spirit moves for a moment
            valid_actions = get_valid_actions(gate_snap, dist_bucket=dist_bucket, enemy_down=enemy_down, dist=dist)
            opp_move_seen = pending_opp_attack or opp_id_now

            # --- Learn from the previous decision ---
            reward_str = "n/a"
            outcome_tag = ""
            if (
                prev_state is not None
                and prev_action is not None
                and prev_self is not None
                and prev_enemy is not None
                and prev_dist_bucket is not None
                and prev_enemy_cat is not None
            ):
                if training:
                    brain.record_enemy_transition(prev_dist_bucket, prev_enemy_cat, enemy_cat)
                if prev_opp_id is not None:
                    book.record_move(opp_name, prev_dist_bucket, prev_opp_id, opp_move_seen)
                round_jumped = (
                    pending_dmg_dealt == 0.0
                    and pending_dmg_taken == 0.0
                    and (
                        self_hp > float(prev_self.get("hp") or 0.0) + 50.0
                        or enemy_hp > float(prev_enemy.get("hp") or 0.0) + 50.0
                    )
                )
                reward = None if round_jumped else compute_reward(
                    prev_self,
                    prev_enemy,
                    self_snap,
                    enemy_snap,
                    prev_dist,
                    dist,
                    action=prev_action,
                    prev_enemy_cat=prev_enemy_cat,
                    corner_stuck=corner_stuck,
                    dmg_dealt_override=pending_dmg_dealt,
                    dmg_taken_override=pending_dmg_taken,
                    enemy_hit=pending_enemy_hit,
                    enemy_blocked=pending_enemy_blocked,
                )
                if reward is not None:
                    book.record_counter(opp_name, prev_dist_bucket, opp_move_seen, prev_action, reward)
                    if training:
                        brain.update_q(prev_state, prev_action, reward, state_key, next_actions=valid_actions)
                        brain.record_action_outcome(prev_state, prev_action, pending_dmg_dealt)
                        if brain.stats["updates"] % 20 == 0:
                            brain.save(args.model)
                    reward_str = f"{reward:+.2f}"
                    if pending_dmg_dealt > 0.0:
                        outcome_tag = f" | HIT(-{pending_dmg_dealt:.0f}hp)"
                    elif prev_action in OFFENSIVE_ACTIONS and pending_interrupted:
                        outcome_tag = f" | INTERRUPTED by {opp_move_seen}"
                    elif prev_action in OFFENSIVE_ACTIONS and not pending_enemy_blocked and not pending_enemy_hit:
                        outcome_tag = " | WHIFF"
                else:
                    corner_stuck_steps = 0
                    corner_stuck = False
                    guard_streak = 0
                    reward_str = "reset"

            # --- Decide: per-opponent Bayes prediction + safe-commit + EU counters ---
            epsilon = (
                args.epsilon
                if args.epsilon is not None
                else (compute_train_epsilon(brain.stats["updates"]) if training else 0.0)
            )
            move_probs, ctx_samples = book.predict_moves(opp_name, dist_bucket, opp_id_now)
            if ctx_samples >= MIN_BOOK_SAMPLES:
                probs = category_probs(move_probs)
            else:
                probs = brain.predict_enemy_next(dist_bucket, enemy_cat)
            candidates = valid_actions
            window = punish_window(enemy_snap) if reflex == "PUNISH" else None
            fast = punish_candidates(candidates, stance, dist, window) if window is not None else []
            if fast:
                # Opponent stuck for `window` frames: only moves that hit before it recovers
                candidates = fast
            elif reflex is not None:
                candidates = [a for a in candidates if a in REFLEX_CANDIDATES[reflex]] or candidates
            candidates = filter_risky_actions(
                candidates, book, opp_name, dist_bucket, enemy_cat, probs["ATTACK"], incoming=incoming
            )
            eu = book.expected_utility(opp_name, dist_bucket, move_probs, candidates)
            action, q_val, b_val, probs, explored = brain.choose_action(
                state_key,
                dist_bucket,
                enemy_cat,
                training=training,
                epsilon=epsilon,
                valid_actions=candidates,
                corner_stuck=corner_stuck,
                guard_streak=guard_streak,
                in_blockstun=in_blockstun,
                waking_up=waking_up,
                self_cat=self_cat,
                enemy_down=enemy_down,
                probs=probs,
                eu=eu,
                stance=stance,
            )
            actuator.apply_action(action, facing, confirm=enemy_got_hit)
            if not spirit_known:
                spirit_guess.on_press(action, time.monotonic(), self_snap)
            if action in OFFENSIVE_ACTIONS:
                finish_commit(
                    commit_tracker.open(action, dist_bucket, opp_name, state_key, time.monotonic(), self_snap)
                )
            if action in ("RETREAT_GUARD", "CROUCH_GUARD"):
                guard_streak += 1
            else:
                guard_streak = 0

            tag = "EXPLORE" if explored else "EXPLOIT"
            extra_tag = f" | REFLEX={reflex}" if reflex else ""
            if window is not None:
                extra_tag += f" (opp stuck {window}f, fast moves {len(fast)})"
            if incoming and reflex != "ANTI_AIR":
                extra_tag += " | INCOMING"
            if gate_snap is not self_snap:
                extra_tag += f" | SPIRIT_GUESS_EMPTY (fails={spirit_guess.fails})"
            if corner_stuck:
                extra_tag += " | CORNER_ESCAPE"
            if enemy_down:
                extra_tag += " | ENEMY_DOWN"
            if in_blockstun and action in BLOCKSTUN_ONLY_ACTIONS:
                extra_tag += " | BLOCK_ESCAPE"
            elif waking_up:
                extra_tag += " | WAKEUP"
            print(
                f"state=({state_key:26s}) | SP={float(self_snap.get('spirit') or 0):4.0f} | "
                f"opp={opp_id_now:8s} P(atk)={probs['ATTACK']:.2f} | "
                f"act={action:16s} (Q={q_val:+.2f}, B={b_val:+.2f}, EU={eu.get(action, 0.0):+.2f}) | "
                f"r={reward_str:>6s} [{tag}]{outcome_tag}{extra_tag}",
                flush=True,
            )

            prev_state = state_key
            prev_action = action
            prev_self = self_snap
            prev_enemy = enemy_snap
            prev_dist_bucket = dist_bucket
            prev_enemy_cat = enemy_cat
            prev_opp_id = opp_id_now
            prev_dist = dist
            busy_since = None
            pending_dmg_dealt = 0.0
            pending_dmg_taken = 0.0
            pending_enemy_hit = False
            pending_enemy_blocked = False
            pending_opp_attack = None
            pending_interrupted = False
            last_decision_time = time.monotonic()
            decisions += 1
            if decisions % 50 == 0:
                book.save(args.book)

            time.sleep(args.poll_sec)
    except KeyboardInterrupt:
        print("\nStopped by user.")
    finally:
        actuator.release_all()
        book.save(args.book)
        print(f"Saved opponent book to {args.book}")
        for opp, prof in book.profiles.items():
            print(f"  vs {opp}: won={prof['rounds']['won']} lost={prof['rounds']['lost']}")
        if training:
            brain.save(args.model)
            print(
                f"Saved model to {args.model} "
                f"(updates={brain.stats['updates']}, transitions={brain.stats['transitions']})"
            )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
