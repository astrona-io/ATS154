# Guided Practice: One Tool Per Layer

This is a playground, not a lab. Nothing is graded. Use it to follow the commands on the module pages and to watch the layers of a real request.

## Starting state

The virtual machine runs Ubuntu 24.04 with the usual network tools, including `tcpdump`. You are logged in as the user `student`, who can use `sudo`. A small web server, `bridge-web`, listens on the address `127.0.0.1` and the port `8080`.

## Suggested exercises

1. Show the link layer with `ip -br link` and find the MAC address of the network card.
2. Show the internet layer with `ip -br addr` and find the IP address of the network card and of `lo`.
3. Show the transport layer with `ss -tln` and find the listening port of the web server.
4. Show the application layer with `curl -v http://127.0.0.1:8080/` and tell the request lines (`>`) from the response lines (`<`).
5. Run `sudo tcpdump -i lo -n -c 6 tcp port 8080` in one terminal and `curl -s http://127.0.0.1:8080/` in a second one, then find the IP addresses, the ports and the HTTP request in the captured lines.

Nothing you do here can break a lab. If you want a fresh start, end the playground and start it again.
