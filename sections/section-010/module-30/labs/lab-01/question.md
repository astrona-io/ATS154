# Bring Up An Interface And Report Its Addresses

A new interface, `sensor0`, was added to the VM, but it is switched off. Your work folder is `~/report-154-010-03-01`.

1. Switch on the interface `sensor0`.
2. In `report.txt` in your work folder, write the MAC address of `sensor0` on a line `mac=<address>`.
3. In the same file, write the IPv4 address of `sensor0`, without the prefix length, on a line `ipv4=<address>`.
4. In the same file, write the name of the interface that the default route leaves through on a line `default=<interface>`.

You are done when `astrona submit --watch` shows every check passing. Read every value from the VM, and do not switch off any other interface.
