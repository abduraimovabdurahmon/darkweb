#!/bin/sh

tor -f /etc/tor/torrc &
TOR_PID=$!

# Wait for hostname file to be created
while [ ! -f /var/lib/tor/hidden_service/hostname ]; do
    sleep 1
done

echo "============================================"
echo "  ONION URL: $(cat /var/lib/tor/hidden_service/hostname)"
echo "============================================"

wait $TOR_PID
