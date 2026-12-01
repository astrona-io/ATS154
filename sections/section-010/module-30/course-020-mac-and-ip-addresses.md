# MAC And IP Addresses

Every interface that talks to a network has two kinds of address: a MAC address and an IP address. People mix them up all the time, and a support ticket that asks for "the address of the machine" can mean either one. This page reads both with `ip addr`, explains why a host needs both, and finds the interface that leads out of the host.

## Read the addresses

`ip addr` lists every interface with its addresses. The short form prints the IP addresses after the state:

```sh
ip -br addr
```

```text
lo               UNKNOWN        127.0.0.1/8 ::1/128
enp0s1           UP             10.0.2.15/24 metric 100 fe80::5054:ff:fe12:3456/64
lab0             UNKNOWN        192.168.154.10/24 fe80::ff:fe00:154/64
lab1             DOWN
```

`lab1` has no IP address, so its line ends after the state. The long form shows one interface with its MAC address and every IP address. Name the interface after `show`:

```sh
ip addr show lab0
```

```text
3: lab0: <BROADCAST,NOARP,UP,LOWER_UP> mtu 1500 qdisc noqueue state UNKNOWN group default qlen 1000
    link/ether 02:00:00:00:01:54 brd ff:ff:ff:ff:ff:ff
    inet 192.168.154.10/24 scope global lab0
       valid_lft forever preferred_lft forever
    inet6 fe80::ff:fe00:154/64 scope link
       valid_lft forever preferred_lft forever
```

Read it line by line:

- The first line is the same as in `ip link`: index, name, flags and state.
- `link/ether 02:00:00:00:01:54` is the MAC address.
- `inet 192.168.154.10/24` is an IPv4 address. The `/24` after it is the prefix length, which says how many of the leading bits name the local network; `/24` means the first three numbers. When you report the address alone, leave out the `/24`.
- `inet6 fe80::ff:fe00:154/64` is an IPv6 address. Addresses that start with `fe80:` are link-local: Linux creates them by itself and they work only on the local link.
- `valid_lft forever` means the address does not expire. An address that the host received from the network shows a time in seconds instead.

## Two kinds of address

A MAC address (Media Access Control address) belongs to the link layer. It is 48 bits long, written as six pairs of hexadecimal digits, such as `52:54:00:12:34:56`. The maker of a network card stores it in the card, and virtual machines and dummy interfaces get one from software. A MAC address works only on the local network: switches use it to deliver a frame to the right host.

An IP address belongs to the internet layer. An IPv4 address is 32 bits long, written as four numbers from 0 to 255, such as `10.0.2.15`. The administrator or the network gives it to the interface, and it can change when the host moves to another network. Routers use it to deliver a packet across networks.

![Diagram: the MAC address belongs to the link layer, is fixed by the card and is used by switches on the local network; the IP address belongs to the internet layer, is given by the network and is used by routers across networks](images/mac-vs-ip.svg)

A host needs both. The IP address says which host the packet is finally for, wherever it is. The MAC address says which interface on this local network should receive the frame next: the receiver itself, or the router on the way. A protocol called ARP (the Address Resolution Protocol) finds the MAC address that belongs to an IP address on the local network.

| | MAC address | IP address |
| --- | --- | --- |
| Layer | link | internet |
| Example | `52:54:00:12:34:56` | `10.0.2.15` |
| Length | 48 bits | 32 bits (IPv4), 128 bits (IPv6) |
| Given by | the card maker or the software | the administrator or the network |
| Works | on the local network only | across networks |

## Find the default interface

A host with several interfaces sends traffic for other networks through one of them: the interface of the default route. `ip route show default` names it after `dev`:

```sh
ip route show default
```

```text
default via 10.0.2.2 dev enp0s1 proto dhcp src 10.0.2.15 metric 100
```

On the playground, the default interface is `enp0s1`, the network card. It is not `lo`, which never leaves the host, and not `lab0`, which is not joined to any network. The name can differ on your playground, so always read it from the output.

Scripts often need these values without reading text. `ip -j` prints JSON (a structured text format that programs read easily), and the field `dev` holds the interface:

```sh
ip -j route show default
```

```text
[{"dst":"default","gateway":"10.0.2.2","dev":"enp0s1","protocol":"dhcp","prefsrc":"10.0.2.15","metric":100,"flags":[]}]
```

Every command on this page only reads; none of them changes the host.

> [!NOTE]
> On Fedora and RHEL, `ip addr` and `ip route` print the same fields. `nmcli device show <name>` prints the same addresses in the format of NetworkManager.

> [!TIP]
> **Why this matters for Cloud Native:** a Kubernetes pod gets a new IP address and a new MAC address each time it starts. That is why Kubernetes Services and DNS names, not pod addresses, are the stable way to reach an application.

You now know how to read the MAC address and the IP addresses of an interface, why a host needs both, and how to find the interface of the default route. The lab that follows asks you to do all of this on a new interface.

## Common pitfalls

> [!WARNING]
> - The MAC address is on the `link/ether` line; the IPv4 address is on the `inet` line. `brd ff:ff:ff:ff:ff:ff` is the broadcast address, not the MAC address of the interface.
> - `inet6` lines are IPv6 addresses. The IPv4 address is on the line that starts with `inet` and a space.
> - The default interface is the one after `dev` in the default route. It is not always the first interface in the list.
