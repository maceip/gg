from pathlib import Path
import os

import pytest
from armory.service import Service


def _has_arsenal(root: Path) -> bool:
    from armory.models import CATALOG_SPECS

    try:
        child_names = {p.name for p in root.iterdir() if p.is_dir()}
    except OSError:
        return False
    return "armory" in child_names and bool(child_names & set(CATALOG_SPECS))


@pytest.fixture(scope="session")
def arsenal() -> Path:
    # The arsenal checkout (the 35 reviewed sibling repositories) may live
    # outside this monorepo: env override first, then the monorepo root,
    # then the research folder that holds the clones on this machine.
    env_arsenal = os.environ.get("ARMORY_ARSENAL", "").strip()
    if env_arsenal:
        return Path(env_arsenal).expanduser().resolve()
    root = Path(__file__).resolve().parents[2]
    home = Path.home()
    for candidate in (root, home / "Downloads" / "gg-research", home / "Downloads" / "GG"):
        if candidate.is_dir() and _has_arsenal(candidate):
            return candidate.resolve()
    return root


@pytest.fixture
def service(arsenal: Path, tmp_path: Path):
    # Preserve the real reviewed registry; isolate all mutable state inside tmp_path.
    real_service = Service(arsenal, data_dir=tmp_path)
    yield real_service
    real_service.jobs.close()
    if real_service.store:
        real_service.store.close()
