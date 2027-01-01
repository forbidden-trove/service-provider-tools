"""Single source of truth for application version, branding, and GitHub release metadata."""

__version__ = "1.0.1"
APP_NAME = "TFT Service Provider Tools"
APP_PUBLISHER = "The Forbidden Trove"
APP_DESCRIPTION = "Official TFT Service Provider Tools for Path of Exile 2"

GITHUB_ORG = "forbidden-trove"
GITHUB_REPO = "forbidden-trove/service-provider-tools"
GITHUB_REPO_URL = f"https://github.com/{GITHUB_REPO}"
GITHUB_RELEASES_API = f"https://api.github.com/repos/{GITHUB_REPO}/releases/latest"
GITHUB_RELEASES_PAGE = f"{GITHUB_REPO_URL}/releases"

USER_AGENT = f"tft-service-provider-tools/{__version__}"
