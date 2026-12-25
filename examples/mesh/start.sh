#!/bin/sh
# Pass the other machine's IPv4 address, not your own.
peer=${1:?Usage: sh start.sh PEER_IP}
exec omaclip --sync-server-port=36742 \
  --peers-list="${peer}:36742"
