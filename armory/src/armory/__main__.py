"""Allow ``python -m armory`` and frozen single-file builds to start the CLI."""
from __future__ import annotations

from .cli import main

if __name__ == "__main__":
    main()
