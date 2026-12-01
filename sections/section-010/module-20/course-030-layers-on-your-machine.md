# Layers On Your Machine

Layers are easy to draw and easy to forget. They become useful when you know which tool shows which layer, because then you can check a broken connection one layer at a time. This page walks up the four layers on your playground, one tool per layer, and ends by watching all of them at once.

## The link layer: `ip link`

The `ip` command from the `iproute2` package shows and changes the network settings of a Linux host. `ip link` lists the interfaces and their link layer state. The `-br` option prints one short line per interface:

```sh
ip -br link
```

```text
lo               UNKNOWN        00:00:00:00:00:00 <LOOPBACK,UP,LOWER_UP>
enp0s1           UP             52:54:00:12:34:56 <BROADCAST,MULTICAST,UP,LOWER_UP>
```

Each line shows the interface name, its state, its MAC address and its flags. `enp0s1` is the network card of the playground; the name and the MAC address can differ on your machine. The next module explains these columns in detail.

## The internet layer: `ip addr`

`ip addr` lists the IP addresses of each interface:

```sh
ip -br addr
```

```text
lo               UNKNOWN        127.0.0.1/8 ::1/128
enp0s1           UP             10.0.2.15/24 metric 100 fe80::5054:ff:fe12:3456/64
```

The loopback interface has `127.0.0.1`, and the network card has `10.0.2.15`. The number after the slash is the prefix length, which says how large the local network is, and the addresses with colons are IPv6 addresses. This page only needs that IP addresses live on interfaces, one layer above the MAC addresses.

## The transport layer: `ss`

`ss` lists sockets, the end points that programs open on the transport layer. You used it in the previous module:

```sh
ss -tln
```

```text
State  Recv-Q Send-Q Local Address:Port Peer Address:PortProcess
LISTEN 0      5          127.0.0.1:8080      0.0.0.0:*
```

This output was shortened to the line of the web server. The `Local Address:Port` column joins two layers: the IP address of the internet layer and the port of the transport layer.

## The application layer: `curl -v`

`curl` speaks HTTP, an application layer protocol. The `-v` option (verbose) also prints the request it sends and the headers of the response:

```sh
curl -v http://127.0.0.1:8080/
```

```text
*   Trying 127.0.0.1:8080...
* Connected to 127.0.0.1 (127.0.0.1) port 8080
> GET / HTTP/1.1
> Host: 127.0.0.1:8080
> User-Agent: curl/8.5.0
> Accept: */*
>
* HTTP 1.0, assume close after body
< HTTP/1.0 200 OK
< Server: SimpleHTTP/0.6 Python/3.12.3
< Date: Tue, 01 Dec 2026 12:02:29 GMT
< Content-type: text/html
< Content-Length: 34
< Last-Modified: Tue, 01 Dec 2026 11:54:13 GMT
<
Bridge status: all systems normal
* Closing connection
```

Lines with `*` are notes from `curl` itself. `Trying` and `Connected` are the transport layer: `curl` opened a TCP connection to port 8080. Lines with `>` are the HTTP request that `curl` sent, and lines with `<` are the response headers of the server. The dates differ on your playground, and when the output does not go to a terminal, `curl` adds one more line, `{ [34 bytes data]`, before the page. The last course of this track reads this output in detail.

## All layers at once: `tcpdump`

`tcpdump` captures the packets that pass an interface and prints the headers of each one. It needs `sudo`, because it sees the traffic of every program on the host. Start it in one terminal. `-i lo` watches the loopback interface, `-n` prints numbers instead of names, `-c 6` stops after six packets, and `tcp port 8080` keeps only the packets of the web server:

```sh
sudo tcpdump -i lo -n -c 6 tcp port 8080
```

Then open a second terminal to the playground and run `curl -s http://127.0.0.1:8080/`. The first terminal prints:

```text
tcpdump: verbose output suppressed, use -v[v]... for full protocol decode
listening on lo, link-type EN10MB (Ethernet), snapshot length 262144 bytes
12:02:29.111188 IP 127.0.0.1.51960 > 127.0.0.1.8080: Flags [S], seq 366140047, win 65495, options [...], length 0
12:02:29.111199 IP 127.0.0.1.8080 > 127.0.0.1.51960: Flags [S.], seq 230629462, ack 366140048, win 65483, options [...], length 0
12:02:29.111216 IP 127.0.0.1.51960 > 127.0.0.1.8080: Flags [.], ack 1, win 64, options [...], length 0
12:02:29.111283 IP 127.0.0.1.51960 > 127.0.0.1.8080: Flags [P.], seq 1:78, ack 1, win 64, options [...], length 77: HTTP: GET / HTTP/1.1
12:02:29.111285 IP 127.0.0.1.8080 > 127.0.0.1.51960: Flags [.], ack 78, win 64, options [...], length 0
12:02:29.115495 IP 127.0.0.1.8080 > 127.0.0.1.51960: Flags [P.], seq 1:186, ack 78, win 64, options [...], length 185: HTTP: HTTP/1.0 200 OK
6 packets captured
24 packets received by filter
0 packets dropped by kernel
```

This output was shortened: the long `options [...]` part of each line is left out. The times, the client port (`51960`) and the sequence numbers differ on every run. Read one line from left to right and you walk up the layers:

- `link-type EN10MB (Ethernet)` in the second line: the link layer.
- `IP 127.0.0.1.51960 > 127.0.0.1.8080`: the internet layer gives the IP addresses; the number after the last dot is the port of the transport layer.
- `Flags [S]`, `seq`, `ack`: TCP control values of the transport layer. The first three packets set up the connection before any data moves.
- `HTTP: GET / HTTP/1.1`: the application data inside the fourth packet.

`tcpdump` only watches; it changes nothing. Stop it early with Ctrl+C if it is still waiting.

> [!NOTE]
> On Fedora and RHEL, `ip`, `ss`, `curl` and `tcpdump` work the same way. `tcpdump` is not installed by default there; install it with `sudo dnf install tcpdump`.

You now know a tool for each layer: `ip link` for the link layer, `ip addr` for the internet layer, `ss` for the transport layer and `curl` for the application layer, with `tcpdump` to see them together. When a connection breaks, you can check them one by one, from the bottom up.

## Common pitfalls

> [!WARNING]
> - `tcpdump` without `sudo` fails with a permission error, because capturing packets needs administrator rights.
> - `tcpdump` on the wrong interface prints nothing. Traffic to `127.0.0.1` passes `lo`, not the network card.
> - In `tcpdump` output, the last number of `127.0.0.1.8080` is the port, not a fifth part of the IP address.
