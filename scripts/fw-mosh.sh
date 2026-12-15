#!/bin/sh
b=$(readlink -f /opt/homebrew/bin/mosh-server)
f=/usr/libexec/ApplicationFirewall/socketfilterfw
$f --add "$b" && $f --unblockapp "$b"
