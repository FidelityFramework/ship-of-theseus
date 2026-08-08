#!/usr/bin/env python3
"""Run a program on a pty and feed each stdin line only after output pauses,
so the transcript shows the interaction as a user would see it:

    Enter your name: Houston
    Hello, Houston!

Plain piping shows no echoed input (the tty driver echoes typing, and a pipe
is not a tty). Feeding the pty up front echoes the input before the prompt.
This driver waits for the program to go quiet (the prompt is up), then sends
the next line, which is what a human does.

Usage: interact.py <input-file> <program> [args...]
"""
import os
import pty
import select
import sys
import time

def main():
    input_file, argv = sys.argv[1], sys.argv[2:]
    with open(input_file, "rb") as f:
        lines = [l if l.endswith(b"\n") else l + b"\n" for l in f.readlines()]

    pid, master = pty.fork()
    if pid == 0:
        os.execvp(argv[0], argv)

    quiet_since = time.monotonic()
    while True:
        ready, _, _ = select.select([master], [], [], 0.05)
        if ready:
            try:
                chunk = os.read(master, 4096)
            except OSError:
                break
            if not chunk:
                break
            os.write(1, chunk)
            quiet_since = time.monotonic()
        elif lines and time.monotonic() - quiet_since > 0.15:
            os.write(master, lines.pop(0))
            quiet_since = time.monotonic()

    _, status = os.waitpid(pid, 0)
    sys.exit(os.waitstatus_to_exitcode(status))

if __name__ == "__main__":
    main()
