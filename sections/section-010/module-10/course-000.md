# What A Network Is

Two computers that cannot exchange data are two separate islands. A network joins them, so that a program on one computer can send data to a program on another. Every web page, every chat message and every container image you download crosses a network on its way to you.

This module explains the basic words of networking before you look at any settings. You meet the hosts that send and receive data, the packets that carry it, the different sizes of network from a home LAN to the internet, and the two roles that almost every connection has: client and server.

## What you will learn

After this module, you can:

- explain what a host, an interface and a packet are;
- tell a LAN, a WAN and the internet apart, and say what a router does between them;
- describe what a client and a server do, and send a request to a server with `curl`.

## How the module is laid out

You start with **Hosts And Packets**, which shows how data travels as small packets between hosts. **LAN, WAN And The Internet** explains the sizes of network and the routers that join them. **Clients And Servers** shows the two roles in a connection, with a small web server on your playground.

This module has no graded lab. A knowledge check at the end tests the ideas, and the next modules turn them into commands.

## Before you start

You need a terminal and the Linux basics: `cd`, `ls`, `cat` and `nano`. The commands on these pages only look at the network; they change nothing.

## Your playground

Your playground is a small Ubuntu 24.04 virtual machine with the usual network tools installed. It also runs a small web server, `bridge-web`, that answers on the address `127.0.0.1` and port `8080`. You use it to send your first packets and your first request to a server.

Start your playground now and keep it running while you read:

<!-- astrona:playground -->
