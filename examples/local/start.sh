#!/bin/sh
exec omaclip --remote-clipboards-disable \
  --clipboard-max-history=100 \
  --clipboard-max-pinned=5
