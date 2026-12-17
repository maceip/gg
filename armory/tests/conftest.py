from pathlib import Path
import pytest
from armory.models import CLASSIFICATIONS
from armory.service import Service


@pytest.fixture(scope="session")
def arsenal(tmp_path_factory):
    root = Path(__file__).resolve().parents[2]
    return root


@pytest.fixture
def service(arsenal, tmp_path, monkeypatch):
    # Preserve the real reviewed registry; isolate all mutable state from the source tree.
    real_service = Service(arsenal)
    real_service.store.close()
    real_service.store = None
    from armory.storage import Store
    from armory.policy import Policy
    from armory.jobs import Jobs
    real_service.store = Store(tmp_path)
    real_service.policy = Policy(real_service.store)
    real_service.jobs = Jobs(real_service.store, real_service.policy, real_service.registry, tmp_path / "workspaces")
    yield real_service
    if real_service.store:
        real_service.store.close()
    else:
        # Store close ordering is covered in the teardown test, not silently skipped.
        pass
