# aemu_postoffice - arm64 compatible Dockerfile
# node:slim is a multi-arch image; on a Pi it automatically pulls the arm64 variant.
# No cross-compilation or platform flags needed.
FROM node:slim

WORKDIR /app

# Copy the pre-built JS (from GitHub releases) and config
COPY aemu_postoffice.js .
COPY config.json .

# 27313 - PSP ad hoc relay (expose this publicly)
# 27314 - Internal HTTP status API (do NOT expose publicly)
EXPOSE 27313
EXPOSE 27314

ENV AEMU_POSTOFFICE_CONFIG_PATH=/app/config.json

# Memory flags: tune these to your Pi model
#   Pi 5 / Pi 4 (4GB+): --max-old-space-size=256 --max-semi-space-size=64
#   Pi 4 (1-2GB):       --max-old-space-size=128 --max-semi-space-size=32
#   Pi 3 / Zero 2 W:    --max-old-space-size=96  --max-semi-space-size=16
ENTRYPOINT ["node", "--max-old-space-size=256", "--max-semi-space-size=64"]
CMD ["/app/aemu_postoffice.js"]