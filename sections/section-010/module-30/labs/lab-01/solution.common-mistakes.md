---
title: Common Mistakes
order: 2
summary: The mistakes that keep a check red in this lab, and how to fix each one.
---

# Common Mistakes

Each mistake below keeps one check red. The fix is always one or two commands.

## sensor0 stays DOWN

You ran `ip link set sensor0 up` without `sudo`, and the command printed `RTNETLINK answers: Operation not permitted`. Nothing changed. Run it again with `sudo`, then check the flags with `ip -br link show sensor0`.

## The MAC address check stays red

You may have copied the broadcast address `ff:ff:ff:ff:ff:ff` from the end of the `link/ether` line, or the MAC address of another interface. Print only `sensor0` and copy the value right after `link/ether`:

```sh
ip link show sensor0
```

## The IPv4 address check stays red

You may have copied the `inet6` address, which starts with `fe80:`, or the address of another interface. The IPv4 address is on the line that starts with `inet` and a space:

```sh
ip -4 addr show sensor0
```

`-4` shows IPv4 addresses only.

## The default check stays red

You wrote `sensor0` or `lo`. Neither leads out of the VM. Read the interface after `dev` in `ip route show default` and write that name.

## A line has the wrong form

Each line needs the key, an equals sign and the value, such as `default=enp0s1`, with no quotes. Lines in another form are ignored. Print the file with `cat report.txt` and fix it with `nano report.txt`.
