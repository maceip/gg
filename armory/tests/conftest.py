from pathlib import Path
import pytest
from armory.service import Service


@pytest.fixture(scope="session")
def arsenal() -> Path:
    return Path(__file__).resolve().parents[2]


@pytest.fixture
def service(arsenal: Path, tmp_path: Path):
    # Preserve the real reviewed registry; isolate all mutable state inside tmp_path.
    real_service = Service(arsenal, data_dir=tmp_path)
    yield real_service
    real_service.jobs.close()
    if real_service.store:
        real_service.store.close()
