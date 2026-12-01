# Hosts And Packets

A file you download can be many megabytes long, but a network never sends it in one piece. If it did, one big transfer would block every other user of the cable until it finished, and one damaged bit would force the whole file to travel again. This page shows how networks solve this, and introduces the first words you need: host, interface and packet.

## Hosts and interfaces

A host is any computer that is connected to a network: a laptop, a phone, a server in a data centre, or a virtual machine such as your playground. A network is a set of hosts that are joined so that they can send data to each other.

A host connects to a network through an interface. An interface is a network connection that the operating system can send data through. It can be a real network card with a cable, a Wi-Fi card, or a virtual card that exists only in software. Your playground is a virtual machine, so its network card is virtual too, but Linux treats it the same way.

Every host also has one special interface named `lo`, the loopback interface. The loopback interface sends data back to the same host. It never leaves the machine, so it works even when no cable is plugged in. Its address is `127.0.0.1`, and the name `localhost` points to it.

## Packets

A packet is one small block of data that travels across a network on its own. The sending host splits a large piece of data into many packets. Each packet carries a header and a payload. The header holds the addresses of the sender and the receiver, plus a few control values. The payload is the piece of real data.

![Diagram: a file split into numbered packets that travel from host bridge to host scout, each with a header holding the from and to addresses](images/packets.svg)

The drawing shows a file that travels from the host `bridge` to the host `scout`. The network moves each packet separately, so packets from other hosts can use the same cable in between. The receiving host puts the payloads back together in the right order. When one packet is damaged or lost, only that packet needs to travel again.

## Send your first packets

The `ping` command sends a small test packet to a host and waits for the answer. It shows whether the other host can be reached and how long the round trip took. Open the terminal of your playground and send three packets to the loopback address. The `-c 3` option stops `ping` after three packets:

```sh
ping -c 3 127.0.0.1
```

```text
PING 127.0.0.1 (127.0.0.1) 56(84) bytes of data.
64 bytes from 127.0.0.1: icmp_seq=1 ttl=64 time=0.048 ms
64 bytes from 127.0.0.1: icmp_seq=2 ttl=64 time=0.030 ms
64 bytes from 127.0.0.1: icmp_seq=3 ttl=64 time=0.024 ms

--- 127.0.0.1 ping statistics ---
3 packets transmitted, 3 received, 0% packet loss, time 2030ms
rtt min/avg/max/mdev = 0.024/0.034/0.048/0.010 ms
```

Each line in the middle is one answer packet. `icmp_seq` is the number of the packet, so you can see that none is missing. `time` is the round-trip time in milliseconds: how long the packet took to go out and come back. Your times will differ, because they depend on the machine. The summary line says that 3 packets went out and 3 came back, with 0% packet loss.

Without `-c`, `ping` keeps sending one packet per second until you stop it with Ctrl+C. The command only sends test packets; it changes no settings, so there is nothing to undo.

> [!NOTE]
> On Fedora and RHEL, `ping` comes from the same `iputils` package and prints the same lines.

You now know that a network joins hosts through their interfaces, and that it carries data as many small packets, each with the sender and receiver in its header. The next question is how far a packet can travel, and what joins one network to another.

## Common pitfalls

> [!WARNING]
> - A reply from `127.0.0.1` proves only that the host can talk to itself. The loopback interface never sends a packet onto the network.
> - `ping` without `-c` does not stop on its own. Press Ctrl+C to end it.
> - Some hosts and firewalls drop `ping` packets on purpose. No answer to `ping` does not always mean the host is down.
