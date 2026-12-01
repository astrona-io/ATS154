# Prerequisites

Use astrona and a terminal. Every command runs in a shell on the lab VM (virtual machine), not on your own computer.

Open a shell on the lab VM and move into the lab folder:

```sh
astrona ssh astro-ats-154-lab-010-03-01
cd ~/report-154-010-03-01
```

You are logged in as the `student` user, who can use `sudo`. The VM runs Ubuntu 24.04 with iproute2 6.1.0. The editor `nano` is installed. Never switch off the network card of the VM (the interface of the default route), because your SSH session runs through it.
