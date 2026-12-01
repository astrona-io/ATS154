# Your Machine On The Network

So far you looked at networks from the outside. This module looks at your own host: which network interfaces it has, whether each one is up, and which addresses it uses. These are the first facts to check when a host cannot reach anything, and the first facts a support ticket asks for.

You use one command for all of it: `ip`, from the `iproute2` package that every Linux distribution ships. You read its output, bring an interface up and down, and tell the hardware address of an interface from its IP address.

## What you will learn

After this module, you can:

- list the interfaces of a Linux host with `ip link` and read their state and flags;
- bring an interface up and down with `sudo ip link set`;
- read the MAC address and the IP addresses of an interface with `ip addr`;
- explain why a host needs both a MAC address and an IP address;
- find the interface that the default route leaves through.

## How the module is laid out

You start with **Interfaces And Link State**, which reads `ip link` and brings an interface up and down. **MAC And IP Addresses** reads `ip addr`, explains the two kinds of address, and finds the interface of the default route. A graded lab follows: you bring up an interface and report its addresses.

## Before you start

You should know the four layers from the module Layers, Simplified: a MAC address belongs to the link layer and an IP address to the internet layer. Reading commands need no special rights; changing an interface needs `sudo`.

## Your playground

Your playground is a small Ubuntu 24.04 virtual machine. Besides its network card, it has two practice interfaces. A practice interface is a dummy interface: a virtual interface that exists only in software and is not joined to any network, so you can change it without losing your connection. `lab0` is up and has an IP address. `lab1` is down and has no IP address.

Start your playground now and keep it running while you read:

<!-- astrona:playground -->
