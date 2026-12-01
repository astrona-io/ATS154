# Bring Up An Interface And Report Its Addresses — Solution

You solve this lab with `ip link`, `ip addr`, `ip route` and a text editor. Keep `astrona submit --watch` running in a second terminal: it grades the lab again and again while you work and records nothing. Each check passes as you finish its task.

The MAC address and the IPv4 address of `sensor0` are different in every attempt. This walkthrough shows the values `02:00:3a:91:7c:e4` and `192.168.154.87`; use the values your VM prints.

## Step 1: look at the starting state

Move into the work folder and list the interfaces:

```sh
cd ~/report-154-010-03-01
ip -br link
```

```text
lo               UNKNOWN        00:00:00:00:00:00 <LOOPBACK,UP,LOWER_UP>
enp0s1           UP             52:54:00:12:34:56 <BROADCAST,MULTICAST,UP,LOWER_UP>
sensor0          DOWN           02:00:3a:91:7c:e4 <BROADCAST,NOARP>
```

`sensor0` is `DOWN`, and its flags have no `UP`. The name of the network card can differ on your VM.

## Step 2: switch on the interface (check `link-state`)

Changing an interface needs `sudo`:

```sh
sudo ip link set sensor0 up
ip -br link show sensor0
```

```text
sensor0          UNKNOWN        02:00:3a:91:7c:e4 <BROADCAST,NOARP,UP,LOWER_UP>
```

`sensor0` is a dummy interface, so its state shows `UNKNOWN` when it is on. The flags `UP,LOWER_UP` show that it works.

## Step 3: read the addresses of sensor0

Print the long form for `sensor0`:

```sh
ip addr show sensor0
```

```text
3: sensor0: <BROADCAST,NOARP,UP,LOWER_UP> mtu 1500 qdisc noqueue state UNKNOWN group default qlen 1000
    link/ether 02:00:3a:91:7c:e4 brd ff:ff:ff:ff:ff:ff
    inet 192.168.154.87/24 scope global sensor0
       valid_lft forever preferred_lft forever
    inet6 fe80::3aff:fe91:7ce4/64 scope link
       valid_lft forever preferred_lft forever
```

The MAC address follows `link/ether`: `02:00:3a:91:7c:e4`. The IPv4 address follows `inet`: `192.168.154.87`, without the `/24`.

## Step 4: find the default interface

```sh
ip route show default
```

```text
default via 10.0.2.2 dev enp0s1 proto dhcp src 10.0.2.15 metric 100
```

The interface follows `dev`: here `enp0s1`.

## Step 5: write the report (checks `mac-report`, `address-report` and `default-interface`)

Open `report.txt` in `nano` with `nano report.txt` and add these lines, with your own values:

```text
mac=02:00:3a:91:7c:e4
ipv4=192.168.154.87
default=enp0s1
```

Save with Ctrl+O and Enter, and leave `nano` with Ctrl+X. Print the file to check it:

```sh
cat report.txt
```

## Step 6: submit

When `astrona submit --watch` shows every check passing, stop it with Ctrl+C and run `astrona submit`. This grades the lab for real, ends the attempt and removes the lab.

To undo step 2, switch the interface off again with `sudo ip link set sensor0 down`.

## Common pitfalls

> [!WARNING]
> - Without `sudo`, `ip link set` fails with `RTNETLINK answers: Operation not permitted`, and `sensor0` stays off.
> - The `brd ff:ff:ff:ff:ff:ff` value is the broadcast address, not the MAC address of `sensor0`.
> - Do not copy the values of this walkthrough. Your `sensor0` has its own MAC address and IPv4 address.
