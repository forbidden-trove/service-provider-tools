"""Generate PyInstaller Windows FileVersion resource file from version.py."""

from __future__ import annotations

import re
import sys
from pathlib import Path

from version import APP_DESCRIPTION, APP_NAME, APP_PUBLISHER, __version__


def _to_four_tuple(ver: str) -> tuple[int, int, int, int]:
    nums = [int(n) for n in re.findall(r"\d+", ver)[:4]]
    while len(nums) < 4:
        nums.append(0)
    return (nums[0], nums[1], nums[2], nums[3])


def generate(output_path: Path, expected_version: str | None = None) -> Path:
    if expected_version:
        clean_expected = expected_version.strip().lstrip("vV")
        if clean_expected != __version__:
            raise ValueError(
                f"Version mismatch: build requested {clean_expected!r}, "
                f"but version.py defines {__version__!r}. Update version.py before tagging."
            )

    v1, v2, v3, v4 = _to_four_tuple(__version__)
    ver_str = f"{v1}.{v2}.{v3}.{v4}"

    content = f"""# UTF-8
VSVersionInfo(
  ffi=FixedFileInfo(
    filevers=({v1}, {v2}, {v3}, {v4}),
    prodvers=({v1}, {v2}, {v3}, {v4}),
    mask=0x3F,
    flags=0x0,
    OS=0x40004,
    fileType=0x1,
    subtype=0x0,
    date=(0, 0)
  ),
  kids=[
    StringFileInfo(
      [
        StringTable(
          '040904B0',
          [
            StringStruct('CompanyName', '{APP_PUBLISHER}'),
            StringStruct('FileDescription', '{APP_DESCRIPTION}'),
            StringStruct('FileVersion', '{ver_str}'),
            StringStruct('InternalName', 'TFT-Service-Provider-Tools'),
            StringStruct('LegalCopyright', 'Copyright (c) {APP_PUBLISHER}'),
            StringStruct('OriginalFilename', 'TFT-Service-Provider-Tools.exe'),
            StringStruct('ProductName', '{APP_NAME}'),
            StringStruct('ProductVersion', '{__version__}')
          ]
        )
      ]
    ),
    VarFileInfo([VarStruct('Translation', [1033, 1200])])
  ]
)
"""
    output_path.parent.mkdir(parents=True, exist_ok=True)
    output_path.write_text(content, encoding="utf-8")
    return output_path


if __name__ == "__main__":
    out = Path(sys.argv[1]) if len(sys.argv) > 1 else Path("build/file_version_info.txt")
    exp = sys.argv[2] if len(sys.argv) > 2 else None
    path = generate(out, expected_version=exp)
    print(f"Generated Windows version info ({__version__}): {path}")
