# How Networks Work

Every time you open a web page, send a message or start a container, data travels from one computer to another. Before you can find out why a connection fails, you need a clear picture of how that journey works. This section gives you that picture. It is the base for everything else in the Networking Fundamentals track.

The section starts with the basic words. You learn what a host and a packet are, how a local network (LAN) differs from a wide area network (WAN) and the internet, and how a client and a server talk to each other.

Next, you learn the layers that every packet passes through. The TCP/IP model splits the work of a network into four layers: link, internet, transport and application. Each layer does one job and adds its own header to the data. Once you know the layers, you can say which part of the system a problem belongs to.

Last, you look at your own machine. A Linux host has network interfaces, and each interface has a hardware address and one or more IP addresses. You list them with `ip link` and `ip addr`, bring an interface up and down, and find the interface that leads out of the host.

## What you will learn

When you finish this section, you will be able to:

- Explain what a host, a packet, a LAN, a WAN and the internet are.
- Describe the roles of a client and a server, and test a server with `curl`.
- Name the four layers of the TCP/IP model and say what each layer does.
- Explain encapsulation: how each layer wraps the data of the layer above it.
- List the interfaces of a Linux host with `ip link` and `ip addr`, and bring an interface up or down.
- Tell a MAC address from an IP address, and find the interface of the default route.
