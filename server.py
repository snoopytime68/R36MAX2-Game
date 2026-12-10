import http.server
import socketserver

PORT = 8000
DIRECTORY = "dist"

class CustomHandler(http.server.SimpleHTTPRequestHandler):
    def __init__(self, *args, **kwargs):
        super().__init__(*args, directory=DIRECTORY, **kwargs)

    def end_headers(self):
        # Add headers required by modern browsers for WebAssembly / love.js
        self.send_header("Cross-Origin-Opener-Policy", "same-origin")
        self.send_header("Cross-Origin-Embedder-Policy", "require-corp")
        super().end_headers()

# Explicitly map .wasm just in case the server environment misses it
http.server.SimpleHTTPRequestHandler.extensions_map['.wasm'] = 'application/wasm'

with socketserver.TCPServer(("", PORT), CustomHandler) as httpd:
    print(f"Serving love.js game at http://localhost:{PORT}")
    httpd.serve_forever()