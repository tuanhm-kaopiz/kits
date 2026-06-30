"""Tests for Vibe DevKit CLI."""
from __future__ import annotations

import json
import subprocess
import sys
from pathlib import Path

import pytest

ROOT = Path(__file__).resolve().parent.parent
VIBE_PY = ROOT / "scripts" / "vibe.py"


def run_vibe(project: Path, *args: str) -> subprocess.CompletedProcess[str]:
    return subprocess.run(
        [sys.executable, str(VIBE_PY), "--project", str(project), *args],
        capture_output=True,
        text=True,
        check=False,
    )


@pytest.fixture
def project(tmp_path: Path) -> Path:
    (tmp_path / "vibe.config.yaml").write_text(
        "artifacts_dir: docs/vibe\ngate_mode: strict\nlanguage: en\n",
        encoding="utf-8",
    )
    (tmp_path / "docs" / "vibe").mkdir(parents=True)
    templates = ROOT / "templates"
    (tmp_path / "templates").mkdir()
    for name in ("idea.md", "clarify.md", "spec.md", "architecture.md", "tasks.md", "review.md"):
        src = templates / name
        if src.exists():
            (tmp_path / "templates" / name).write_text(src.read_text(encoding="utf-8"), encoding="utf-8")
    return tmp_path


def test_new_in_tmp(project: Path) -> None:
    # Copy vibe.py logic by importing directly
    sys.path.insert(0, str(ROOT / "scripts"))
    import vibe  # noqa: E402

    code = vibe.cmd_new(project, "my-feature", "My Feature")
    assert code == 0
    features = vibe.list_features(project)
    assert len(features) == 1
    assert features[0].name.endswith("-my-feature")
    assert (features[0] / "idea.md").exists()
    cfg = vibe.VibeConfig.load(project)
    assert cfg.active_feature is not None


def test_gate_check_denies_without_features(tmp_path: Path) -> None:
    sys.path.insert(0, str(ROOT / "scripts"))
    import vibe  # noqa: E402

    (tmp_path / "vibe.config.yaml").write_text("artifacts_dir: docs/vibe\n", encoding="utf-8")
    (tmp_path / "docs" / "vibe").mkdir(parents=True)
    result = vibe.cmd_gate_check(tmp_path, "implement login now")
    assert result["permission"] == "deny"


def test_gate_check_allows_override(tmp_path: Path) -> None:
    sys.path.insert(0, str(ROOT / "scripts"))
    import vibe  # noqa: E402

    (tmp_path / "vibe.config.yaml").write_text("artifacts_dir: docs/vibe\n", encoding="utf-8")
    (tmp_path / "docs" / "vibe").mkdir(parents=True)
    result = vibe.cmd_gate_check(tmp_path, "GATE OVERRIDE: hotfix")
    assert result["permission"] == "allow"
    log = tmp_path / ".vibe" / "override-log.md"
    assert log.exists()


def test_clarify_blocking_detection() -> None:
    sys.path.insert(0, str(ROOT / "scripts"))
    import vibe  # noqa: E402

    blocking = """## Open questions (blocking)

| # | Question | Owner | Blocking? |
|---|----------|-------|-----------|
| 1 | Who approves? | PM | yes |
"""
    assert vibe.check_clarify_blocking(blocking) is True
    empty = """## Open questions (blocking)

| # | Question | Owner | Blocking? |
|---|----------|-------|-----------|
"""
    assert vibe.check_clarify_blocking(empty) is False


def test_validate_example_feature_passes() -> None:
    sys.path.insert(0, str(ROOT / "scripts"))
    import vibe  # noqa: E402

    cfg = vibe.VibeConfig.load(ROOT)
    feature = ROOT / "docs" / "vibe" / "000-example-user-login"
    if not feature.exists():
        pytest.skip("example feature not present")
    result = vibe.validate_feature(feature, cfg)
    assert result["ship_ready"] is True
    assert not result["blockers"]


def test_gate_check_cli_json() -> None:
    proc = run_vibe(ROOT, "gate-check", "GATE OVERRIDE: test")
    assert proc.returncode == 0
    data = json.loads(proc.stdout.strip())
    assert data["permission"] == "allow"


def test_trace_ac() -> None:
    proc = run_vibe(ROOT, "trace", "AC-001", "--feature", "000-example")
    assert proc.returncode == 0
    assert "AC-001" in proc.stdout


def test_slugify() -> None:
    sys.path.insert(0, str(ROOT / "scripts"))
    import vibe  # noqa: E402

    assert vibe.slugify("User Login!") == "user-login"
    assert vibe.slugify("  hello_world  ") == "hello-world"


def test_next_feature_number() -> None:
    sys.path.insert(0, str(ROOT / "scripts"))
    import vibe  # noqa: E402

    cfg = vibe.VibeConfig.load(ROOT)
    import re

    n = vibe.next_feature_number(ROOT, cfg)
    assert re.match(r"^\d{3}$", n)
    assert int(n) >= 1
