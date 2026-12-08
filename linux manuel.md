
# Linux `ls` Command – Manual and Options

The `ls` command is used to list files and directories. By default, it displays the contents of the current directory, sorts entries alphabetically, and hides files and directories whose names begin with a dot (`.`).

## 1. Accessing the Manual

Display the manual of the `ls` command:

```bash
man ls
```

Display the help information:

```bash
ls --help
```

## 2. Display Format Options

| Option | Description |
|---|---|
| `-l` | Display detailed information (long format). |
| `-a` | Display all files, including hidden files. |
| `-A` | Display hidden files except `.` and `..`. |
| `-1` | Display one entry per line. |
| `-C` | Display entries in columns. |
| `-x` | Display entries horizontally, row by row. |
| `-m` | Separate entries with commas. |
| `-h` | Display file sizes in a human-readable format (KB, MB, GB). |
| `-d` | Display directory information instead of its contents. |

## 3. Filtering Options

| Option | Description |
|---|---|
| `--hide=PATTERN` | Hide entries matching a specific pattern. |
| `-I PATTERN` | Ignore entries matching a specified pattern. |
| `-B` | Ignore backup files ending with `~`. |

## 4. Sorting Options

The `ls` command sorts entries alphabetically by default.

| Option | Description |
|---|---|
| `-S` | Sort files by size, largest first. |
| `-t` | Sort by modification time, newest first. |
| `-r` | Reverse the sorting order. |
| `-X` | Sort alphabetically by file extension. |
| `-v` | Sort naturally, considering numbers in filenames. |
| `-U` | Display entries without sorting. |
| `-f` | Display all entries without sorting. |
| `--group-directories-first` | Display directories before files. |

## 5. Symbolic Links

Symbolic links are shortcuts that point to other files or directories.

| Option | Description |
|---|---|
| `-L` | Display information about the file referenced by a symbolic link. |
| `-H` | Follow symbolic links provided as command-line arguments. |

## 6. File Information and Permissions

The long listing format (`-l`) provides additional information about each entry.

| Option | Description |
|---|---|
| `-i` | Display the inode number of each file. |
| `-s` | Display the allocated size of each file. |
| `-n` | Display numeric user and group IDs. |
| `-o` | Display long format without group information. |
| `-g` | Display long format without owner information. |
| `-G` | Do not display group names. |
| `-Z` | Display security context information. |

## 7. File Type Indicators and Recursive Listing

| Option | Description |
|---|---|
| `-F` | Add symbols indicating file types. |
| `-p` | Add `/` after directory names. |
| `--file-type` | Indicate file types without marking executable files with `*`. |
| `-R` | List directories and their contents recursively. |

Common indicators:

- `/` : Directory
- `*` : Executable file
- `@` : Symbolic link
- `|` : FIFO (named pipe)
- `=` : Socket

## 8. Date and Time Options

| Option | Description |
|---|---|
| `-c` | Display or sort by the last status change time. |
| `-u` | Display or sort by the last access time. |
| `--time=WORD` | Select the timestamp to display or sort by. |
| `--full-time` | Display the complete date and time. |
| `--time-style=STYLE` | Customize the date and time format. |

## 9. Additional Options

| Option | Description |
|---|---|
| `--color=WHEN` | Control colored output (`always`, `auto`, `never`). |
| `-Q` | Enclose filenames in double quotes. |
| `-b` | Display non-printable characters using escape sequences. |
| `-N` | Display filenames without quoting. |
| `-w SIZE` | Set the output width. |
| `-V` | Display version information. |

## 10. Practical Examples

```bash
# Display files and directories
ls

# Display all entries, including hidden files
ls -a

# Display detailed information
ls -l

# Combine options: hidden files + detailed information
ls -al

# Display file sizes in a readable format
ls -lh

# Display directories before files
ls --group-directories-first

# List contents of a specific directory
ls /home/user/Documents

# List contents of multiple directories
ls /home/user/rep2 /home/user/rep3

# List directories using relative paths
ls ../rep1 ../rep3

# List all files recursively
ls -R
```

## 11. Useful Navigation Commands

```bash
# Move to the home directory
cd ~

# Move to the Documents directory
cd ~/Documents

# Return to the previous directory
cd -
```

## 12. Important Note

Options can be combined.

For example:

```bash
ls -alh
```

This command displays:

- All files, including hidden files (`-a`).
- Detailed information (`-l`).
- Human-readable file sizes (`-h`).
