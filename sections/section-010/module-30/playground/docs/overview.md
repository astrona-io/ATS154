# Guided Practice: Interfaces And Addresses

This is a playground, not a lab. Nothing is graded. Use it to follow the commands on the module pages and to switch interfaces on and off without risk.

## Starting state

The virtual machine runs Ubuntu 24.04 with iproute2 6.1.0. You are logged in as the user `student`, who can use `sudo`. Besides the loopback interface and the network card, the machine has two practice interfaces that are joined to no network:

| Interface | MAC address | IPv4 address | State |
| --- | --- | --- | --- |
| `lab0` | `02:00:00:00:01:54` | `192.168.154.10/24` | on |
| `lab1` | `02:00:00:00:02:54` | none | off |

## Suggested exercises

1. List the interfaces with `ip -br link` and find the state and flags of `lab0` and `lab1`.
2. Print `ip link show lab1`, then switch it on with `sudo ip link set lab1 up` and print it again. Switch it off with `sudo ip link set lab1 down`.
3. Run `ip link set lab1 up` without `sudo` and read the error.
4. Print `ip addr show lab0` and find the MAC address, the IPv4 address and the prefix length.
5. Find the interface of the default route with `ip route show default`, then print the same route as JSON with `ip -j route show default`.

Do not switch off the network card (the interface of the default route): your session runs through it. If you do, end the playground and start it again.
