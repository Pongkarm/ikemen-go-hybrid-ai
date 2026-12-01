"""Build meirin_frame_data.json: startup / length / reach for every attack action of th123_Meirin.

Sources, in this order of trust:
  1. startup = first frame with a hit box (Clsn1) in Meirin's own animation (th123_Meirin.air),
     or the frame a Helper/Projectile is spawned in the state file (*.st), whichever comes first.
  2. reach  = for melee/rush moves, the distance (centre to centre, as hybrid_ai.py measures it) at
     which the move started and then hit cleanly, 90th percentile from ai_state_reader.log
     (needs >= MIN_LOG_HITS samples); otherwise hit box reach + PosAdd travel + ENEMY_HALF_WIDTH.
     Projectile, spell and buff moves get FULL_SCREEN: they are never filtered by range.
Run: python3 build_frame_data.py   (rerun after more matches to refresh the measured reach)
"""

from __future__ import annotations

import json
import re
from collections import defaultdict
from pathlib import Path

BASE = Path(__file__).resolve().parent
CHAR = BASE / "chars" / "th123_Meirin"
OUT = BASE / "meirin_frame_data.json"
LOG = BASE / "ai_state_reader.log"

ENEMY_HALF_WIDTH = 15  # log "Dist" (body to body) is ~30 px less than centre distance at round start
MIN_LOG_HITS = 20
FULL_SCREEN = 999

# action -> state in stance A, stance B (None = not available in that stance). Combos start with 5A.
ACTION_STATES: dict[str, tuple[int | None, int | None]] = {
    "ATK_A": (200, 200), "COMBO_AAA": (200, 200), "COMBO_KOUHOU": (200, 200), "COMBO_SUPER": (200, 200),
    "ATK_B": (300, 300), "ATK_C": (350, 350), "ATK_6C": (360, 360),
    "AIR_SHOOT_B": (730, 730), "AIR_SHOOT_C": (750, 750),
    "SPECIAL_HOUHA": (1000, 1040), "SKILL_236C": (1010, 1050),
    "SPECIAL_KOUHOU": (1100, 1140), "SKILL_623C": (1110, None),
    "SPECIAL_REKKOKEN": (1200, 1240), "SKILL_214C": (1210, 1250),
    "SKILL_22B": (1300, 1340), "SKILL_22C": (1310, 1350),
    "AIR_DIVE_KICK": (None, 1245), "AIR_RAIN": (None, 1045),
    "SPELL_LV1": (2000, 2000), "SPELL_MAX": (2500, 2500), "SPELL_4Y": (2200, 2200), "SPELL_6Y": (2300, 2300),
    "SPELL_2Y": (2400, 2400), "SPELL_4Z": (2800, 2800), "SPELL_6Z": (2900, 2900),
}
# Moves whose damage travels across the screen (shots, rain, spells) or that do not attack (1140 buff)
FULL_SCREEN_STATES = {300, 350, 360, 730, 750, 1000, 1010, 1040, 1050, 1045, 1140,
                      2000, 2500, 2200, 2300, 2400, 2800, 2900}


def parse_air() -> dict[int, list[tuple[int, list[list[int]]]]]:
    """anim number -> [(frame duration, Clsn1 boxes active on that frame)]"""
    anims: dict[int, list[tuple[int, list[list[int]]]]] = {}
    cur = None
    pend: list[list[int]] = []
    default: list[list[int]] = []
    mode = None
    for raw in (CHAR / "th123_Meirin.air").open(encoding="utf-8", errors="replace"):
        s = raw.split(";")[0].strip()
        m = re.match(r"\[begin action\s+(-?\d+)\]", s, re.I)
        if m:
            cur = anims.setdefault(int(m.group(1)), [])
            pend, default, mode = [], [], None
            continue
        if cur is None or not s:
            continue
        lo = s.lower()
        if lo.startswith("clsn1default"):
            mode, default = "default", []
        elif lo.startswith("clsn1["):
            box = [int(v) for v in re.findall(r"-?\d+", s.split("=", 1)[1])]
            (default if mode == "default" else pend).append(box)
        elif lo.startswith("clsn1"):
            mode, pend = "frame", []
        elif lo.startswith("clsn2"):
            mode = None
        else:
            f = re.match(r"^(-?\d+)\s*,\s*(-?\d+)\s*,\s*(-?\d+)\s*,\s*(-?\d+)\s*,\s*(-?\d+)", s)
            if f:
                cur.append((int(f.group(5)), pend or default))
                pend = []
    return anims


def elem_start(anim: list[tuple[int, list[list[int]]]], elem: int) -> int | None:
    t = 0
    for i, (dur, _) in enumerate(anim, 1):
        if i == elem:
            return t
        t += max(dur, 1)
    return None


def state_blocks() -> dict[int, tuple[str, int, list[str]]]:
    """state number -> (file name, line of [Statedef], lines of the block)"""
    blocks: dict[int, tuple[str, int, list[str]]] = {}
    for path in sorted(CHAR.glob("*.st")) + [CHAR / "Meirin.cns"]:
        lines = path.read_text(encoding="utf-8", errors="replace").split("\n")
        cur = None
        for i, line in enumerate(lines, 1):
            m = re.match(r"\s*\[statedef\s+(-?\d+)", line, re.I)
            if m:
                cur = int(m.group(1))
                if cur not in blocks:
                    blocks[cur] = (path.name, i, [])
                else:
                    cur = None
            elif cur is not None:
                blocks[cur][2].append(line.split(";")[0])
    return blocks


def spawn_frame(block: list[str], anim) -> int | None:
    """Earliest frame a Helper or Projectile controller fires in this state."""
    best = None
    ctrl_type = None
    for line in block:
        s = line.strip().lower().replace(" ", "")
        if s.startswith("["):
            ctrl_type = None
        elif s.startswith("type="):
            ctrl_type = s[5:]
        elif ctrl_type in ("helper", "projectile") and s.startswith("trigger1="):
            t = None
            if m := re.search(r"(?<![a-z])time=(\d+)", s):
                t = int(m.group(1))
            elif m := re.search(r"animelemtime\((\d+)\)=(\d+)", s):
                start = elem_start(anim, int(m.group(1))) if anim else None
                t = None if start is None else start + int(m.group(2))
            elif m := re.search(r"animelem=(\d+)", s):
                t = elem_start(anim, int(m.group(1))) if anim else None
            if t is not None:
                best = t if best is None else min(best, t)
    return best


def posadd_travel(block: list[str]) -> int:
    total, ctrl_type = 0, None
    for line in block:
        s = line.strip().lower().replace(" ", "")
        if s.startswith("type="):
            ctrl_type = s[5:]
        elif ctrl_type == "posadd" and re.match(r"x=-?\d+$", s):
            total += max(0, int(s[2:]))
    return total


def measured_reach(states: set[int]) -> dict[int, list[float]]:
    """Centre distance at the start of each Meirin state that then hit cleanly (opponent not already hurt)."""
    pat = re.compile(r"^\S+ \S+ (?:CHANGE|SAMPLE) tick=(\d+) (P[12]) name=.*? X=(-?[\d.]+) State=(-?\d+) Move=(\w)")
    out: dict[int, list[float]] = defaultdict(list)
    if not LOG.exists():
        return out
    xs: dict[str, float] = {}
    cur = None  # [state, start tick, centre dist, opponent hurt at start, already counted]
    p2_move = "I"
    for line in LOG.open(encoding="utf-8", errors="replace"):
        if "Module loaded" in line:
            cur = None
            continue
        m = pat.match(line)
        if not m:
            continue
        tick, who, x, st, mv = int(m.group(1)), m.group(2), float(m.group(3)), int(m.group(4)), m.group(5)
        xs[who] = x
        if who == "P1":
            if cur is None or st != cur[0]:
                cur = [st, tick, abs(xs.get("P1", 0.0) - xs.get("P2", 0.0)), p2_move == "H", False]
        else:
            if cur and cur[0] in states and mv == "H" and p2_move != "H" and not cur[3] and not cur[4]:
                if tick - cur[1] <= 70:
                    out[cur[0]].append(cur[2])
                    cur[4] = True
            p2_move = mv
    return out


def main() -> None:
    anims = parse_air()
    blocks = state_blocks()
    all_states = {s for pair in ACTION_STATES.values() for s in pair if s is not None}
    hits = measured_reach(all_states - FULL_SCREEN_STATES)
    states: dict[str, dict] = {}
    for st in sorted(all_states):
        anim = anims.get(st)
        own_first, total, box_reach, t = None, 0, 0, 0
        for dur, boxes in anim or []:
            if boxes and own_first is None:
                own_first = t
            for b in boxes:
                box_reach = max(box_reach, b[0], b[2])
            t += max(dur, 1)
        total = t
        fname, line, block = blocks.get(st, ("?", 0, []))
        spawn = spawn_frame(block, anim)
        cands = [v for v in (own_first, spawn) if v is not None]
        startup = min(cands) if cands else None
        if st in FULL_SCREEN_STATES:
            reach, reach_src = FULL_SCREEN, "projectile/spell/buff: not range-limited"
        else:
            fallback = box_reach + posadd_travel(block) + ENEMY_HALF_WIDTH
            v = sorted(hits.get(st, []))
            if len(v) >= MIN_LOG_HITS:
                p90 = round(v[int(len(v) * 0.9)])
                reach, reach_src = max(p90, fallback), f"log p90 of {len(v)} clean hits = {p90}px; box+travel = {fallback}px"
            elif spawn is not None or box_reach == 0:
                # the hit comes from a helper we do not parse: unknown reach, so never filter it
                reach, reach_src = FULL_SCREEN, f"helper-based, only {len(v)} log hits: not range-limited"
            else:
                reach, reach_src = fallback, f"box {box_reach} + PosAdd {posadd_travel(block)} + {ENEMY_HALF_WIDTH} (log hits {len(v)})"
        states[str(st)] = {
            # hitbox_startup is exact (Meirin's own hit box); startup may come from a helper that is only an effect
            "startup": startup, "hitbox_startup": own_first, "total": total or None, "reach": reach,
            "startup_src": f"own hitbox {own_first}, helper/projectile spawn {spawn}",
            "reach_src": reach_src, "source": f"chars/th123_Meirin/{fname}:{line}",
        }
    table = {
        "note": "Generated by build_frame_data.py. reach = centre-to-centre px; startup/total = frames.",
        "states": states,
        "actions": {
            stance: {a: (pair[i] if pair[i] is not None else None) for a, pair in ACTION_STATES.items()}
            for i, stance in enumerate(("A", "B"))
        },
    }
    OUT.write_text(json.dumps(table, indent=1, ensure_ascii=False) + "\n", encoding="utf-8")
    print(f"wrote {OUT.name}")
    print(f"{'state':>5} {'startup':>7} {'hitbox':>6} {'total':>5} {'reach':>5}  source / reach basis")
    for st, d in states.items():
        print(f"{st:>5} {str(d['startup']):>7} {str(d['hitbox_startup']):>6} {str(d['total']):>5} {d['reach']:>5}  {d['source']} | {d['reach_src']}")


if __name__ == "__main__":
    main()
