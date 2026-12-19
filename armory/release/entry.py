"""Frozen-build entry point for the single-file Armory executable.

PyInstaller executes this file as a top-level script, so it must use an
absolute import; ``armory.cli`` uses package-relative imports internally.
"""
from __future__ import annotations

from armory.cli import main

if __name__ == "__main__":
    main()
