"""Plays Snake on the software model, to test the game without the board."""
import sys
from collections import deque
from pathlib import Path

import asm
import model
from screen import Screen

FILE = Path(__file__).parent.parent / "programs/11_snake.s"
MOVES = {"d": 1, "a": -1, "s": 40, "w": -40}


def choose(head, food, body):
    """The first key of the shortest safe way to the food, or any safe key."""
    def free(p):
        return 0 < p % 40 < 39 and 0 < p // 40 < 27 and p not in body
    queue, seen = deque([(head, None)]), {head}
    while queue:
        place, first = queue.popleft()
        if place == food:
            return first
        for key, step in MOVES.items():
            if free(place + step) and place + step not in seen:
                seen.add(place + step)
                queue.append((place + step, first or key))
    return next((k for k, step in MOVES.items() if free(head + step)), "d")


class Player(list):
    """Acts as the list of keys, and reads what the game sends to decide them."""
    def __init__(self, crash_at):
        super().__init__(b" ")
        self.trail, self.scores, self.crash_at, self.steps = deque(), [], crash_at, 0

    def line(self, text):
        head, food, score = (int(part, 16) for part in text.split())
        self.trail.append(head)
        while len(self.trail) > 5 + 3 * score:
            self.trail.popleft()
        assert 0 < head % 40 < 39 and 0 < head // 40 < 27, "the snake is inside a wall"
        assert len(set(self.trail)) == len(self.trail), "the snake is on top of itself"
        assert food not in self.trail, "the food is inside the snake"
        if self.scores and score < self.scores[-1]:
            raise AssertionError("the score went down")
        self.scores.append(score)
        self.steps += 1
        if score < self.crash_at:
            self.append(ord(choose(head, food, set(self.trail))))


class Output(bytearray):
    def __init__(self, player):
        super().__init__()
        self.player = player

    def append(self, byte):
        super().append(byte)
        if byte == 10:
            self.player.line(self.decode())
            self.clear()


if __name__ == "__main__":
    player, screen = Player(crash_at=12), Screen()
    model.bytearray = lambda *a: bytearray(*a) if a else Output(player)
    model.run(asm.assemble(FILE.read_text(), FILE.parent), stop=None, limit=int(sys.argv[2]) if len(sys.argv) > 2 else 22_000_000,
              screen=screen, real_time=300, keys=player)
    screen.save(sys.argv[1])
    print(f"{player.steps} steps, score {player.scores[-1]}, no rule broken")
