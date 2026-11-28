## Raccourcis :

| Raccourci | Signification | Exemple (si tu es dans `/home/user/Projet`) |
| :--- | :--- | :--- |
| `~` | Ton répertoire personnel | `~` → `/home/user` |
| `~nom` | Le répertoire personnel d'un autre utilisateur | `~ali` → `/home/ali` |
| `.` | Le répertoire courant | `.` → `/home/user/Projet` |
| `..` | Le répertoire parent | `..` → `/home/user` |
| `../..` | Deux niveaux au-dessus | `../..` → `/home` |
| `/` (au début) | La racine | `/` → la racine du système |
| `-` (avec `cd`) | Le répertoire précédent | `cd -` → retour au dossier d'avant |
| `~+` | Le répertoire courant (équivaut à `.`) | `~+` → `/home/user/Projet` |
| `~-` | Le répertoire précédent (équivaut à `-`) | `~-` → le dernier dossier visité |

Certaines variables du shell jouent le même rôle :

| Variable | Contenu | Équivaut à |
| :--- | :--- | :--- |
| `$HOME` | Ton répertoire personnel | `~` |
| `$PWD` | Le répertoire courant | `.` |
| `$OLDPWD` | Le répertoire précédent | `-` |

Tu peux les afficher avec `echo`, par exemple `echo $HOME` ou `echo ~`.

## Raccourcis pour désigner plusieurs fichiers

Ces caractères, appelés **jokers** (*wildcards*), servent à désigner plusieurs fichiers d'un coup. Ils sont très utilisés en bio-informatique :

| Joker | Signification | Exemple |
| :--- | :--- | :--- |
| `*` | N'importe quelle suite de caractères | `ls *.fasta` → tous les fichiers FASTA |
| `?` | Un seul caractère, n'importe lequel | `ls echantillon?.fq` → `echantillon1.fq`, `echantillon2.fq`… |
| `[ ]` | Un caractère parmi une liste | `ls rep[13]` → `rep1` et `rep3` |
| `{ }` | Plusieurs possibilités | `ls {rep1,rep3}` → `rep1` et `rep3` |

## Raccourcis clavier utiles dans le terminal

| Touche | Effet |
| :--- | :--- |
| `Tab` | Complète automatiquement un nom de fichier ou de commande |
| `↑` / `↓` | Rappelle les commandes précédentes |
| `Ctrl + C` | Interrompt la commande en cours |
| `Ctrl + L` | Efface l'écran (comme `clear`) |
| `Ctrl + R` | Recherche dans l'historique des commandes |

La touche `Tab` est la plus utile au quotidien : elle évite les fautes de frappe dans les chemins longs.
