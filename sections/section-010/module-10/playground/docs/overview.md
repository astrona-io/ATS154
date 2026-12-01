# Guided Practice: Hosts, Packets And A Web Server

This is a playground, not a lab. Nothing is graded. Use it to follow the commands on the module pages and to send your first packets and requests.

## Starting state

The virtual machine runs Ubuntu 24.04 with the usual network tools. You are logged in as the user `student`. A small web server, `bridge-web`, listens on the address `127.0.0.1` and the port `8080`. It answers every request with one line of text.

## Suggested exercises

1. Send three test packets to the loopback address with `ping -c 3 127.0.0.1` and read the summary line.
2. Print the default route with `ip route show default` and find the address of the default gateway and the name of the network card.
3. List the listening servers with `ss -tln` and find the line for port `8080`.
4. Send a request to the web server with `curl http://127.0.0.1:8080/`.
5. Send the same request without the port, `curl http://127.0.0.1/`, and read the error.

Nothing you do here can break a lab. If you want a fresh start, end the playground and start it again.
