"""Runs the gallery's double pendulum in Typst and checks what it conserves."""

import json
import subprocess
from pathlib import Path

LIBRARY = Path(__file__).parents[1]
PROBE = """
#import "/double-pendulum.typ": energy, swing
#let total = energy()
#let states = swing(2.1, 2.1, 20)
#let start = total(states.first())
#metadata(calc.max(..states.map(state => calc.abs(total(state) - start)))) <drift>
"""


def test_a_swing_keeps_its_energy(tmp_path: Path):
    probe = tmp_path / "probe.typ"
    probe.write_text(PROBE, encoding="utf-8")
    for source in LIBRARY.glob("*.typ"):
        (tmp_path / source.name).write_text(source.read_text(encoding="utf-8"), encoding="utf-8")
    result = subprocess.run(
        ["typst", "eval", "--root", ".", "--in", "probe.typ", "query(<drift>).first().value"],
        cwd=tmp_path,
        capture_output=True,
        check=True,
    )
    assert json.loads(result.stdout) < 1e-5
