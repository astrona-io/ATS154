# The Four Layers

When a web page does not load, the cause can be anywhere: an unplugged cable, a wrong address, a server that does not listen, or a wrong request. Layers give you a way to sort these causes. Each layer does one job and relies on the layer below it. This page explains the four layers of the TCP/IP model.

## Why layers

Each layer has a clear contract with the layer below it: "deliver this data for me". It does not need to know how the lower layer does that. A program that fetches a web page does not care whether the packets travel over a cable or over Wi-Fi. The network card does not care whether the packets carry a web page or an email.

This split lets each layer change without breaking the others. It also lets you test one layer at a time when something fails.

## The TCP/IP model

The TCP/IP model has four layers. It is named after its two best known protocols, TCP and IP. A protocol is a set of rules that both sides of a conversation follow, such as the format of a message and the order of the steps.

![Diagram: the four layers of the TCP/IP model from application at the top to link at the bottom, with their jobs, example protocols and addresses](images/four-layers.svg)

From the bottom up:

1. **Link layer.** It moves data between two hosts on the same local network, over one cable or one radio link. Ethernet and Wi-Fi are link layer protocols. Hosts on this layer are found by their MAC address, the hardware address of a network interface, such as `52:54:00:12:34:56`.
2. **Internet layer.** It moves packets from the sending host to the receiving host, across as many networks and routers as needed. The main protocol is IP, the Internet Protocol. Hosts on this layer are found by their IP address, such as `10.0.2.15`. ICMP, the protocol that `ping` uses, belongs here too.
3. **Transport layer.** It delivers the data to the right program on the receiving host, found by its port number. TCP makes a reliable connection: it numbers the data, resends what is lost and puts it back in order. UDP sends single messages without a connection and without resending, which is faster but gives no guarantees.
4. **Application layer.** It holds the protocols that programs speak to each other. HTTP fetches web pages, DNS turns names into IP addresses, and SSH gives you a remote terminal.

Each layer uses only the layer directly below it. HTTP hands its request to TCP; TCP hands its data to IP; IP hands its packets to Ethernet.

## The OSI layer numbers

An older model, the OSI model, has seven layers. Nobody builds networks from it today, but its layer numbers are still used everywhere. The numbers you meet most often are these:

| OSI layer | Name | TCP/IP layer | Example |
| --- | --- | --- | --- |
| 2 | Data link | Link | Ethernet, MAC addresses, switches |
| 3 | Network | Internet | IP, IP addresses, routers |
| 4 | Transport | Transport | TCP, UDP, ports |
| 7 | Application | Application | HTTP, DNS, SSH |

The OSI model also has a physical layer 1 (the cable and the signals on it) and layers 5 and 6, which the TCP/IP model puts into the application layer. When someone says "a layer 4 problem", they mean a problem with TCP, UDP or ports.

> [!TIP]
> **Why this matters for Cloud Native:** Kubernetes and cloud providers describe their parts by layer. A layer 4 load balancer, such as a Kubernetes Service, forwards connections by IP address and port. A layer 7 proxy, such as an Ingress or Gateway controller, reads the HTTP request and routes by host name and path. Knowing the layer tells you what each part can see.

You now know the four layers and what each one does. The next page shows how the layers work together on one packet.

## Common pitfalls

> [!WARNING]
> - The TCP/IP model has four layers; the OSI model has seven. "Layer 3" and "layer 4" are OSI numbers, but they match the internet and transport layers of TCP/IP.
> - A MAC address belongs to the link layer and works only inside the local network. An IP address belongs to the internet layer and works across networks.
> - ICMP (used by `ping`) belongs to the internet layer, not to the transport layer. A working `ping` does not prove that a port is open.
