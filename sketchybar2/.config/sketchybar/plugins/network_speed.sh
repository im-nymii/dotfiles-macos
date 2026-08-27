#!/bin/bash

# Default to 'network_speed' if NAME is not set (for standalone testing)
NAME="${NAME:-network_speed}"

# Check if any utunX interface has an IP
UTUN_IP=""
for i in {0..10}; do
  IP=$(ifconfig utun$i 2>/dev/null | grep "inet " | awk '{print $2}')
  if [ -n "$IP" ]; then
    UTUN_IP="$IP"
    break
  fi
done

# If utun has an IP, display it; otherwise display en0 IP
if [ -n "$UTUN_IP" ]; then
  DISPLAY_IP="$UTUN_IP"
else
  DISPLAY_IP=$(ifconfig en0 2>/dev/null | grep "inet " | awk '{print $2}')
fi

# Fallback if no IP found
if [ -z "$DISPLAY_IP" ]; then
  DISPLAY_IP="0.0.0.0"
fi

# Update the item
sketchybar --set "$NAME" label="$DISPLAY_IP"

