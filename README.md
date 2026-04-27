# Auto IP Assignment (Batch Script)

This project provides a simple Windows batch script to automatically assign and cycle through static IP addresses for a specified network adapter. It is useful for scenarios where you need to quickly test or change your local IP address within a subnet, such as for network troubleshooting, device testing, or bypassing certain network restrictions.

## Features

- **Automatic IP Cycling:** Increments the last octet of the IP address on each run or failure.
- **Admin Elevation:** Automatically requests administrator privileges if not already running as admin.
- **Network Adapter Configuration:** Sets static IP, subnet mask, gateway, and DNS servers for the specified adapter.
- **Connection Test:** Pings github.com to verify connectivity after applying settings.
- **Persistence:** Remembers the last used IP suffix in `last_ip.txt`.
- **Colorful Output:** Uses ANSI color codes for clear, user-friendly console messages.

## How It Works

1. **Admin Check:** The script checks for admin rights and relaunches itself with elevation if needed.
2. **Configuration:** Sets up adapter name, subnet, gateway, DNS, and reads the last used IP suffix from `last_ip.txt` (defaults to 10 if not present).
3. **Apply Settings:** Configures the network adapter with the next IP in the range (192.168.100.X).
4. **Wait:** Pauses briefly to allow the network to stabilize.
5. **Test Connection:** Pings github.com to check if the new IP is working.
6. **Result:**
   - If successful, displays a success message and exits.
   - If failed, increments the IP suffix, updates `last_ip.txt`, and retries with the next IP (loops from 10 to 254).

## Usage

1. **Preparation:**
   - Ensure you have administrator privileges.
   - Edit the script to set your network adapter name (default: `Wi-Fi`) and other network settings if needed.
2. **Run the Script:**
   - Double-click `auto-ip-assingment.bat` or run it from a command prompt.
3. **Observe Output:**
   - The script will cycle through IPs, apply settings, and test connectivity until successful.

## Files

- `auto-ip-assingment.bat` — Main batch script.
- `last_ip.txt` — Stores the last used IP suffix for persistence.

## Notes

- The script is designed for Windows environments.
- Make sure your adapter name matches the one in your system (e.g., `Wi-Fi`, `Ethernet`).
- The script uses static IP assignment; ensure this does not conflict with your network policies.

## Example Output

```
======================================================================
            NETWORK ADAPTER: Wi-Fi
            CURRENT TARGET : 192.168.100.29
======================================================================
[!] Applying Settings...
[^^!] Status: Applying Settings... Done.
[^^!] Waiting for network to stabilize: 4 seconds remaining...
[?] Pinging github.com...
************************************************************
   SUCCESS: Connection established on 192.168.100.29
************************************************************
```

## License

MIT License
