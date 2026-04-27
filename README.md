How to use :- 
  1. Download the repo and cd into it
  2. `mkdir -p ./adhocctl_www`
  3. `docker compose pull`
  4. `docker run --rm -v ./adhocctl_www:/dest ghcr.io/driftywinds/aemu \ sh -c "cp -r /app/www/. /dest/"`
  5. `sed -i 's/const server_port = 8080/const server_port = 3059/' ./adhocctl_www/server.js`
  6. `docker compose up`
  7. forward ports `27312` and `27312`
  8. you can access live stats webpage on port `3059`

Last working version of aemu and aemu-postoffice = `2026-04-27`
