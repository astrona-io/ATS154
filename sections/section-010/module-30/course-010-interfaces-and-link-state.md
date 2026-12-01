# Interfaces And Link State

A host with a network card that is switched off can have every other setting right and still reach nothing. The first question when a host is "off the network" is therefore: which interfaces does it have, and is the right one up? This page reads the answer with `ip link`, and shows how to switch an interface on and off.

## List the interfaces

`ip link` lists every network interface of the host, with its link layer settings. On your playground, the short form with `-br` prints:

```sh
ip -br link
```

```text
lo               UNKNOWN        00:00:00:00:00:00 <LOOPBACK,UP,LOWER_UP>
enp0s1           UP             52:54:00:12:34:56 <BROADCAST,MULTICAST,UP,LOWER_UP>
lab0             UNKNOWN        02:00:00:00:01:54 <BROADCAST,NOARP,UP,LOWER_UP>
lab1             DOWN           02:00:00:00:02:54 <BROADCAST,NOARP>
```

The columns are the interface name, the operational state, the MAC address and the flags in angle brackets. The name and the MAC address of the network card can differ on your playground, for example `enp0s2` or `ens3`.

## Names of interfaces

Linux names each interface by its kind and place:

- `lo` is the loopback interface. Every host has it.
- `enp0s1` is a wired network card (`en` for Ethernet) on PCI bus 0 (`p0`), slot 1 (`s1`). This naming makes the name stay the same across reboots. Older systems and some virtual machines use names such as `eth0` or `ens3`, and Wi-Fi cards start with `wl`.
- `lab0` and `lab1` are the practice interfaces of the playground. The playground setup chose these names.

## State and flags

Two parts of the line tell you whether an interface can carry traffic.

The flags in angle brackets show what the administrator asked for and what the hardware reports. `UP` means the interface was switched on. `LOWER_UP` means the layer below works, for a network card that a cable or a virtual link is connected. `BROADCAST` and `MULTICAST` say which kinds of sending the interface supports; `LOOPBACK` marks the loopback interface, and `NOARP` means the interface does not use ARP (the Address Resolution Protocol, which finds the MAC address of an IP address).

The state column is what the kernel concludes. `UP` means the interface is ready to carry traffic. `DOWN` means it is switched off or has no link. `UNKNOWN` means the driver does not report a link state; loopback and dummy interfaces always show `UNKNOWN` when they are switched on. For these interfaces, read the flags: `UP,LOWER_UP` means they work.

![Diagram: an interface switched off shows state DOWN and only the BROADCAST and NOARP flags; after sudo ip link set lab1 up it shows UP and LOWER_UP in its flags](images/link-state.svg)

The long form of `ip link` shows one interface in more detail. Name the interface after `show`:

```sh
ip link show lab1
```

```text
4: lab1: <BROADCAST,NOARP> mtu 1500 qdisc noqueue state DOWN mode DEFAULT group default qlen 1000
    link/ether 02:00:00:00:02:54 brd ff:ff:ff:ff:ff:ff
```

The first number is the index of the interface; it can differ on your playground. `mtu 1500` is the largest packet, in bytes, the interface sends in one piece. `state DOWN` and the missing `UP` flag show that `lab1` is switched off. The second line holds the MAC address after `link/ether`, and the broadcast address `ff:ff:ff:ff:ff:ff`, which reaches every host on the local network.

## Bring an interface up and down

`ip link set <name> up` switches an interface on, and `ip link set <name> down` switches it off. Changing an interface needs administrator rights. Without `sudo`, the command fails:

```sh
ip link set lab1 up
```

```text
RTNETLINK answers: Operation not permitted
```

`RTNETLINK` is the channel through which `ip` talks to the kernel. Run the command again with `sudo`. It prints nothing when it works, so check the result with `ip -br link`:

```sh
sudo ip link set lab1 up
ip -br link show lab1
```

```text
lab1             UNKNOWN        02:00:00:00:02:54 <BROADCAST,NOARP,UP,LOWER_UP>
```

The flags now include `UP` and `LOWER_UP`. To undo the change, switch it off again:

```sh
sudo ip link set lab1 down
```

A change made with `ip link set` lasts until the next reboot. To keep a setting across reboots, Ubuntu uses netplan files in `/etc/netplan/`.

> [!WARNING]
> Never switch off the network card you are connected through, such as `enp0s1` on the playground. Your SSH session uses it, so the session freezes and you cannot switch it on again from that session. Practise on `lab0` and `lab1` only.

Older guides use `ifconfig` from the `net-tools` package for the same job. Ubuntu 24.04 does not install it, and `ip` replaces it.

> [!NOTE]
> On Fedora and RHEL, `ip link` works the same way. Persistent settings there are managed by NetworkManager, with `nmcli connection up <name>` and `nmcli connection down <name>`, instead of netplan.

> [!TIP]
> **Why this matters for Cloud Native:** every container and every Kubernetes pod has its own set of interfaces: a loopback interface and usually one interface called `eth0`. Running `ip link` inside a pod is one of the first checks when a pod has no network.

You now know how to list the interfaces of a host, how to read their state and flags, and how to switch an interface on and off. The next page reads the addresses each interface has.

## Common pitfalls

> [!WARNING]
> - `UNKNOWN` is not an error. Loopback and dummy interfaces show it whenever they are switched on; read the `UP` and `LOWER_UP` flags instead.
> - `ip link set` needs `sudo`. "Operation not permitted" means you ran it as a normal user.
> - `ip link set ... up` lasts until the next reboot only.
