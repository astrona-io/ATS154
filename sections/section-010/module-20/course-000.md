# Layers, Simplified

A network has many jobs at once. It must move bits over a cable or a radio link, find the right host among millions, deliver data to the right program, and carry the request of that program in a form the other side understands. No single protocol does all of this. The work is split into layers, and each layer does one job.

This module explains the four layers of the TCP/IP model, the model the internet is built on. You learn what each layer does, which protocols belong to it, and how each layer wraps the data of the layer above it. Then you watch the layers on your playground while `curl` fetches a page.

## What you will learn

After this module, you can:

- name the four layers of the TCP/IP model and say what each layer does;
- place common protocols, such as Ethernet, IP, TCP, UDP, HTTP and DNS, in their layer;
- explain encapsulation and label the headers of a packet;
- match the layer numbers of the OSI model, such as layer 4 and layer 7, to the TCP/IP layers;
- point to the layer that each tool on the playground shows.

## How the module is laid out

You start with **The Four Layers**, which explains what each layer of the TCP/IP model does. **Encapsulation** shows how the layers wrap the data, header after header, and how to label each header of a packet. **Layers On Your Machine** shows each layer with a real tool on your playground.

This module has no graded lab. A knowledge check at the end asks you to place protocols in layers and to label the parts of a packet.

## Before you start

You should know the words host, packet, client and server from the module What A Network Is. The commands in this module only read the state of the network; one of them, `tcpdump`, needs `sudo` because it watches the packets of every program on the host.

## Your playground

Your playground is a small Ubuntu 24.04 virtual machine. It runs the same web server, `bridge-web`, as in the previous module: it listens on `127.0.0.1` and port `8080`. The `tcpdump` packet capture tool is installed.

Start your playground now and keep it running while you read:

<!-- astrona:playground -->
