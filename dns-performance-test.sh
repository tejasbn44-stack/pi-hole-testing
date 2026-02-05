#!/bin/bash

echo "=== DNS Performance Test ==="
echo ""

# Test domain
DOMAIN="google.com"

# Clear Pi-hole cache (for uncached test)
echo "Clearing Pi-hole cache..."
pihole restartdns

# Set my static IP for Pi as 192.168.1.100, can be set different.
echo ""
echo "Test 1: Uncached query (first time)"
time nslookup $DOMAIN 192.168.1.100 > /dev/null

echo ""
echo "Test 2: Cached query (second time)"
time nslookup $DOMAIN 192.168.1.100 > /dev/null

echo ""
echo "Test 3: Direct to Cloudflare DNS (no Pi-hole)"
time nslookup $DOMAIN 1.1.1.1 > /dev/null

echo ""
echo "=== Test Complete ==="
