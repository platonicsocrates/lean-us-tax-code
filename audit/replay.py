#!/usr/bin/env python3
"""Second clean-room Lean witness, using a new object directory and false-claim controls."""
import argparse
from concurrent.futures import ThreadPoolExecutor
import hashlib
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import time

ROOT = Path(__file__).resolve().parent.parent


def run_replay(project, lean, jobs):
    lean = shutil.which(lean)
    if not lean:
        raise RuntimeError("Provide the pinned Lean compiler via --lean.")
    ver = subprocess.check_output([lean, "--version"], text=True).strip()
    if "version 4.19.0," not in ver:
        raise ValueError(ver)
    started = time.monotonic()
    with tempfile.TemporaryDirectory(prefix="independent-title26-") as td:
        root = Path(td)
        out = root / "objects"
        out.mkdir()
        shutil.copytree(
            project / "Tax",
            root / "Tax",
            ignore=shutil.ignore_patterns("*.olean", "*.ilean"),
        )
        shutil.copy2(project / "Tax.lean", root / "Tax.lean")
        shutil.copy2(project / "lean-toolchain", root / "lean-toolchain")
        # Derive the dependency graph directly from the Lean source imports.
        files_on_disk = {
            x.relative_to(root) for x in (root / "Tax").rglob("*.lean")
        } | {Path("Tax.lean")}
        graph = {}
        for src in files_on_disk:
            graph[src] = {
                Path(name.replace(".", "/") + ".lean")
                for name in re.findall(
                    r"^import (Tax(?:\.\w+)*)$", (root / src).read_text(), re.M
                )
            }
        reachable = set()

        def trace(src):
            if src in reachable:
                return
            reachable.add(src)
            for dep in graph[src]:
                trace(dep)

        trace(Path("Tax.lean"))
        if reachable != files_on_disk:
            raise ValueError("Unexpected unreferenced source.")
        all_sources = sorted(reachable)
        h = hashlib.sha256()
        for f in [
            Path("lean-toolchain"),
            Path("Tax.lean"),
            *sorted(p for p in files_on_disk if p != Path("Tax.lean")),
        ]:
            h.update(
                f.as_posix().encode()
                + b"\0"
                + hashlib.sha256((root / f).read_bytes()).digest()
            )
        env = dict(os.environ, LEAN_PATH=str(out))

        def compile_file(src, check_expectation=True):
            dest = out / src.with_suffix(".olean")
            dest.parent.mkdir(parents=True, exist_ok=True)
            cmd = [
                lean,
                "--trust=0",
                "-DwarningAsError=true",
                "-j1",
                "-o",
                str(dest),
                str(src),
            ]
            proc = subprocess.run(
                cmd, cwd=root, env=env, capture_output=True, text=True, timeout=600
            )
            output = proc.stdout + proc.stderr
            if check_expectation:
                if proc.returncode or not dest.is_file():
                    raise RuntimeError(str(src) + "\n" + output[:1600])
            else:
                if (
                    not proc.returncode
                    or dest.exists()
                    or "decide" not in output
                    or "false" not in output.lower()
                ):
                    raise RuntimeError(
                        "False test was not rejected as a false proposition\n"
                        + output[:2000]
                    )
            return output

        done = set()
        waiting = set(all_sources) - {Path("Tax.lean")}
        with ThreadPoolExecutor(max_workers=jobs) as pool:
            while waiting:
                ready = sorted(f for f in waiting if graph[f] <= done)
                if not ready:
                    raise ValueError("Unexpected dependency cycle.")
                list(pool.map(compile_file, ready))
                done.update(ready)
                waiting.difference_update(ready)
        dependencies = compile_file(Path("Tax.lean")).strip().splitlines()
        if not dependencies or any("axioms" not in s for s in dependencies):
            raise RuntimeError("Unexpected dependency output.")
        permitted = {"propext", "Quot.sound", "Classical.choice"}
        for line in dependencies:
            if line.endswith("does not depend on any axioms"):
                continue
            mm = re.search(r"depends on axioms: \[(.*?)\]$", line)
            if mm is None or not set(mm[1].split(", ")) <= permitted:
                raise ValueError("Unexpected axiom in second run: " + line)
        negative = {
            "WrongDuplicate.lean": (
                "import Tax\nopen Tax Tax.Snapshot\n"
                'example : classify (citations.find (encodeKey "/us/usc/t26/s45X/d/4")) = .present := by decide\n'
            ),
            "WrongTaxRate.lean": (
                "import Tax.Section11\n"
                "example : Tax.Section11.exactTax 100 = 2200 := by decide\n"
            ),
            "SelfParent.lean": (
                "import Tax.Kernel\nopen Tax\n"
                "example : shapeOK false [⟨0,0,0⟩, ⟨2,1,0⟩] 1 = true := by decide\n"
            ),
        }
        controls = {}
        for name, body in negative.items():
            (root / name).write_text(body)
            error = compile_file(Path(name), False)
            controls[name] = " ".join(error.splitlines()[0].split(": ")[1:])[:200]
        return {
            "toolchain": ver,
            "trust": 0,
            "fresh_object_directory": True,
            "passed_modules": len(all_sources),
            "rejected_controls": controls,
            "source_fingerprint_sha256": h.hexdigest(),
            "axiom_reports": dependencies,
            "elapsed_seconds": round(time.monotonic() - started, 1),
        }


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--project", type=Path, default=ROOT)
    p.add_argument("--jobs", type=int, default=5)
    p.add_argument("--lean", default="lean")
    p.add_argument("--record", type=Path)
    args = p.parse_args()
    result = run_replay(args.project, args.lean, args.jobs)
    output = json.dumps(result, indent=2, sort_keys=True) + "\n"
    if args.record:
        args.record.write_text(output)
    print(output, end="")
