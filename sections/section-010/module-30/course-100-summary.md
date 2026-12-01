# Summary

A Linux host reaches the network through its interfaces. `ip link` lists them with their state, MAC address and flags. Every host has the loopback interface `lo`; a wired network card has a name such as `enp0s1`. The `UP` flag means the interface was switched on, and `LOWER_UP` means the layer below works. The state `UNKNOWN` is normal for loopback and dummy interfaces that are on.

`sudo ip link set <name> up` switches an interface on, and `sudo ip link set <name> down` switches it off. Without `sudo`, the command fails with `Operation not permitted`. The change lasts until the next reboot. Never switch off the interface your SSH session runs through.

`ip addr` lists the addresses of each interface. The MAC address is on the `link/ether` line: 48 bits, set by the card or the software, used on the local network only. The IPv4 address is on the `inet` line, followed by a prefix length such as `/24`: 32 bits, given by the administrator or the network, used across networks. A host needs both: the IP address names the final receiver, and the MAC address names the next interface on the local network.

`ip route show default` names the interface of the default route after `dev`. `ip -j` prints the same information as JSON for scripts.

Key facts to remember:

- `ip -br link`: name, state, MAC address, flags. `ip -br addr`: name, state, IP addresses.
- `UP` in the flags: switched on. `LOWER_UP`: the link below works.
- MAC address: `link/ether`, link layer. IPv4 address: `inet`, internet layer.
- Default interface: the word after `dev` in `ip route show default`.

<!-- astrona:playground:destroy -->
