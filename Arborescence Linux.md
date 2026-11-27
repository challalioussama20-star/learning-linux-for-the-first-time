# Linux Directory Tree, Paths, and Basic Commands (`cd` and `ls`)

Learning notes on how the Linux filesystem is organized under the FHS standard, navigating with paths, and using the `cd` and `ls` commands.

## 1. FHS Standard (Filesystem Hierarchy Standard)

Unlike Windows, which uses multiple drive letters (`C:`, `D:`), Linux organizes everything into a single tree starting at the root `/`. In practice, you usually work inside your user space (`/home`) so you do not alter system files or running services.

Main directories:

![Image description](02VycVd.png)
- `/` : Root of the filesystem (top of the directory tree).
- `/bin` : Essential commands and binary programs available to all users (`cd`, `cp`, `ls`).
- `/sbin` : Essential system commands, mainly for the administrator (`root`).
- `/lib` (and `/lib64`) : Shared libraries required by system programs.
- `/etc` : Configuration files for the system and services.
- `/home` : Personal directories for normal users (`/home/username`) and working files.
- `/root` : Home directory for the `root` superuser.
- `/boot` : Files needed to boot the system (kernel, `initrd`, bootloader).
- `/dev` : Special files representing hardware devices and streams (disks, ports, terminals).
- `/var` : Variable data that changes during system operation (logs, mail, temporary service files).
- `/usr` : Read-only program files and non-essential software.
- `/opt` : Additional software outside default repositories.
- `/srv` : Data for services provided by the system.
- `/proc`, `/sys`, `/run` : Kernel information and runtime state.
- `/media`, `/mnt`, `/tmp` : Mount points and temporary files.

## 2. Absolute Paths, Relative Paths, `/` and `~`

- Absolute path : Always starts with `/` and gives the full path from the root, regardless of your current directory (e.g., `/home/user/bioinfo/sequences.fasta`).
- Relative path : Defined relative to your current directory and does not start with `/` (or usually `~`).
- Role of `/` : At the start of a path, `/` means the root of the filesystem; in the middle of a path, `/` separates directories and files.
- Key markers :
  - `.` : Current directory.
  - `..` : Parent directory (one level up; `../..` moves up two levels).
  - `~` : Shell shortcut to your home directory (`$HOME`, e.g., `/home/user`).
- Inode : Data structure associated with each file or directory in Unix/Linux that stores its metadata (permissions, owner, timestamps, pointers to data blocks).

## 3. The `cd` Command (Change Directory)

Changes your current working directory in the terminal:
- `cd` or `cd ~` : Returns directly to your home directory.
- `cd /absolute/path` : Moves to a full path starting from the root.
- `cd subdirectory` : Moves into a subfolder relative to your current location.
- `cd ..` : Moves up one parent directory.
- `cd ../..` : Moves up two levels.
- `cd -` : Switches back to the previous directory.

## 4. The `ls` Command (List)

Lists files and directories in a folder (the current directory by default):
- `ls` : Lists visible items.
- `ls -a` : Shows all files, including hidden files starting with a dot `.` (e.g., `.bashrc`).
- `ls -l` : Shows detailed info (permissions, owner, group, size in bytes, date, name).
- `ls -la` (or `ls -al`) : Combines detailed format and hidden files.
- `ls -lh` : Shows file sizes in human-readable units (`K`, `M`, `G`).
- `ls ~/Documents` or `ls /etc` : Lists the contents of a target path without moving there.
