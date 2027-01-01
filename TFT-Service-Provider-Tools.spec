# -*- mode: python ; coding: utf-8 -*-
"""Ultra-slim PyInstaller spec for TFT-Service-Provider-Tools.exe (Zero OpenCV, Zero RapidOCR).

PP-OCRv5 multi-script ONNX models are downloaded once into %APPDATA%\\TFT-Service-Provider-Tools\\models
on first launch and preserved across all future auto-updates.
"""

from pathlib import Path
from PyInstaller.utils.hooks import collect_data_files, collect_dynamic_libs

datas = [
    ("assets/app_icon.ico", "assets"),
    ("assets/tft_logo.png", "assets"),
    ("config.json", "."),
]
datas += collect_data_files("onnxruntime")

binaries = []
binaries += collect_dynamic_libs("onnxruntime")

hiddenimports = [
    "pynput.keyboard._win32",
    "pynput.mouse._win32",
    "pystray._win32",
    "PIL._tkinter_finder",
    "onnxruntime",
]

version_file = Path("build/file_version_info.txt")
version_arg = str(version_file) if version_file.exists() else None

block_cipher = None

a = Analysis(
    ["main.py"],
    pathex=[],
    binaries=binaries,
    datas=datas,
    hiddenimports=hiddenimports,
    hookspath=[],
    hooksconfig={},
    runtime_hooks=[],
    excludes=[
        "cv2",
        "rapidocr",
        "shapely",
        "pyclipper",
        "omegaconf",
        "yaml",
        "torch",
        "torchvision",
        "torchaudio",
        "matplotlib",
        "scipy",
        "pandas",
        "pytest",
        "IPython",
        "jupyter",
        "PIL._avif",
        "PIL.AvifImagePlugin",
    ],
    win_no_prefer_redirects=False,
    win_private_assemblies=False,
    cipher=block_cipher,
    noarchive=False,
)

# Strip unused optional codecs (e.g. 7.5 MB _avif.pyd) to keep the installer tiny
a.binaries = [
    b for b in a.binaries if "_avif" not in b[0].lower() and "opencv" not in b[0].lower()
]

pyz = PYZ(a.pure, a.zipped_data, cipher=block_cipher)

exe = EXE(
    pyz,
    a.scripts,
    [],
    exclude_binaries=True,
    name="TFT-Service-Provider-Tools",
    debug=False,
    bootloader_ignore_signals=False,
    strip=False,
    upx=False,
    console=False,
    disable_windowed_traceback=False,
    argv_emulation=False,
    target_arch=None,
    codesign_identity=None,
    entitlements_file=None,
    icon="assets/app_icon.ico",
    version=version_arg,
)

coll = COLLECT(
    exe,
    a.binaries,
    a.zipfiles,
    a.datas,
    strip=False,
    upx=False,
    upx_exclude=[],
    name="TFT-Service-Provider-Tools",
)
