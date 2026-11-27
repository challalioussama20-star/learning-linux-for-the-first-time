
# Linux Filesystem Hierarchy, Paths, and Basic Commands (`cd` and `ls`)

Learning notes covering the organization of the Linux filesystem according to the Filesystem Hierarchy Standard (FHS), path navigation, and the use of the basic `cd` and `ls` commands.

## 1. Filesystem Hierarchy Standard (FHS)

Unlike Windows, which uses multiple drive letters (`C:`, `D:`), Linux organizes its filesystem into a single hierarchical tree that starts at the root directory `/`.

In practice, users generally work within their personal directories (`/home`) to avoid accidentally modifying system files or affecting system services.

### Linux Filesystem Hierarchy (Tree Structure)

```text
/
├── bin/       # Essential user commands
├── sbin/      # System administration commands
├── lib/       # Essential shared libraries
├── lib64/     # 64-bit shared libraries
├── boot/      # Bootloader and kernel files
├── dev/       # Device files
├── etc/       # System configuration files
├── home/      # Regular users' home directories
│   └── username/
│       ├── Documents/
│       ├── Downloads/
│       └── bioinfo/
│           └── sequences.fasta
├── root/      # Root user's home directory
├── usr/       # User applications and programs
├── opt/       # Additional software
├── var/       # Variable data (logs, mail, ...)
├── srv/       # Service data
├── proc/      # Process and kernel information
├── sys/       # System and hardware information
├── run/       # Runtime information
├── media/     # Removable media (USB, CD-ROM)
├── mnt/       # Temporary mount points
└── tmp/       # Temporary files
```

### Main Linux Directories

| Directory | Description |
|---|---|
| `/` | Root directory; the top level of the filesystem hierarchy. |
| `/bin` | Essential user commands and executable programs, such as `ls`, `cp`, and other basic utilities. |
| `/sbin` | Essential system administration commands, mainly used by the root user. |
| `/lib` and `/lib64` | Essential shared libraries required by system programs. |
| `/etc` | System-wide configuration files and service configurations. |
| `/home` | Personal directories of regular users (e.g., `/home/username`). |
| `/root` | Home directory of the superuser (`root`). |
| `/boot` | Files required to boot the system, including the kernel, initramfs, and bootloader files. |
| `/dev` | Special files representing hardware devices and system interfaces. |
| `/var` | Variable data such as logs, mail, and service data. |
| `/usr` | User applications, utilities, libraries, and shared resources. |
| `/opt` | Optional third-party software and additional applications. |
| `/srv` | Data used by services provided by the system. |
| `/proc` | Virtual filesystem providing process and kernel information. |
| `/sys` | Virtual filesystem exposing information about devices and the kernel. |
| `/run` | Runtime data created since the system started. |
| `/media` | Mount points for removable media, such as USB drives. |
| `/mnt` | Temporary mount points for manually mounted filesystems. |
| `/tmp` | Temporary files used by applications and processes. |

## 2. Absolute Paths, Relative Paths, `/` and `~`

Linux uses paths to locate files and directories.

### Absolute Path

An absolute path starts with `/` and specifies the complete location of a file or directory from the root directory.

Example:

```bash
/home/user/bioinfo/sequences.fasta
```

It works regardless of the current working directory.

### Relative Path

A relative path is defined based on the current working directory. It does not start with `/`.

Example:

```bash
cd bioinfo
```

This command moves into the `bioinfo` directory located inside the current directory.

### Important Path Symbols

| Symbol | Meaning |
|---|---|
| `/` | Root directory; also separates directory names in a path. |
| `.` | Current directory. |
| `..` | Parent directory (one level up). |
| `../..` | Moves two levels up. |
| `~` | Shortcut for the current user's home directory (`$HOME`). |

Example:

```bash
cd ~
```

Moves directly to the user's home directory.

### What Is an Inode?

An inode is a data structure associated with each file or directory in Unix/Linux.

It stores metadata about the file, such as:

- File permissions.
- Owner and group.
- File size.
- Timestamps.
- Pointers to the data blocks.

**Note:** The filename itself is stored in the directory entry, not directly in the inode.

## 3. The `cd` Command (Change Directory)

The `cd` command is used to change the current working directory in the terminal.

### Basic Usage

| Command | Description |
|---|---|
| `cd` | Returns to the user's home directory. |
| `cd ~` | Moves to the home directory. |
| `cd /absolute/path` | Moves to a directory using an absolute path. |
| `cd subdirectory` | Moves into a subdirectory of the current directory. |
| `cd ..` | Moves one directory level up. |
| `cd ../..` | Moves two directory levels up. |
| `cd -` | Returns to the previous working directory. |

### Examples

```bash
cd /home/user/Documents
```

Moves to the Documents directory.

```bash
cd ..
```

Moves to the parent directory.

```bash
cd -
```

Switches back to the previous directory.

## 4. The `ls` Command (List)

The `ls` command displays files and directories in a specified location. By default, it lists the contents of the current working directory.

### Basic Usage

| Command | Description |
|---|---|
| `ls` | Lists visible files and directories. |
| `ls -a` | Displays all files, including hidden files starting with `.`. |
| `ls -l` | Displays files in long format with detailed information. |
| `ls -la` | Combines detailed listing with hidden files. |
| `ls -al` | Equivalent to `ls -la`. |
| `ls -lh` | Displays file sizes in a human-readable format (K, M, G). |
| `ls ~/Documents` | Lists the contents of the Documents directory. |
| `ls /etc` | Lists the contents of the `/etc` directory. |

### Understanding `ls -l` Output

Example:

```bash
-rw-r--r-- 1 user user 2048 Nov 27 10:30 sequences.fasta
```

| Field | Meaning |
|---|---|
| `-rw-r--r--` | File type and permissions. |
| `1` | Number of hard links. |
| `user` | File owner. |
| `user` | Group owner. |
| `2048` | File size in bytes. |
| `Nov 27 10:30` | Last modification date and time. |
| `sequences.fasta` | Filename. |

### Understanding Hidden Files

In Linux, files whose names begin with a dot (`.`) are hidden by default.

Examples:

```bash
.bashrc
.profile
.gitconfig
```

To display hidden files:

```bash
ls -a
```

## 5. Practical Examples

Here is a simple navigation exercise combining the commands learned above.

```bash
# Go to the home directory
cd ~

# List all files, including hidden ones
ls -a

# Navigate to Documents
cd Documents

# Display detailed information
ls -lh

# Move one directory up
cd ..

# Return to the previous directory
cd -
```

## Key Takeaways

- Linux uses a single hierarchical filesystem starting at `/`.
- Absolute paths start with `/`, while relative paths depend on the current directory.
- `~` represents the user's home directory.
- `.` represents the current directory, and `..` represents the parent directory.
- `cd` is used to navigate between directories.
- `ls` is used to list files and directories.
- `ls -a` displays hidden files, while `ls -l` displays detailed information.
