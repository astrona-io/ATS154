---
title: Why Each Step Works
order: 1
summary: What each command of the solution reads or changes, and what the checks compare.
---

# Why Each Step Works

This page explains what each command of the solution does and what each check compares. Read it after you finished the lab, or when a check stays red and you want to know why.

## Switching the interface on

`sudo ip link set sensor0 up` asks the kernel to switch the interface on. The kernel sets the `UP` flag. A dummy interface has no cable, so it reports `LOWER_UP` at once and its state as `UNKNOWN`. The `link-state` check reads the flags of `sensor0` with `ip -j link show` and passes when they include `UP`. The change lasts until the VM restarts.

## Reading the two addresses

The MAC address belongs to the link layer, so `ip link` and `ip addr` print it on the `link/ether` line. The IPv4 address belongs to the internet layer, so only `ip addr` prints it, on the `inet` line. The `/24` after the address is the prefix length, which describes the local network, not the address of the host. The checks `mac-report` and `address-report` read the same values from `ip -j` and compare them with your `mac=` and `ipv4=` lines. The MAC address is compared without regard to upper or lower case.

`sensor0` also gets an `inet6` address that starts with `fe80:` when it is switched on. That is a link-local IPv6 address that Linux creates by itself; it is not the IPv4 address the task asks for.

## Finding the default interface

The default route is the route for every address that no other route covers. `ip route show default` prints it, and the word after `dev` is the interface the packets leave through. The `default-interface` check reads the same route with `ip -j route show default` and compares its `dev` field with your `default=` line. `sensor0` is not the default interface: it has no route to other networks.

## Why the values change

The lab gives `sensor0` a new MAC address and a new IPv4 address in every attempt. A report copied from another attempt or from this walkthrough fails, because the checks compare it with the interface on your VM.
