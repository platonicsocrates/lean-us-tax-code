#!/usr/bin/env python3
"""Mutate the shipped proof inputs in an isolated directory and require the real corresponding certificate to fail."""
import argparse
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parent.parent


def verify(lean, source):
    exe = shutil.which(lean)
    if not exe:
        raise RuntimeError("Point --lean to the pinned Lean binary.")
    version = subprocess.check_output([exe, "--version"], text=True).strip()
    if "version 4.19.0," not in version:
        raise RuntimeError(version)
    changes = {}
    with tempfile.TemporaryDirectory(prefix="tax-source-mutations-") as t:
        root = Path(t)
        out = root / "objects"

        def compile_at(path, expected):
            target = out / path.with_suffix(".olean")
            target.parent.mkdir(parents=True, exist_ok=True)
            proc = subprocess.run(
                [
                    exe,
                    "--trust=0",
                    "-j1",
                    "-DwarningAsError=true",
                    "-o",
                    str(target),
                    str(path),
                ],
                cwd=root,
                env={**os.environ, "LEAN_PATH": str(out)},
                text=True,
                capture_output=True,
                timeout=180,
            )
            message = proc.stdout + proc.stderr
            if (proc.returncode == 0) != expected or (target.exists() != expected):
                raise RuntimeError(
                    f"Unexpected acceptance result for {path}\n{message[:500]}"
                )
            return message

        def stage(path):
            copied = root / path
            copied.parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(source / path, copied)
            return copied

        for name in (
            "Tax/Kernel.lean",
            "Tax/Generated/Bounds.lean",
            "Tax/PublishedRate.lean",
        ):
            p = Path(name)
            stage(p)
            compile_at(p, True)
        cases = [
            (
                "Tax/Generated/CFR000.lean",
                r"⟨0,6,0⟩",
                "⟨1,6,0⟩",
                "cfr_root_with_self_parent",
            ),
            (
                "Tax/Generated/Lookup000.lean",
                r",\.present⟩",
                ",.absent⟩",
                "present_query_changed_to_absent",
            ),
            (
                "Tax/Section11.lean",
                r"Nat\.mul_add 21 a b",
                "Nat.mul_add 22 a b",
                "false_multiplier_in_actual_rate_proof",
            ),
        ]
        for filename, pattern, replacement, label in cases:
            path = Path(filename)
            saved = stage(path)
            original = saved.read_text()
            compile_at(path, True)
            altered, count = re.subn(pattern, replacement, original, count=1)
            if count != 1:
                raise RuntimeError(f"Mutation did not apply to {filename}")
            # A stale object would conceal whether this particular compilation emitted one.
            (out / path.with_suffix(".olean")).unlink()
            saved.write_text(altered)
            error = compile_at(path, False)
            if not (
                "error:" in error and ("false" in error or "type mismatch" in error)
            ):
                raise RuntimeError("Unexpected Lean failure: " + error[:400])
            # Preserve the initial diagnostic, including the actual proposition when brief.
            changes[label] = {
                "file": filename,
                "compiler_exit": "rejected",
                "diagnostic": "\n".join(error.splitlines()[:9])[:900],
            }
    return {
        "lean": version,
        "fresh_original_controls": len(cases),
        "mutations": changes,
    }


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--lean", default="lean")
    p.add_argument("--project", type=Path, default=ROOT)
    p.add_argument("--record", type=Path)
    a = p.parse_args()
    result = json.dumps(verify(a.lean, a.project), indent=2, sort_keys=True) + "\n"
    if a.record:
        a.record.write_text(result)
    print(result, end="")
