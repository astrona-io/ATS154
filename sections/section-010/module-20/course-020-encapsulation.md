# Encapsulation

The layers are not just a way to sort ideas. They are real bytes in every packet. Each layer adds its own header in front of the data it receives from the layer above. This page shows how a request is wrapped on the way out and unwrapped on the way in, and how to label each part of a packet.

## Wrapping on the way out

Take the request that `curl` sends to the web server of your playground: `GET / HTTP/1.1`. On the sending host, the request goes down the layers, and each layer wraps it:

1. The application layer writes the HTTP request: a few lines of text.
2. The transport layer puts a TCP header in front of it. The TCP header holds the source port and the destination port, here `8080`, plus the sequence numbers that keep the data in order.
3. The internet layer puts an IP header in front of that. The IP header holds the source IP address and the destination IP address, plus a counter called TTL (time to live) that each router lowers by one, so that a lost packet cannot travel forever.
4. The link layer puts an Ethernet header in front, with the source and destination MAC addresses, and an Ethernet trailer at the end with a checksum that detects damaged bits.

This wrapping is called encapsulation. The result is one frame, the name for the unit of the link layer, that goes onto the cable.

![Diagram: an Ethernet frame with, from left to right, the Ethernet header with MAC addresses, the IP header with IP addresses, the TCP header with ports, the HTTP data GET / HTTP/1.1, and the Ethernet trailer](images/encapsulation.svg)

## Unwrapping on the way in

The receiving host does the same in reverse. The link layer checks the trailer, reads the Ethernet header and removes it. The internet layer reads the IP header: is this packet for one of my addresses? The transport layer reads the TCP header and hands the data to the program that listens on port `8080`. The web server finally sees only the HTTP request.

A router in between looks only at the lower layers. It removes the Ethernet header, reads the IP header to pick the next hop, lowers the TTL, and wraps the packet in a new Ethernet header for the next network. It never needs to read the TCP header or the HTTP request.

## Names for each unit

Each layer has its own name for the unit it handles. You meet these names in tool output and in documentation:

| Layer | Name of the unit | Header holds |
| --- | --- | --- |
| Application | message, request, response | the request, such as `GET /` |
| Transport | segment (TCP) or datagram (UDP) | source and destination port |
| Internet | packet | source and destination IP address, TTL |
| Link | frame | source and destination MAC address |

In everyday talk, people say "packet" for all of them. That is fine, as long as you know which header you mean.

## Labelling a packet

To label a packet, read it from the outside in. The outermost header belongs to the lowest layer. Ask what each header holds:

- MAC addresses: the Ethernet header, link layer.
- IP addresses and a TTL: the IP header, internet layer.
- Ports and sequence numbers: the TCP header (or the shorter UDP header), transport layer.
- Readable text such as `GET /` or `Host:`: the application data.

The knowledge check at the end of this module asks you to label packets this way.

> [!TIP]
> **Why this matters for cloud native:** container networks add one more layer of wrapping. An overlay network, such as VXLAN in many Kubernetes networks, puts a whole frame from one pod inside a UDP packet between two nodes. The extra headers make each packet bigger, which is why overlay networks often lower the largest packet size (the MTU) on pod interfaces.

You now know that each layer adds a header, and that the receiver removes them in reverse order. The next page shows these layers with real tools on your playground.

## Common pitfalls

> [!WARNING]
> - The outermost header belongs to the lowest layer. The Ethernet header comes first on the cable, the application data last.
> - A router replaces the Ethernet header at each hop but keeps the IP addresses. MAC addresses change on the way; IP addresses do not, unless a NAT router rewrites them on purpose.
> - Ports live in the TCP or UDP header, not in the IP header.
