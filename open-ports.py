#!/usr/bin/env python3
"""Which of the usual database and admin ports answer a TCP connection.

A connect check only: it never sends a login or an exploit. Web version:
https://coresec.io/tools/server-open-ports

usage: ./open-ports.py host
"""
import socket
import sys

PORTS = {
    22: "SSH",
    2375: "Docker API",
    3306: "MySQL",
    5432: "PostgreSQL",
    6379: "Redis",
    9200: "Elasticsearch",
    11211: "Memcached",
    27017: "MongoDB",
}


def main() -> int:
    if len(sys.argv) != 2:
        print(__doc__.strip())
        return 2
    host = sys.argv[1]
    for port, label in sorted(PORTS.items()):
        sock = socket.socket()
        sock.settimeout(3)
        try:
            sock.connect((host, port))
            print(f"open      {port:>5}  {label}")
        except OSError:
            print(f"no answer {port:>5}  {label}")
        finally:
            sock.close()
    print("\nOnly scan hosts you own or are authorized to test.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
