# Clients And Servers

Packets need a reason to travel. Almost every connection on a network exists because one program asks another program for something: a web page, a file, the answer to a question. This page names the two roles in that exchange, client and server, and shows them on your playground.

## Two roles

A server is a program that waits for requests and answers them. A web server waits for requests for web pages; a database server waits for queries. A server runs all the time, so that it is ready when a request arrives.

A client is a program that starts the conversation. It sends a request to a server and waits for the response. Your web browser is a client; so is the `curl` command you use below.

![Diagram: a client sends a request to a server listening on 127.0.0.1 port 8080, and the server sends a response back](images/client-server.svg)

The words name roles, not machines. The same computer can run a web server and, a second later, act as a client of another server. Your playground does both: it runs a small web server, and you use `curl` on the same machine as the client.

## Address and port

A client must say where the server is. The IP address names the host. A host can run many servers at once, so the client also names a port: a number from 1 to 65535 that picks one program on that host. A server listens on a port, which means it asks the operating system to hand over every request that arrives for that port.

The web server of your playground, `bridge-web`, listens on the address `127.0.0.1` and the port `8080`. The `ss` command lists the sockets of the host. A socket is the end point of a connection that a program opens. The `-t` option shows TCP sockets, `-l` only the listening ones, and `-n` prints numbers instead of names:

```sh
ss -tln
```

```text
State  Recv-Q Send-Q Local Address:Port Peer Address:PortProcess
LISTEN 0      5          127.0.0.1:8080      0.0.0.0:*
```

This output was shortened to the line of the web server. Your playground also lists other servers, such as the SSH server on port 22 that you logged in through. The line says: something is listening on `127.0.0.1:8080`. Port 8080 is a common choice for a test web server. A port is a number that names one service on a host.

## Send a request

The `curl` command is a client for web servers and many other servers. Give it an address, and it sends a request and prints the response:

```sh
curl http://127.0.0.1:8080/
```

```text
Bridge status: all systems normal
```

The text is the response of the server: the content of a small page. The address has three parts. `http://` says which protocol to speak, `127.0.0.1` names the host, and `:8080` names the port. Without the port, `curl` uses port 80, the usual port for web servers, and nothing listens there on your playground:

```sh
curl http://127.0.0.1/
```

```text
curl: (7) Failed to connect to 127.0.0.1 port 80 after 0 ms: Couldn't connect to server
```

The error says that the host answered, but no server listens on that port. Both commands only read; they change nothing on the host.

> [!NOTE]
> On Fedora and RHEL, `curl` and `ss` are installed by default and print the same output. The package that provides `ss` is called `iproute` there.

> [!TIP]
> **Why this matters for cloud native:** a container or a Kubernetes pod is usually a server that listens on a port, and other pods are its clients. When an application "does not answer", the first questions are always the same: is the server listening, on which address, and on which port?

You now know the basic picture: hosts joined by networks, data in packets, and two programs in the roles of client and server, found by address and port. The next module explains what happens to a request on its way through the layers of the network.

## Common pitfalls

> [!WARNING]
> - Client and server are roles of programs, not kinds of computers. One machine can be both.
> - A request needs the right port as well as the right address. "Couldn't connect to server" often means that nothing listens on that port.
> - A server that listens on `127.0.0.1` accepts requests only from the same host. Other hosts cannot reach it.
