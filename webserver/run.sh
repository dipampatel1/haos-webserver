#!/bin/sh
# Serve the shared /share/www folder on port 8080 (mapped to host 8080 by the Supervisor).
# Webpages are written to /share/www from the SSH add-on; no rebuild needed to update them.
mkdir -p /share/www
chmod -R a+rX /share/www 2>/dev/null
exec nginx -g "daemon off;"