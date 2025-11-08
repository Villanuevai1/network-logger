#!/bin/bash

# macOS Network Capture Script
# Captures traffic from en0 and stores both .pcap and .txt logs

INTERFACE="en0"                         # Change to your network interface (use `ifconfig` to find)
OUTPUT_DIR="$HOME/Desktop/logs"        # Where to save logs
TIMESTAMP=$(date "+%Y-%m-%d_%H-%M-%S")
PCAP_FILE="$OUTPUT_DIR/capture_$TIMESTAMP.pcap"
TXT_FILE="$OUTPUT_DIR/capture_$TIMESTAMP.txt"

# Create log directory if missing 
mkdir -p "$OUTPUT_DIR"

#  Notify user
echo "Starting capture on interface: $INTERFACE"
echo "Saving PCAP to: $PCAP_FILE"
echo "Saving TXT log to: $TXT_FILE"
echo "Capture duration: 60 seconds"

#  Run tcpdump 
sudo tcpdump -i "$INTERFACE" -w "$PCAP_FILE" &
TCPDUMP_PID=$!

# Let it run for 60 seconds
sleep 60

# Kill the tcpdump process
kill $TCPDUMP_PID
wait $TCPDUMP_PID 2>/dev/null

# Convert to human-readable format
sudo tcpdump -r "$PCAP_FILE" -tttt -n > "$TXT_FILE"

echo "Capture complete!"
echo "You can open the PCAP file with Wireshark or review the TXT log directly."

# To make the scrip runnable 
# chmod +x capture_script.sh

#./capture_script.sh



