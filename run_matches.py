"""Auto match runner for the Hybrid AI: plays N matches back to back with no menus.

Each match starts Ikemen GO straight into a fight using its command-line Quick VS
flags (-p1 / -p2 / -p2.ai / -rounds). The game quits by itself when the match ends
(see external/script/main.lua, main.f_commandLine), and the runner starts the next
one. hybrid_ai.py runs the whole time, so the Opponent Book keeps learning.

Run from macOS Terminal.app (it needs Accessibility, like hybrid_ai.py):
    python3 run_matches.py --matches 10
Stop early with Ctrl+C; the bot still saves opponent_profiles.json.

Check the game side without the bot (both players CPU, no key presses):
    python3 run_matches.py --cpu-test --matches 1 --rounds 1
"""

from __future__ import annotations

import argparse
import json
import signal
import subprocess
import sys
import time
from pathlib import Path

from hybrid_ai import DEFAULT_BOOK_PATH, has_input_permission, is_game_focused

BASE_DIR = Path(__file__).resolve().parent
GAME_BIN = BASE_DIR / "I.K.E.M.E.N-Go.app" / "Contents" / "MacOS" / "Ikemen_GO_MacOSARM"
BOT_SCRIPT = BASE_DIR / "hybrid_ai.py"


def read_rounds(book_path: Path) -> dict[str, tuple[int, int]]:
    """Return {opponent: (rounds won, rounds lost)} from opponent_profiles.json."""
    try:
        profiles = json.loads(book_path.read_text(encoding="utf-8")).get("profiles", {})
    except (OSError, json.JSONDecodeError):
        return {}
    return {opp: (int(p["rounds"]["won"]), int(p["rounds"]["lost"])) for opp, p in profiles.items()}


FOCUS_WAIT_SEC = 30.0  # -loadmotif loads every char/stage first, so the window can take a while


def bring_game_to_front(pid: int) -> str:
    """Ask macOS to make the game frontmost. Returns an error message, or '' on success."""
    script = f'tell application "System Events" to set frontmost of (first process whose unix id is {pid}) to true'
    try:
        result = subprocess.run(["osascript", "-e", script], capture_output=True, text=True, timeout=5, check=False)
    except subprocess.TimeoutExpired:
        return "osascript timed out"
    return result.stderr.strip() if result.returncode != 0 else ""


def wait_for_focus(game: subprocess.Popen[bytes]) -> None:
    """Keep pulling the new game window to the front until it is focused once."""
    deadline = time.monotonic() + FOCUS_WAIT_SEC
    last_error = ""
    while time.monotonic() < deadline and game.poll() is None:
        if is_game_focused():
            return
        last_error = bring_game_to_front(game.pid) or last_error
        time.sleep(1.0)
    if game.poll() is None:
        print(
            "WARNING: could not bring the game window to the front; click it so the bot can play.\n"
            "If macOS asks to let Terminal control System Events, allow it "
            f"(System Settings > Privacy & Security > Automation).{' Error: ' + last_error if last_error else ''}",
            flush=True,
        )


STANCE_COLORS = {"A": 1, "B": 7}  # Meirin_profile.txt: colour 6-12 starts in skill stance B


def match_color(color_arg: str, match_no: int) -> int:
    """Colour for this match: 'alt' alternates stance A (odd matches) and B (even)."""
    if color_arg == "alt":
        return STANCE_COLORS["A"] if match_no % 2 == 1 else STANCE_COLORS["B"]
    if color_arg in STANCE_COLORS:
        return STANCE_COLORS[color_arg]
    return int(color_arg)


def play_match(args: argparse.Namespace, color: int) -> int:
    """Launch one Quick VS match and wait until the game quits. Returns the exit code."""
    cmd = [
        str(GAME_BIN),
        # -loadmotif makes main.lua load external/mods (our telemetry Lua) BEFORE the
        # quick match starts; without it the match runs and exits before mods load,
        # so shared_telemetry.json never updates and the bot just waits.
        "-loadmotif",
        "-p1", args.p1,
        "-p1.color", str(color),
        "-p2", args.p2,
        "-p2.ai", str(args.ai_level),
        "-rounds", str(args.rounds),
    ]
    if args.cpu_test:
        cmd += ["-p1.ai", str(args.ai_level)]
    if args.stage:
        cmd += ["-s", args.stage]
    cmd += ["-AppleMagnifiedMode", "YES"]  # same as bundle_run.sh

    game = subprocess.Popen(cmd, cwd=BASE_DIR, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    if not args.cpu_test:  # the bot pauses unless the game window is frontmost
        wait_for_focus(game)
    try:
        return game.wait(timeout=args.match_timeout)
    except subprocess.TimeoutExpired:
        print(f"Match took longer than {args.match_timeout}s; closing the game.", flush=True)
        game.terminate()
        game.wait(timeout=10)
        return -1


def main() -> int:
    parser = argparse.ArgumentParser(description="Play N Ikemen GO matches in a row with the Hybrid AI")
    parser.add_argument("--matches", type=int, default=10, help="Number of matches to play (default: 10)")
    parser.add_argument("--rounds", type=int, default=2, help="Rounds needed to win a match (default: 2)")
    parser.add_argument("--p1", default="th123_Meirin", help="P1 character folder (the bot)")
    parser.add_argument("--p2", default="kfm", help="P2 character folder (CPU opponent, default: kfm)")
    parser.add_argument("--ai-level", type=int, default=5, help="CPU AI level 1-8 (default: 5 = config.ini Difficulty)")
    parser.add_argument("--stage", default=None, help="Stage file (default: Debug.StartStage in config.ini)")
    parser.add_argument(
        "--p1-color",
        default="alt",
        help="P1 colour: 'alt' (default) alternates stance A (colour 1) / stance B (colour 7); or A, B, or a number",
    )
    parser.add_argument("--mode", choices=["play", "train"], default="play", help="Bot mode (default: play)")
    parser.add_argument("--epsilon", type=float, default=None, help="Exploration rate passed to the bot (train mode)")
    parser.add_argument("--match-timeout", type=float, default=900.0, help="Close a match after this many seconds")
    parser.add_argument("--cpu-test", action="store_true", help="Both sides CPU, no bot: checks the game side only")
    args = parser.parse_args()

    if not GAME_BIN.exists():
        print(f"ERROR: game binary not found: {GAME_BIN}", file=sys.stderr)
        return 1
    if not args.cpu_test and not has_input_permission():
        print(
            "ERROR: macOS is blocking key presses from this terminal. Run this from Terminal.app\n"
            "with Accessibility turned ON for Terminal (System Settings > Privacy & Security).",
            file=sys.stderr,
        )
        return 2

    before = read_rounds(DEFAULT_BOOK_PATH)
    bot: subprocess.Popen[bytes] | None = None
    if not args.cpu_test:
        bot_cmd = [sys.executable, str(BOT_SCRIPT), "--player", "1", "--mode", args.mode]
        if args.epsilon is not None:
            bot_cmd += ["--epsilon", str(args.epsilon)]
        bot = subprocess.Popen(bot_cmd)
        time.sleep(1.0)
        if bot.poll() is not None:
            print("ERROR: hybrid_ai.py exited before the first match.", file=sys.stderr)
            return bot.returncode or 1

    interrupted = False
    played = 0
    try:
        for match_no in range(1, args.matches + 1):
            color = match_color(args.p1_color, match_no)
            stance = "B" if 6 <= color <= 12 else "A"
            print(
                f"\n=== Match {match_no}/{args.matches}: {args.p1} (colour {color}, stance {stance}) vs {args.p2} "
                f"(AI level {args.ai_level}, first to {args.rounds}) ===",
                flush=True,
            )
            code = play_match(args, color)
            played += 1
            print(f"=== Match {match_no} finished (game exit code {code}) ===", flush=True)
            if bot is not None and bot.poll() is not None:
                print("hybrid_ai.py stopped; ending the run.", flush=True)
                break
            time.sleep(1.0)
    except KeyboardInterrupt:
        interrupted = True
        print("\nStopping...", flush=True)
    finally:
        if bot is not None:
            # Ctrl+C in Terminal already sent SIGINT to the bot; a second one could cut its save short.
            if not interrupted and bot.poll() is None:
                bot.send_signal(signal.SIGINT)
            try:
                bot.wait(timeout=15)
            except subprocess.TimeoutExpired:
                bot.kill()

    after = read_rounds(DEFAULT_BOOK_PATH)
    print(f"\n=== Run summary: {played} match(es) played ===")
    for opp, (won, lost) in after.items():
        won0, lost0 = before.get(opp, (0, 0))
        print(f"  vs {opp}: this run won={won - won0} lost={lost - lost0} | all-time won={won} lost={lost}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
