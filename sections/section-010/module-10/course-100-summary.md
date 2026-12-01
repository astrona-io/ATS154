# Summary

A network is a set of hosts that are joined so that they can send data to each other. A host is any computer on a network, and it connects through interfaces. Every host has the loopback interface `lo` with the address `127.0.0.1`, which sends data back to the same host.

Networks carry data as packets. Each packet has a header with the addresses of the sender and the receiver, and a payload with a piece of the data. `ping` sends test packets and reports how many came back and how long the round trip took.

A LAN joins the hosts of one place, through a switch or Wi-Fi. A WAN joins networks that are far apart, and the internet is many independent networks that pass packets to each other. A router joins networks and passes packets between them. A host sends every packet it cannot deliver directly to its default gateway, which `ip route show default` prints.

A server is a program that listens on an address and a port and answers requests. A client starts the conversation and sends a request. `ss -tln` lists the listening TCP servers of a host, and `curl` sends a request to a web server.

Key facts to remember:

- Host: any computer on a network. Interface: its connection to the network.
- Packet: header with the sender and the receiver, plus a payload.
- Router: joins networks. Default gateway: the router a host sends everything else to.
- Server: listens on an address and a port. Client: sends the request.

<!-- astrona:playground:destroy -->
