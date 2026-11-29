#!/bin/sh
# Start the app's own Docker daemon. CashPilot's earners run inside it, so the
# app never needs umbrelOS's Docker socket.
set -eu

# A crash or a power loss can leave the pid file behind, and dockerd then refuses to start.
rm -f /data/docker.pid

# Use nftables, as umbrelOS does.
for command in iptables iptables-restore iptables-restore-translate iptables-save iptables-translate; do
    ln -sf /sbin/xtables-nft-multi "/sbin/${command}"
done

# The bridge for the earners, on its own range, so it never collides with
# umbrelOS's networks.
if ! ip link show cpdind0 >/dev/null 2>&1; then
    ip link add cpdind0 type bridge
    ip addr add 10.33.0.1/16 dev cpdind0
    ip link set cpdind0 up
fi

exec dockerd-entrypoint.sh "$@"
