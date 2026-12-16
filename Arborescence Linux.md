# Linux Directory Tree, Paths, and Basic Commands (`cd` and `ls`)

 to download linux : https://github.com/challalioussama20-star/learning-linux-for-the-first-time/blob/main/README.md
 
# Arborescence Linux, norme FHS, chemins et commandes de base

Learning notes on how the Linux filesystem is organized under the FHS standard, navigating with paths, inodes, command syntax, and using `cd` and `ls`.


---

## 1. FHS Standard (Filesystem Hierarchy Standard) / Norme FHS

Unlike Windows, which uses multiple drive letters (`C:`, `D:`), Linux organizes everything into a single tree starting at the root `/`. In practice, you usually work inside your user space (`/home`) so you do not alter system files or running services.


Main directories / Répertoires principaux :

[https://github.com/challaloussama20-star/learning-linux-for-the-first-time.wiki.git](https://github.com/challaloussama20-star/learning-linux-for-the-first-time.wiki.git)

- `/` : Root of the filesystem (top of the tree) — Racine du système de fichiers (sommet de l'arborescence)
- `/bin` : Essential commands and binaries for all users (`cd`, `cp`, `ls`) — Exécutables et programmes binaires essentiels accessibles à tous les utilisateurs
- `/sbin` : Essential system commands, mainly for `root` — Binaires système essentiels (principalement pour l'administration / `root`)
- `/lib` (and `/lib64`) : Shared libraries required by system programs — Bibliothèques partagées indispensables aux programmes du système (extensions/briques nécessaires à l'exécution)
- `/etc` : Configuration files for the system and services — Fichiers de configuration du système et des services
- `/home` : Personal directories for normal users (`/home/username`) and working files — Répertoires personnels des utilisateurs (`/home/utilisateur`) où sont stockés leurs données et fichiers de travail
- `/root` : Home directory for the `root` superuser — Répertoire personnel du super-utilisateur `root`
- `/boot` : Files needed to boot the system (kernel, `initrd`, bootloader) — Fichiers nécessaires à l'initialisation et au démarrage du système
- `/dev` : Special files representing hardware devices and streams (disks, ports, terminals) — Fichiers spéciaux représentant les périphériques matériels (disques, ports, terminaux) et flux
- `/var` : Variable data that changes during operation (logs, mail, temporary service files) — Données variables dont le contenu change au fil de l'exécution (`logs`, `mail`, etc.)
- `/usr` : Read-only program files and non-essential software — Fichiers programmes en lecture seule et logiciels non essentiels
- `/opt` : Additional software outside default repositories — Logiciels additionnels hors dépôts principaux
- `/srv` : Data for services provided by the system — Données des services fournis par le système
- `/proc`, `/sys`, `/run` : Kernel information and runtime state — Informations fournies par le noyau et état d'exécution (`runtime`)
- `/media`, `/mnt`, `/tmp` : Mount points and temporary files — Points de montage et fichiers temporaires

---

## 2. Paths, `/` and `~`, and Inodes / Chemins d'accès, `/` et `~`, et inodes

- **Absolute path / Chemin absolu** : Always starts with `/` and gives the full path from the root regardless of current directory (e.g., `/home/user/bioinfo/sequences.fasta` or `/home/nom_utilisateur/Dossier1/Fichier1.doc`). — Part toujours de la racine `/` et décrit le chemin complet depuis le sommet de l'arborescence, quel que soit le répertoire courant.
- **Relative path / Chemin relatif** : Defined relative to your current directory; does not start with `/` (or usually `~`) and depends on context (e.g., `../../Dossier1/Fichier1.doc`). — Se définit par rapport au répertoire courant (là où l'on se trouve dans le terminal), ne commence pas par `/` (ni en général par `~`) et dépend du contexte.
- **Role of `/` / Rôle de `/`** : At the start of a path, `/` means the root of the filesystem; in the middle of a path, `/` separates directories and files. — En début de chemin, `/` désigne la racine du système ; au milieu d'un chemin, `/` sert de séparateur entre un dossier et ce qu'il contient.
- **Key markers / Repères essentiels** :
  - `.` : Current directory — Répertoire courant (où tu te trouves)
  - `..` : Parent directory (one level up; `../..` moves up two levels) — Répertoire parent (le dossier juste au-dessus ; `../..` remonte de deux niveaux)
  - `~` : Shell shortcut to your home directory (`$HOME`, e.g., `/home/user`), not `..` — Raccourci du shell vers ton répertoire personnel (`/home/<utilisateur>`, équivalent de `$HOME`), différent de `..` (dossier parent)
- **Inode** : Data structure associated with each file or directory in Unix/Linux storing metadata (owner, group, `r/w/x` permissions, timestamps, data block pointers). — Structure de données associée à chaque fichier ou dossier sous Unix/Linux qui regroupe les métadonnées (propriétaire, groupe, droits `r/w/x`, dates de création/modification/accès, localisation des blocs de données).

---

## 3. Command Syntax & Rules / Syntaxe et règles des commandes

- **General form / Forme générale** : `command [options/flags] [arguments]` — `commande [options/flags] [arguments]`
- **Options** : Modify command behavior, usually preceded by `-` (e.g., `ls -al`). — Modifient le comportement de la commande, en général précédées du tiret `-`.
- **Arguments** : Specify the target such as a file or directory path. — Précisent la cible (par exemple un nom de fichier ou un chemin).
- **Manual / Manuel** : `man ls` displays the online manual for `ls`. — `man ls` affiche le manuel en ligne de la commande `ls`.
- **Case sensitivity / Sensibilité à la casse** : Unix/Linux is case-sensitive (`a != A`, and `ls` differs from `LS` or `Ls`). — Unix/Linux distingue majuscules et minuscules (`a != A`, et `ls` est différent de `LS` ou `Ls`).
- **Separator & multiple targets / Séparateur et cibles multiples** : Spaces separate command parts; multiple paths can be passed to `ls` separated by spaces. — L'espace sépare les éléments de la commande ; on peut lister plusieurs répertoires à la fois en les séparant par un espace.

---

## 4. `cd` (Change Directory) & `ls` (List)

### `cd` — Change current directory / Changer de répertoire courant
- `cd` or `cd ~` : Returns directly to your home directory — Retourne directement dans ton répertoire personnel
- `cd /absolute/path` : Moves to a full path from the root — Déplace vers un chemin absolu depuis la racine
- `cd subdirectory` : Moves into a subfolder relative to current location — Déplace vers un sous-dossier relatif à l'emplacement actuel
- `cd ..` : Moves up one parent directory — Remonte d'un dossier parent
- `cd ../..` : Moves up two levels — Remonte de deux niveaux
- `cd -` : Switches back to the previous directory — Revient au répertoire précédent

### `ls` — List directory contents / Lister le contenu d'un répertoire
- `ls` : Lists visible items — Liste les éléments visibles
- `ls -a` : Shows all files, including hidden dotfiles starting with `.` (e.g., `.bashrc`) — Affiche tous les fichiers, y compris les fichiers cachés commençant par `.` (ex. : `.bashrc`)
- `ls -l` : Shows detailed info (permissions, owner, group, size in bytes, date, name) — Affiche les détails (permissions, propriétaire, groupe, taille en octets, date, nom)
- `ls -la` (or `ls -al`) : Combines detailed format and hidden files — Combine format détaillé et fichiers cachés
- `ls -lh` : Shows file sizes in human-readable units (`K`, `M`, `G`) — Affiche les tailles de fichiers de façon lisible (`K`, `M`, `G`)
- `ls ~/Documents` or `ls /etc` : Lists a target path without moving there — Liste le contenu d'un chemin cible sans se déplacer

# `man ls` — General Commands Manual

`ls` — List directory contents. Ignore files and directories starting with a `.` by default.


## DESCRIPTION
List information about the `FILE`s (the current directory by default). Sort entries alphabetically if none of `-cftuvSUX` nor `--sort` is specified. Ignore files and directories starting with a `.` by default.

Mandatory arguments to long options are mandatory for short options too.

## OPTIONS

### Format d'affichage
| Option | Description |
| :--- | :--- |
| `--help` | Print help information / display this help and exit. |
| `--format=WORD` | Set the display format: `across`, `horizontal` (`-x`), `commas` (`-m`), `long` (`-l`), `single-column` (`-1`), `verbose` (`-l`), `vertical` (`-C`). |
| `-C` | Display / list the files / entries in columns. |
| `-l`, `--long` | Use a long listing format / display detailed information. |
| `-x` | List entries in rows / by lines instead of in / by columns. |
| `-T`, `--tabsize=<COLS>` | Assume tab stops at each `COLS` instead of 8. |
| `-m` | Fill width with a comma-separated list of entries / list entries separated by commas. |
| `--zero` | End each output line with NUL, not newline / list entries separated by ASCII NUL characters. |
| `-D`, `--dired` | Generate output designed for Emacs' `dired` (Directory Editor) mode. |
| `-1` | List one file per line. |
| `-o` | Like `-l`, but do not list group information. Identical to `--format=long` with `--no-group`. |
| `-g` | Like `-l`, but do not list owner information. |
| `-n`, `--numeric-uid-gid` | Like `-l`, but list numeric user and group IDs (UIDs and GIDs). |
| `--hyperlink[=<WHEN>]` *(default: never)* | Hyperlink file names `WHEN`. Possible values: `always` · `auto` · `never` |
| `-w`, `--width=<COLS>` | Set output width to `COLS`. `0` means no limit. |
| `--color[=<WHEN>]` | Color the output `WHEN`; more info below. |

### Quoting et caractères de contrôle
- `--quoting-style=WORD` : Use quoting style `WORD` for entry names: `literal`, `locale`, `shell`, `shell-always`, `shell-escape`, `shell-escape-always`, `c`, `escape` (overrides `QUOTING_STYLE` environment variable). Possible values also include `clocale`.

| Option | Description |
| :--- | :--- |
| `-N`, `--literal` | Print entry names without quoting / use literal quoting style. Equivalent to `--quoting-style=literal`. |
| `-b`, `--escape` | Print C-style escapes for nongraphic characters / use escape quoting style. Equivalent to `--quoting-style=escape`. |
| `-Q`, `--quote-name` | Enclose entry names in double quotes / use C quoting style. Equivalent to `--quoting-style=c`. |
| `-q`, `--hide-control-chars` | Print `?` instead of nongraphic characters / replace control characters with `?` if they are not escaped. |
| `--show-control-chars` | Show nongraphic characters as-is; the default, unless program is `ls` and output is a terminal (or show control characters 'as is' if they are not escaped). |

### Temps
- `--time=WORD` : Select which timestamp used to display or sort:
  - access time (`-u`): `atime`, `access`, `use`
  - metadata change time (`-c`): `ctime`, `status`
  - modified time (default): `mtime`, `modification`
  - birth time: `birth`, `creation`
  - With `-l`, `WORD` determines which time to show; with `--sort=time`, sort by `WORD` (newest first).

| Option | Description |
| :--- | :--- |
| `-c` | With `-lt`: sort by, and show, `ctime` (time of last change of file status information); with `-l`: show `ctime` and sort by name; otherwise: sort by `ctime`, newest first. Also if long listing format (e.g., `-l`, `-o`) is used, print the status change time (the `ctime` in the inode) instead of the modification time, or sort by it when sorting by time or not using long listing format. |
| `-u` | With `-lt`: sort by, and show, access time; with `-l`: show access time and sort by name; otherwise: sort by access time, newest first. Also if long listing format (e.g., `-l`, `-o`) is used, print the status access time instead of the modification time, or sort by it when sorting by time or not using long listing format. |

### Filtrage
| Option | Description |
| :--- | :--- |
| `--hide=PATTERN` | Do not list implied entries matching shell `PATTERN` (overridden by `-a` or `-A`). |
| `-I`, `--ignore=PATTERN` | Do not list implied entries matching shell `PATTERN`. |
| `-B`, `--ignore-backups` | Do not list implied entries ending with `~` / ignore entries which end with `~`. |
| `-a`, `--all` | Do not ignore entries starting with `.` (hidden files). |
| `-A`, `--almost-all` | Do not list implied `.` and `..` / in a directory, do not ignore all file names that start with `.`, only ignore `.` and `..`. |
| `-d`, `--directory` | List directories themselves, not their contents. This will not follow symbolic links unless one of `--dereference-command-line` (`-H`), `--dereference` (`-L`), or `--dereference-command-line-symlink-to-dir` is specified. |

### Tri
- `--sort=WORD` : Change default `name` sort to `WORD`: `none` (`-U`), `size` (`-S`), `time` (`-t`), `version` (`-v`), `extension` (`-X`), `name`, `width`.

| Option | Description |
| :--- | :--- |
| `-S` | Sort by file size, largest first. |
| `-t` | Sort by time / modification time (the `mtime` in the inode), newest first; see `--time`. |
| `-v` | Natural sort of (version) numbers within text / in the filenames. |
| `-X` | Sort alphabetically by entry extension. |
| `-U` | Do not sort directory entries / list files in whatever order they are stored in the directory. Especially useful when listing very large directories, since not doing any sorting can be noticeably faster. |
| `-f` | Same as `-a -U` (`-aU`): list all files in directory order, unsorted. Disables `--color` unless explicitly specified. |
| `--group-directories-first` | Group directories before files; can be augmented with a `--sort` option, but any use of `--sort=none` (`-U`) disables grouping. |
| `-r`, `--reverse` | Reverse order while sorting. |

### Liens symboliques
| Option | Description |
| :--- | :--- |
| `-L`, `--dereference` | When showing file information for a symbolic link, show information for the file the link references rather than for the link itself. |
| `--dereference-command-line-symlink-to-dir` | Follow each command line symbolic link that points to a directory / do not follow symlinks except when they link to directories and are given as command line arguments. |
| `-H`, `--dereference-command-line` | Follow symbolic links listed on the command line / do not follow symlinks except when given as command line arguments. |

### Propriétaire, taille et contexte
| Option | Description |
| :--- | :--- |
| `-G`, `--no-group` | In a long listing, don't print group names / do not show group in long format. |
| `--author` | With `-l`, print the author of each file / show author in long format. On the supported platforms, the author always matches the file owner. |
| `-h`, `--human-readable` | With `-l` and `-s`, print sizes like `1K` `234M` `2G` / `56G` etc. |
| `--si` | Likewise (`-h`), but use powers of 1000 not 1024. |
| `--block-size=SIZE` | With `-l`, scale sizes by `SIZE` when printing them; e.g., `--block-size=M`; see `SIZE` format below. |
| `-k`, `--kibibytes` | Default to 1024-byte blocks for file system usage; used only with `-s` and per directory totals. |
| `-i`, `--inode` | Print the index number of each file. |
| `-s`, `--size` | Print the allocated size of each file, in blocks. |
| `-Z`, `--context` | Print any security context of each file. |

### Indicateurs de type et récursivité
| Option | Description |
| :--- | :--- |
| `--indicator-style=WORD` | Append indicator with style `WORD` to entry names: `none` (default), `slash` (`-p`), `file-type` (`--file-type`), `classify` (`-F`). Possible values also include `classify`. |
| `-F`, `--classify[=<WHEN>]` | Append a character to each file name indicating the file type. Also, for regular files that are executable, append `*`. The file type indicators are `/` for directories, `@` for symbolic links, `|` for FIFOs, `=` for sockets, `>` for doors, and nothing for regular files. `WHEN` may be omitted, or one of: `none` (do not classify; default), `auto` (only classify if standard output is a terminal), `always` (always classify; `--classify` with no `WHEN` is equivalent to `--classify=always`). This will not follow symbolic links listed on the command line unless `-H`, `-L`, or `--dereference-command-line-symlink-to-dir` is specified. |
| `--file-type` | Like `-F` (`--classify`), except do not append `*`. |
| `-p` | Same as `--indicator-style=slash`: append `/` indicator to directories. |
| `-R`, `--recursive` | List subdirectories recursively. |

### Format de date et divers
| Option | Description |
| :--- | :--- |
| `--time-style=<TIME_STYLE>` | Time/date format with `-l`; see `TIME_STYLE` below. |
| `--full-time` | Like `-l --time-style=full-iso`. |
| `-V`, `--version` | Output version information and exit / print version. |
| `[paths]` | Paths / `FILE`s to list. |

## EXTRA & FORMATS
- **`SIZE` format** : The `SIZE` argument is an integer and optional unit (example: `10K` is `10*1024`). Units are `K`, `M`, `G`, `T`, `P`, `E`, `Z`, `Y`, `R`, `Q` (powers of 1024) or `KB`, `MB`, ... (powers of 1000). Binary prefixes can be used, too: `KiB=K`, `MiB=M`, and so on.
- **`TIME_STYLE` format** : The `TIME_STYLE` argument can be `full-iso`, `long-iso`, `iso`, `locale`, or `+FORMAT`. `FORMAT` is interpreted like in `date(1)`. If `FORMAT` is `FORMAT1<newline>FORMAT2`, then `FORMAT1` applies to non-recent files and `FORMAT2` to recent files. `TIME_STYLE` prefixed with `posix-` takes effect only outside the POSIX locale. Also the `TIME_STYLE` environment variable sets the default style to use.
- **`WHEN` argument** : The `WHEN` argument defaults to `always` and can also be `auto` or `never`.
- **`--color` behavior** : Using color to distinguish file types is disabled both by default and with `--color=never`. With `--color=auto`, `ls` emits color codes only when standard output is connected to a terminal. The `LS_COLORS` environment variable can change the settings. Use the `dircolors(1)` command to set it.

## EXIT STATUS
- `0` : If OK.
- `1` : If minor problems (e.g., cannot access subdirectory).
- `2` : If serious trouble (e.g., cannot access command-line argument).

## VERSION
`v(uutils coreutils) 0.8.0 — 2026-04-16`
````[cite: 1]

---

## 5. Quick Examples / Exemples de commandes

```bash
man ls
ls -al
ls /home/user/rep2 /home/user/rep3
ls ../rep1 ../rep3
cd ~/Documents
ls -lh
cd ~
