# Summary

The work of a network is split into layers, and each layer does one job using only the layer below it. The TCP/IP model has four layers. The link layer delivers frames on the local network, with Ethernet or Wi-Fi and MAC addresses. The internet layer delivers packets to the right host across networks, with IP and IP addresses; ICMP, used by `ping`, belongs here too. The transport layer delivers data to the right program by port, with TCP (reliable connections) or UDP (single messages). The application layer holds the protocols that programs speak, such as HTTP, DNS and SSH.

The OSI model has seven layers, and its numbers are still in daily use: layer 2 is the link layer, layer 3 the internet layer, layer 4 the transport layer and layer 7 the application layer.

On the way out, each layer puts its own header in front of the data from the layer above: this is encapsulation. A frame on the cable holds an Ethernet header, an IP header, a TCP or UDP header, the application data and an Ethernet trailer. The receiver removes the headers in reverse order. A router reads only up to the IP header and replaces the Ethernet header at each hop.

Each layer has a tool: `ip link` for the link layer, `ip addr` for the internet layer, `ss` for the transport layer and `curl -v` for the application layer. `sudo tcpdump` shows the headers of each packet, from the IP addresses and ports to the application data.

Key facts to remember:

- Link: MAC address, frame. Internet: IP address, packet. Transport: port, segment. Application: the request.
- Layer 3 means IP; layer 4 means TCP and UDP; layer 7 means the application protocol.
- The outermost header belongs to the lowest layer.
- MAC addresses change at each router; IP addresses stay the same end to end, unless a NAT (Network Address Translation) router rewrites them.

<!-- astrona:playground:destroy -->
