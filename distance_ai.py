"""Distance keeping AI for Ikemen GO. P2 is Human; J/L mapped to left/right."""
import argparse
import time
from pathlib import Path
from pynput.keyboard import Controller

NEAR, FAR = 130.0, 170.0
POLL_SEC = 0.05

class KeyboardActuator:
    def __init__(self, left, right):
        self.keyboard = Controller()
        self.left, self.right = left, right
        self.held = None

    def set_key(self, key):
        if key == self.held:
            return
        if self.held is not None:
            self.keyboard.release(self.held)
            self.held = None
        if key is not None:
            self.keyboard.press(key)
            self.held = key

    def stop(self):
        self.set_key(None)


def read_state(path):
    try:
        stat = path.stat()
        parts = path.read_text(encoding='utf-8').strip().split('\t')
        if len(parts) != 7:
            return None, stat.st_mtime, 'invalid record'
        tick, x1, x2, facing, state, hp1, hp2 = parts
        return (int(tick), float(x1), float(x2), int(facing), int(state),
                float(hp1), float(hp2)), stat.st_mtime, None
    except (OSError, ValueError) as exc:
        return None, None, str(exc)


def decide(x1, x2, left, right):
    dx = x1 - x2
    distance = abs(dx)
    if distance < NEAR:
        action = 'RETREAT'
    elif distance > FAR:
        action = 'APPROACH'
    else:
        action = 'IDLE'
    if action == 'IDLE' or distance < 1e-5:
        return action, None, distance
    toward = right if dx > 0 else left
    away = left if dx > 0 else right
    return action, toward if action == 'APPROACH' else away, distance


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--state-file', required=True)
    parser.add_argument('--left', default='j')
    parser.add_argument('--right', default='l')
    parser.add_argument('--stale-sec', type=float, default=2.0)
    args = parser.parse_args()
    path = Path(args.state_file)
    actuator = KeyboardActuator(args.left, args.right)
    last_message = None
    print(f'Watching {path}; switch focus to Ikemen GO. Ctrl+C to stop.')
    try:
        while True:
            obs, mtime, error = read_state(path)
            if obs is None:
                actuator.stop()
                message = f'WAITING: {error}'
            elif time.time() - mtime > args.stale_sec:
                actuator.stop()
                message = f'WAITING: telemetry stale ({time.time() - mtime:.1f}s); game paused, unfocused, or Lua not writing'
            else:
                tick, x1, x2, facing, state, hp1, hp2 = obs
                if hp1 <= 0 or hp2 <= 0:
                    actuator.stop()
                    message = 'IDLE: KO'
                else:
                    # State 100 (running) is not blocked. During attack/hitstun,
                    # held directions are harmless until character accepts them.
                    action, key, distance = decide(x1, x2, args.left, args.right)
                    actuator.set_key(key)
                    message = (f'tick={tick} x1={x1:7.1f} x2={x2:7.1f} '
                               f'd={distance:6.1f} state={state:3d} face={facing:+d} '
                               f'-> {action:8s} key={key}')
            if message != last_message:
                print(message, flush=True)
                last_message = message
            time.sleep(POLL_SEC)
    except KeyboardInterrupt:
        print('\nStopped.')
    finally:
        actuator.stop()

if __name__ == '__main__':
    main()
