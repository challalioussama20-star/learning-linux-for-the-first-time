# Linux Directory Tree, Paths, and Basic Commands (`cd` and `ls`)
# Arborescence Linux, norme FHS, chemins et commandes de base

Learning notes on how the Linux filesystem is organized under the FHS standard, navigating with paths, inodes, command syntax, and using `cd` and `ls`.

Notes de cours sur l'organisation du système de fichiers Linux selon la norme FHS, la navigation avec les chemins absolus et relatifs, les inodes, la syntaxe des commandes et l'utilisation de `cd` et `ls`.

---

## 1. FHS Standard (Filesystem Hierarchy Standard) / Norme FHS

Unlike Windows, which uses multiple drive letters (`C:`, `D:`), Linux organizes everything into a single tree starting at the root `/`. In practice, you usually work inside your user space (`/home`) so you do not alter system files or running services.

Contrairement à Windows qui utilise plusieurs lettres de lecteur (`C:`, `D:`), Linux organise tout dans un arbre unique qui commence à la racine `/`. En pratique, on travaille plutôt dans son espace utilisateur (`/home/<utilisateur>`) afin de ne pas altérer le système ni les services.

Main directories / Répertoires principaux :

 ![Image description](02VycVd.png)
 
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
