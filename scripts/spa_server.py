"""Minimal local static server with SPA history fallback.

Cloudflare Pages applies ``_redirects`` in production; ``http.server`` does
not. This lets local URLs such as /session/soarm-001 resolve to index.html too.
"""

from __future__ import annotations

import argparse
from http.server import SimpleHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path
from urllib.parse import urlparse


class SpaHandler(SimpleHTTPRequestHandler):
    def __init__(self, *args: object, directory: str, **kwargs: object) -> None:
        super().__init__(*args, directory=directory, **kwargs)

    def _is_existing_file(self) -> bool:
        path = urlparse(self.path).path
        return Path(self.translate_path(path)).is_file()

    def do_GET(self) -> None:  # noqa: N802
        if self._is_existing_file():
            super().do_GET()
            return
        self.path = "/index.html"
        super().do_GET()

    def do_HEAD(self) -> None:  # noqa: N802
        if self._is_existing_file():
            super().do_HEAD()
            return
        self.path = "/index.html"
        super().do_HEAD()


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--port", type=int, default=3000)
    parser.add_argument("--directory", type=Path, required=True)
    args = parser.parse_args()
    directory = args.directory.expanduser().resolve()
    if not directory.is_dir():
        raise SystemExit(f"Static directory does not exist: {directory}")
    handler = lambda *handler_args, **handler_kwargs: SpaHandler(  # noqa: E731
        *handler_args, directory=str(directory), **handler_kwargs
    )
    server = ThreadingHTTPServer(("127.0.0.1", args.port), handler)
    print(f"R//LINK web development server: http://127.0.0.1:{args.port}")
    try:
        server.serve_forever()
    except KeyboardInterrupt:
        pass
    finally:
        server.server_close()
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
