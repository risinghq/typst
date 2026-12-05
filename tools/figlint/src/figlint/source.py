"""Judge Typst source for defects that the rendered page cannot name."""

import re
from collections.abc import Iterator
from dataclasses import dataclass

GREEK = frozenset(
    {
        *("alpha", "beta", "gamma", "delta", "epsilon", "zeta", "eta", "theta"),
        *("iota", "kappa", "lambda", "mu", "nu", "xi", "omicron", "pi", "rho"),
        *("sigma", "tau", "upsilon", "phi", "chi", "psi", "omega", "ell"),
        *("Gamma", "Delta", "Theta", "Lambda", "Xi", "Pi", "Sigma", "Phi", "Psi", "Omega"),
    }
)

TOKEN = re.compile(
    r"""(?P<string>"(?:\\.|[^"\\\n])*")
    |(?P<comment>//[^\n]*|/\*.*?\*/)
    |(?P<escape>\\.)
    |(?P<math>\$(?:\\.|"(?:\\.|[^"\\])*"|[^$"\\])*\$)""",
    re.VERBOSE | re.DOTALL,
)

BINDINGS = (
    re.compile(r"\blet\s+([A-Za-z][\w-]*)"),
    re.compile(r"\blet\s+\(([^()]*)\)\s*="),
    re.compile(r"\blet\s+[\w-]+\(([^()]*)\)\s*="),
    re.compile(r"\(([^()]*)\)\s*=>"),
    re.compile(r"\bfor\s+\(?([^()\n]*?)\)?\s+in\b"),
    re.compile(r"\b([A-Za-z]+)\s*=>"),
)


@dataclass(frozen=True)
class SourceFinding:
    rule: str
    line: int
    text: str


def check_source(text: str) -> list[SourceFinding]:
    """Report a Greek letter in math that a binding in the same file replaces."""
    code, math = _split(text)
    bound = _bound_names(code) & GREEK
    return [
        SourceFinding("shadowed-symbol", text.count("\n", 0, start) + 1, name)
        for start, segment in math
        for name in sorted(bound)
        if re.search(rf"(?<![A-Za-z.#]){name}(?![A-Za-z])", _without_strings(segment))
    ]


def _split(text: str) -> tuple[str, list[tuple[int, str]]]:
    math = [(m.start(), m.group()) for m in TOKEN.finditer(text) if m.lastgroup == "math"]
    code = TOKEN.sub(" ", text)
    return code, math


def _bound_names(code: str) -> set[str]:
    return {name for pattern in BINDINGS for name in _names(pattern, code)}


def _names(pattern: re.Pattern[str], code: str) -> Iterator[str]:
    for match in pattern.finditer(code):
        for part in match.group(1).split(","):
            yield part.split(":")[0].strip().lstrip(".")


def _without_strings(math: str) -> str:
    return re.sub(r'"(?:\\.|[^"\\])*"', " ", math)
