# Your Machine On The Network Playground

Author README for the ungraded playground. The guide is in `docs/overview.md`.

The playground runs one QEMU VM from the `24.04-cks` image of
[qcow2-base-image](https://github.com/astrona-io/qcow2-base-image). The image
reference is set once, in `config.yaml`. `bootstrap/setup.sh` runs inside the
VM as the `astrona` user; the helper functions of
`scripts/ci/lab-files/vm-helpers.sh` are inlined, because astrona copies only
this file into the VM.

The setup adds two dummy interfaces with fixed MAC addresses, so the outputs
match the module pages: `lab0` (`02:00:00:00:01:54`, `192.168.154.10/24`,
switched on) and `lab1` (`02:00:00:00:02:54`, no IP address, switched off).
It uses iproute2 6.1.0 from the image and fails the start when either
interface is not as the pages show. The interfaces do not survive a reboot.

The learner logs in as `student` with `astrona ssh astro-ats-154-playground-010-03`.
`validate.sh` only checks the example state; the playground grades nothing.

Not run end to end yet: the outputs on the pages were captured with the same
tool versions in an Ubuntu 24.04 container, in a network namespace built like
the VM.
