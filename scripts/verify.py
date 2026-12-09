#!/usr/bin/env python3
"""Regenerate from the pinned snapshots, build from an empty Lean path, and record the run."""
import argparse
import concurrent.futures
import hashlib
import json
import os
import re
import shutil
import subprocess
import tempfile
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
REPORT = ROOT / "reports"


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def source_fingerprint():
    h = hashlib.sha256()
    inputs = [ROOT / "lean-toolchain", ROOT / "Tax.lean", *sorted((ROOT / "Tax").rglob("*.lean"))]
    for f in inputs:
        h.update(f.relative_to(ROOT).as_posix().encode() + b"\0" + bytes.fromhex(sha(f)))
    return h.hexdigest()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--lean", default="lean", help="Lean 4.19.0 binary")
    parser.add_argument("--jobs", type=int, default=min(6, os.cpu_count() or 1))
    parser.add_argument(
        "--proof-only",
        action="store_true",
        help="Use checked-in proof inputs without regenerating the CSVs and Lean from XML",
    )
    parser.add_argument("--record", type=Path, default=REPORT / "kernel-run.json")
    opts = parser.parse_args()
    if opts.jobs < 1:
        parser.error("--jobs must be positive")
    exe = shutil.which(opts.lean)
    if not exe:
        raise SystemExit("Lean 4.19.0 is required. See README.md.")
    version = subprocess.check_output([exe, "--version"], text=True).strip()
    if "version 4.19.0," not in version:
        raise SystemExit("Unexpected Lean version: " + version)
    if not opts.proof_only:
        from generate import make

        modules = make()
    else:
        modules = json.loads((ROOT / "Tax/Generated/modules.json").read_text())
    lean_files = [ROOT / "Tax.lean", *sorted((ROOT / "Tax").rglob("*.lean"))]
    expected = {
        ROOT / "Tax.lean",
        ROOT / "Tax/Section11.lean",
        ROOT / "Tax/PublishedRate.lean",
        ROOT / "Tax/Kernel.lean",
        ROOT / "Tax/Generated/Bounds.lean",
        *(ROOT / f"Tax/Generated/{m}.lean" for m in modules),
    }
    if set(lean_files) != expected or len(modules) != len(set(modules)):
        raise RuntimeError("Proof module manifest differs from project sources")
    # A successful exit alone does not reject a placeholder proof in Lean.
    forbidden = re.compile(
        r"\b(sorry|admit|axiom|native_decide|ofReduceBool|run_tac|unsafe|implemented_by|extern)\b"
    )
    for f in lean_files:
        if forbidden.search(f.read_text()):
            raise RuntimeError(f"Unexpected proof shortcut in {f.name}")
    start = time.monotonic()
    with tempfile.TemporaryDirectory(prefix="tax-lean-check-") as tmp:
        out = Path(tmp)
        (out / "Tax/Generated").mkdir(parents=True)
        env = {**os.environ, "LEAN_PATH": str(out)}

        def build(rel):
            f = Path(rel).with_suffix(".lean")
            obj = out / f.with_suffix(".olean")
            run = subprocess.run(
                [exe, "-j1", "-DwarningAsError=true", "-o", str(obj), str(f)],
                cwd=ROOT,
                env=env,
                text=True,
                stdout=subprocess.PIPE,
                stderr=subprocess.STDOUT,
            )
            if run.returncode or not obj.is_file():
                raise RuntimeError(f"Lean rejected {f}:\n{run.stdout[:3500]}")
            return str(f), run.stdout.strip()

        built = [
            build("Tax/Kernel"),
            build("Tax/PublishedRate"),
            build("Tax/Section11"),
            build("Tax/Generated/Bounds"),
        ]
        with concurrent.futures.ThreadPoolExecutor(max_workers=opts.jobs) as pool:
            jobs = [pool.submit(build, "Tax/Generated/" + m) for m in modules]
            for i, future in enumerate(concurrent.futures.as_completed(jobs), 1):
                built.append(future.result())
                if i % 25 == 0 or i == len(jobs):
                    print(f"Checked {i}/{len(jobs)} data modules", flush=True)
        root = build("Tax")
        built.append(root)
    deps = root[1].splitlines()
    if len(deps) < 10 or any(
        n in root[1] for n in ["sorryAx", "ofReduceBool", "trustCompiler", "warning:"]
    ):
        raise RuntimeError("Unexpected final theorem dependency report: " + root[1])
    # Compare the actual dependency names with the accepted standard logical foundations.
    for line in deps:
        if "does not depend on any axioms" in line:
            continue
        match = re.search(r"depends on axioms: \[(.*?)\]", line)
        if not match or set(match[1].split(", ")) - {"propext", "Quot.sound", "Classical.choice"}:
            raise RuntimeError("Unexpected dependency: " + line)
    from check_retirement import verify as verify_retirement

    retirement = verify_retirement(exe)
    record = {
        "status": "passed",
        "toolchain": version,
        "clean_build": True,
        "regenerated_from_xml": not opts.proof_only,
        "lean_source_fingerprint_sha256": source_fingerprint(),
        "compiled_modules": len(built),
        "elapsed_seconds": round(time.monotonic() - start, 1),
        "axiom_reports": deps,
        "checked_files": sorted(f for f, _ in built),
        "retirement_theorems": retirement["theorems"],
    }
    opts.record.parent.mkdir(parents=True, exist_ok=True)
    opts.record.write_text(json.dumps(record, indent=2) + "\n")
    print(root[1], flush=True)
    print(f'PASS: {len(built)} modules in {record["elapsed_seconds"]} seconds.', flush=True)
    print(f'Checked {len(retirement["theorems"])} retirement theorems and '
          f'{len(retirement["rejected_false_claims"])} false controls.', flush=True)


if __name__ == "__main__":
    main()
