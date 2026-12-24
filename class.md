# Linux Ubuntu – Commands and Common Options

A collection of Linux Ubuntu commands covering filesystem navigation, directory and file management, permissions, text editors, and terminal operations.

## 1. Structure of a Linux Command

A Linux command generally follows this structure:

![Structure de commande Linux](./images/structure_de_command_linux.png)

**General syntax:**

```bash
$ command [options] [arguments]
```

**Example:**

```bash
$ ls -a /home/angela
```

| Element | Meaning | Example |
|---|---|---|
| `$` | Prompt: indicates that the terminal is ready | `$` |
| `ls` | Command: tells Linux what to do | `ls` |
| `-a` | Option: modifies the command's behavior | `-a` |
| `/home/angela` | Argument: specifies the target directory | `/home/angela` |

- **Prompt:** Indicates that the shell is ready to receive a command.
- **Command:** The operation to execute.
- **Option:** Modifies how the command works. Usually starts with `-` or `--`.
- **Argument:** Specifies the file, directory, or target.

**Note:** The `$` symbol is displayed automatically in the terminal. You do not type it. The `#` symbol conventionally represents a root-user prompt.

Options and arguments are not always required.

---

## 2. Navigation Commands

These commands allow you to navigate through the Linux filesystem and display directory contents.

| Command | Function | Common options | Example |
|---|---|---|---|
| `pwd` | Display current directory | `-L`, `-P` | `pwd -P` |
| `ls` | List files and directories | `-l`, `-a`, `-h`, `-R`, `-t` | `ls -lah` |
| `cd` | Change directory | `-L`, `-P` | `cd -P /home` |
| `cd ..` | Go to parent directory | — | `cd ..` |
| `cd ~` | Go to home directory | — | `cd ~` |
| `cd /` | Go to root directory | — | `cd /` |

### Important Options

- `-l`: Long listing format.
- `-a`: Display hidden files.
- `-h`: Human-readable file sizes (with `-l`).
- `-R`: List directories recursively.
- `-t`: Sort by modification time.
- `-P`: Use physical directory paths where applicable.
- `-L`: Follow symbolic links where applicable.

---

## 3. Creating Directories and Files

These commands are used to create new directories and files.

| Command | Function | Common options | Example |
|---|---|---|---|
| `mkdir` | Create a directory | `-p`, `-v`, `-m` | `mkdir -p Biology/Genetics` |
| `touch` | Create an empty file or update timestamps | `-a`, `-m`, `-c`, `-t` | `touch -c notes.txt` |

### Important Options

**For `mkdir`:**

- `-p`: Create parent directories if necessary.
- `-v`: Display a message for each created directory.
- `-m`: Set directory permissions.

**For `touch`:**

- `-a`: Change access time.
- `-m`: Change modification time.
- `-c`: Do not create the file if it does not exist.
- `-t`: Set a specific timestamp.

---

## 4. Deleting Directories and Files

These commands remove files and directories.

| Command | Function | Common options | Example |
|---|---|---|---|
| `rm` | Delete files | `-r`, `-f`, `-i`, `-v` | `rm -i notes.txt` |
| `rmdir` | Delete empty directories | `-p`, `-v` | `rmdir -p Biology/Genetics` |

### Important Options

- `-r`: Delete directories and their contents recursively.
- `-f`: Force deletion without confirmation.
- `-i`: Ask for confirmation before deletion.
- `-v`: Display what is being deleted.
- `-p`: Delete empty parent directories too.

> **Warning:** Be careful with `rm -r` and `rm -f`, especially when used together. Deleted files are not normally recoverable through the terminal.

---

## 5. Permissions and Ownership

Linux uses permissions to control who can read, write, and execute files.

| Command | Function | Common options | Example |
|---|---|---|---|
| `chmod` | Change file permissions | `-R`, `-v`, `-c` | `chmod -R 755 Biology` |
| `chown` | Change file owner | `-R`, `-v`, `-c` | `sudo chown -R user Biology` |
| `chgrp` | Change file group | `-R`, `-v`, `-c` | `chgrp -R students Biology` |
| `chdir` | Change working directory (programming function) | Not a standard shell command | Use `cd` in Ubuntu |

### Important Options

- `-R`: Apply changes recursively to directories and their contents.
- `-v`: Display a message for each processed file.
- `-c`: Report only when a change is made.

### Understanding `chmod` Permissions

Example:

```bash
chmod 755 script.sh
```

| Number | Permission |
|---|---|
| `7` | Read + Write + Execute |
| `5` | Read + Execute |
| `4` | Read only |
| `6` | Read + Write |
| `0` | No permissions |

The permission values are calculated by adding:

| Value | Permission |
|---|---|
| `4` | Read (`r`) |
| `2` | Write (`w`) |
| `1` | Execute (`x`) |

For example, `755` means:

- Owner: `7` = Read + Write + Execute.
- Group: `5` = Read + Execute.
- Others: `5` = Read + Execute.

---

## 6. Displaying File Contents

These commands allow you to read text files directly from the terminal.

| Command | Function | Common options | Example |
|---|---|---|---|
| `cat` | Display entire file | `-n`, `-b`, `-s`, `-A` | `cat -n notes.txt` |
| `more` | Display file page by page | `-d`, `-s`, `-num` | `more -d notes.txt` |
| `less` | Navigate through file contents | `-N`, `-S`, `-i` | `less -N notes.txt` |

### Important Options

**For `cat`:**

- `-n`: Number all lines.
- `-b`: Number non-empty lines.
- `-s`: Suppress repeated empty lines.
- `-A`: Display non-printing characters.

**For `more`:**

- `-d`: Display navigation help.
- `-s`: Suppress repeated empty lines.
- `-num`: Specify the number of lines displayed per screen.

**For `less`:**

- `-N`: Display line numbers.
- `-S`: Disable line wrapping.
- `-i`: Ignore case in searches.

### Useful `less` Keyboard Shortcuts

| Shortcut | Function |
|---|---|
| `Space` | Next page |
| `b` | Previous page |
| `/word` | Search for a word |
| `n` | Next search result |
| `q` | Quit |

---

## 7. Editing Files

These commands open text editors inside the terminal.

| Command | Function | Common options | Example |
|---|---|---|---|
| `vi` | Open Vi editor | `-R`, `-r` | `vi notes.txt` |
| `vim` | Open Vim editor | `-R`, `-o`, `-p` | `vim -R notes.txt` |
| `nano` | Open Nano editor | `-l`, `-B`, `-m` | `nano -l notes.txt` |

### Useful Vim Shortcuts

| Shortcut | Function |
|---|---|
| `i` | Enter insert mode |
| `Esc` | Return to normal mode |
| `:w` | Save |
| `:q` | Quit |
| `:wq` | Save and quit |
| `:q!` | Quit without saving |
| `dd` | Delete a line |
| `yy` | Copy a line |
| `p` | Paste a copied line |

---

## 8. Copying, Moving and Renaming

These commands allow you to manage files and directories.

| Command | Function | Common options | Example |
|---|---|---|---|
| `cp` | Copy files | `-r`, `-i`, `-v`, `-u` | `cp -v notes.txt backup.txt` |
| `cp -r` | Copy directories recursively | `-i`, `-v`, `-u` | `cp -rv Biology Backup` |
| `mv` | Move or rename files | `-i`, `-f`, `-v`, `-n`, `-u` | `mv -i notes.txt Documents/` |

### Important Options

- `-r`: Copy directories recursively.
- `-i`: Ask before overwriting.
- `-v`: Display the operation.
- `-u`: Copy or move only when the source is newer or the destination is missing.
- `-f`: Force operation without prompting.
- `-n`: Do not overwrite existing files.

### Examples

**Copy a file:**

```bash
cp notes.txt backup.txt
```

**Copy a directory:**

```bash
cp -r Biology Backup
```

**Move a file:**

```bash
mv notes.txt Documents/
```

**Rename a file:**

```bash
mv old.txt new.txt
```

---

## 9. Terminal Copy and Paste Shortcuts

These are keyboard shortcuts, not Linux commands.

| Shortcut | Function |
|---|---|
| `Ctrl + Shift + C` | Copy selected text |
| `Ctrl + Shift + V` | Paste text |
| `Ctrl + C` | Interrupt a running command |
| `Ctrl + L` | Clear the terminal display |

---

## 10. Getting Help in Linux

You can discover available options and learn how commands work using the manual and help options.

### Manual (`man`)

```bash
man ls
man chmod
man cp
```

`man` opens the command's manual, providing detailed information about its usage and options.

### Help (`--help`)

```bash
ls --help
chmod --help
cp --help
```

`--help` displays a shorter usage guide.

---

## Conclusion

These commands cover the essential Linux Ubuntu operations:

1. Navigation through the filesystem.
2. Creating directories and files.
3. Deleting directories and files.
4. Managing permissions and ownership.
5. Displaying file contents.
6. Editing text files.
7. Copying, moving and renaming files.
8. Using terminal shortcuts.
9. Accessing command documentation.
