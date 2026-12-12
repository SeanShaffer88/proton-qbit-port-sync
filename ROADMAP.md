# Proton qBittorrent Port Sync roadmap

[Windows release](https://github.com/SeanShaffer88/proton-qbit-port-sync/releases/tag/v0.2.0) · [Setup guide](README.md) · [Release notes](RELEASE-NOTES.md)

Port Sync updates qBittorrent's listening port when Proton VPN supplies a valid forwarded port. It does not change VPN interface binding or act as a VPN kill switch.

## Next

1. Check Proton VPN log changes with sanitized examples. Confirm that old, missing, and ambiguous records leave the port alone.
2. Test a reconnect and a lease refresh with qBittorrent 5.x. Verify that closing qBittorrent causes the watcher to wait.
3. Verify that setup and upgrades preserve existing credentials and VPN binding, and that uninstall stops startup without changing qBittorrent preferences. Keep the saved-log preview read-only.
