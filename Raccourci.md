## Shortcuts:

| Shortcut | Meaning | Example (if you are in `/home/user/Projet`) |
| :--- | :--- | :--- |
| `~` | Your home directory | `~` → `/home/user` |
| `~name` | Another user's home directory | `~ali` → `/home/ali` |
| `.` | The current directory | `.` → `/home/user/Projet` |
| `..` | The parent directory | `..` → `/home/user` |
| `../..` | Two levels up | `../..` → `/home` |
| `/` (at the start) | The root | `/` → the system root |
| `-` (with `cd`) | The previous directory | `cd -` → back to the previous folder |
| `~+` | The current directory (equivalent to `.`) | `~+` → `/home/user/Projet` |
| `~-` | The previous directory (equivalent to `-`) | `~-` → the last visited folder |

## Shortcuts for specifying multiple files

These characters, called **wildcards**, are used to specify multiple files at once. They are widely used in bioinformatics:

| Wildcard | Meaning | Example |
| :--- | :--- | :--- |
| `*` | Any sequence of characters | `ls *.fasta` → all FASTA files |
| `?` | Any single character | `ls echantillon?.fq` → `echantillon1.fq`, `echantillon2.fq`… |
| `[ ]` | One character from a list | `ls rep[13]` → `rep1` and `rep3` |
| `{ }` | Multiple possibilities | `ls {rep1,rep3}` → `rep1` and `rep3` |

## Useful keyboard shortcuts in the terminal

- **ctrl a**: move the cursor to the beginning of the line
- **ctrl e**: move the cursor to the end of the line
- **ctrl u**: delete the line before the cursor
- **ctrl c**: interrupt or cancel the current command
- **ctrl d**: close standard input / exit the shell
- **ctrl l**: clear the terminal display
- **Tab**: autocomplete commands, files, and folders
- **Up / Down Arrow**: browse command history

Some shell variables serve the same purpose:

| Variable | Content | Equivalent to |
| :--- | :--- | :--- |
| `$HOME` | Your home directory | `~` |
| `$PWD` | The current directory | `.` |
| `$OLDPWD` | The previous directory | `-` |

You can display them with `echo`, for example `echo $HOME` or `echo ~`.

