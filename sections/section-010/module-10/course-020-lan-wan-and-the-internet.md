# LAN, WAN And The Internet

Your laptop can reach a printer in the same room and a web server on another continent. Both are "the network", but they are not the same kind of network. This page names the different sizes of network, and the device that joins them: the router.

## A local area network

A local area network (LAN) is a network that covers one small place, such as a home, an office or one room of a data centre. The hosts on a LAN are joined by a switch or a Wi-Fi access point. A switch is a device that passes packets between the hosts that are plugged into it. Hosts on the same LAN send packets to each other directly, without any other network in between.

The owner of a LAN controls it. At home, that is you; in an office, it is the company. A LAN is usually fast, because the distances are short.

## A wide area network and the internet

A wide area network (WAN) joins networks that are far apart, for example the offices of one company in two cities. A WAN uses lines that a telecom provider owns, so it is slower and more expensive per byte than a LAN.

The internet is the largest network of all. It is not one network but many thousands of separate networks, owned by different companies, that agree to pass packets to each other. Your home network is one small network at the edge of the internet.

![Diagram: two LANs, each with hosts and a router, joined through the internet; packets for the other LAN go through both routers](images/lan-wan-internet.svg)

The drawing shows two LANs. Inside each LAN, hosts talk to each other directly. A packet for a host in the other LAN goes first to the router of its own LAN, then across the internet, then to the router of the other LAN.

## Routers and the default gateway

A router is a device that joins two or more networks and passes packets from one to the other. Your home router joins your LAN to the network of your internet provider. A router reads the receiver's address in each packet and decides where to send it next. Each step from one router to the next is called a hop.

A host does not need to know the way to every network in the world. It only needs to know one router that does: the default gateway. When a packet is for a host outside the LAN, the host sends it to the default gateway. Linux keeps this information in its routing table. The `ip route show default` command prints only the default route:

```sh
ip route show default
```

```text
default via 10.0.2.2 dev enp0s1 proto dhcp src 10.0.2.15 metric 100
```

Read it from left to right. `default` means "every address that has no more specific route". `via 10.0.2.2` is the address of the default gateway. `dev enp0s1` is the interface the packets leave through. The name of the network card can differ on your playground, for example `enp0s2` or `ens3`. `proto dhcp` says that the host received this route automatically from the network when it started. The command only reads the routing table; it changes nothing.

> [!NOTE]
> On Fedora and RHEL, `ip route show default` works the same way. Some tools there, such as NetworkManager's `nmcli`, call the default gateway simply "gateway".

You now know that a LAN joins nearby hosts, that a WAN and the internet join networks, and that a router passes packets between networks. A host sends everything it cannot reach directly to its default gateway. The last idea of this module is what the two ends of a connection do.

## Common pitfalls

> [!WARNING]
> - The internet is not one network that someone owns. It is many independent networks that pass packets to each other.
> - A switch joins hosts inside one LAN. A router joins different networks. Home "routers" often contain both in one box.
> - The address of your playground's gateway (`10.0.2.2`) belongs to the virtual machine software on your computer, not to your home router.
