# syntax=docker/dockerfile:1

# Approximates the Read the Docs build image: Go and Node.js on Debian.
# Keep the Node.js and Go versions in sync with .readthedocs.yaml.
FROM golang:1.27-bookworm
COPY --from=node:24-bookworm /usr/local/bin/node /usr/local/bin/node
COPY --from=node:24-bookworm /usr/local/lib/node_modules /usr/local/lib/node_modules
RUN ln -s /usr/local/lib/node_modules/npm/bin/npm-cli.js /usr/local/bin/npm \
 && ln -s /usr/local/lib/node_modules/npm/bin/npx-cli.js /usr/local/bin/npx
# yq reads build.commands from .readthedocs.yaml so the commands are not duplicated.
COPY --from=mikefarah/yq:4 /usr/bin/yq /usr/local/bin/yq
