PORT SENTRY

OVERVIEW

Port Sentry is a lightweight, host-based port baseline and
diffing utility designed for defenders, incident responders,
and Sys Admins who need immediate visibility into network
surface changes on a Linux system.

It focuses on one simple but high-signal question:

    "What network ports and sockets changed?"

Port Sentry avoids agents, daemons, databases, and external
dependencies. It is intentionally simple, local, and surgical.

FEATURES

- Create immutable port baselines using `ss`.
- Capture ALL sockets (TCP/UDP, listening and established).
- Compare any two baselines by file path.
- Highlight added and removed ports.
- Color-coded, human-readable table output.
- Process and PID attribution.
- Case-based interactive menu.
- Designed for incident response and forensics.

REQUIREMENTS

- Linux system
- Bash
- iproute2 (`ss`)
- coreutils (`sort`, `comm`, `awk`).
- root privileges recommended.
  (required for process attribution and immutability)

USAGE

Make the script executable: chmod +x portsentry.sh

Run the script: sudo ./portsentry.sh

You will be prompted with two options:

1) Create immutable port baseline.
2) Compare two baseline files.

OPTION 1: CREATE BASELINE

Creates a timestamped baseline file in the CURRENT WORKING
DIRECTORY containing all sockets observed by `ss`.

The baseline file is made immutable using: chattr +i

This prevents accidental or malicious modification.

Example output file:

    ports_20251222_223934.txt

OPTION 2: COMPARE BASELINES

Prompts for the full paths of two baseline files and compares
them using a diff-style approach.

Results are displayed in a table showing:

- Change type (ADDED / REMOVED).
- Protocol
- Local address and port.
- Peer address.
- PID
- Process name.

Color coding:
- GREEN  = Added sockets
- RED    = Removed sockets

IMMUTABLE FILE NOTES

Immutable files cannot be modified or deleted until the flag
is removed.

To remove immutability: sudo chattr -i filename

USE CASES

- Incident response.
- Detecting rogue listeners.
- Detecting bind shells.
- Catching accidental debug ports.
- Change tracking during investigations.
- Baseline-before / baseline-after analysis.

DESIGN PHILOSOPHY

Port Sentry is intentionally boring.

No agents.
No cloud.
No machine learning.
No dashboards.

Just facts, fast.

LEGAL DISCLAIMER

This software is provided "AS IS", without warranty of any kind,
express or implied, including but not limited to the warranties
of merchantability, fitness for a particular purpose, and
noninfringement.

In no event shall the author or contributors be liable for any
claim, damages, or other liability, whether in an action of
contract, tort, or otherwise, arising from, out of, or in
connection with the software or the use or other dealings in
the software.

This tool is intended for defensive, administrative, and
educational use on systems you own or are explicitly authorized
to test. Unauthorized use against systems you do not own or
have permission to analyze may violate local, state, or
international law.

Use responsibly.