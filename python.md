#!/usr/bin/env python3
"""
linux_explorer.py
Petit outil d'exploration de l'arborescence Linux (chemins, fichiers cachés et métadonnées d'inode).
"""

import os
import stat
import sys
from datetime import datetime


def afficher_infos_chemin(chemin_cible: str) -> None:
    # Résout ~ (répertoire personnel) et transforme le chemin relatif en chemin absolu
    chemin_etendu = os.path.expanduser(chemin_cible)
    chemin_absolu = os.path.abspath(chemin_etendu)

    print(f"Répertoire personnel (~) : {os.path.expanduser('~')}")
    print(f"Répertoire courant (.)   : {os.getcwd()}")
    print(f"Chemin analysé (absolu)  : {chemin_absolu}")
    print("-" * 60)

    if not os.path.exists(chemin_absolu):
        print(f"Erreur : le chemin '{chemin_cible}' n'existe pas.")
        return

    if os.path.isdir(chemin_absolu):
        entrees = sorted(os.listdir(chemin_absolu))
        print(f"Contenu du dossier ({len(entrees)} éléments) :\n")
        for nom in entrees:
            chemin_complet = os.path.join(chemin_absolu, nom)
            infos = os.stat(chemin_complet)
            type_elem = "DOSSIER" if os.path.isdir(chemin_complet) else "FICHIER"
            cache = " [CACHÉ]" if nom.startswith(".") else ""
            droits = stat.filemode(infos.st_mode)
            print(
                f"{droits}  {type_elem:<7}  inode:{infos.st_ino:<10}  "
                f"{infos.st_size:>8} octets  {nom}{cache}"
            )
    else:
        infos = os.stat(chemin_absolu)
        droits = stat.filemode(infos.st_mode)
        date_modif = datetime.fromtimestamp(infos.st_mtime).strftime("%Y-%m-%d %H:%M:%S")
        print(f"Fichier       : {os.path.basename(chemin_absolu)}")
        print(f"Numéro inode  : {infos.st_ino}")
        print(f"Permissions   : {droits}")
        print(f"Taille        : {infos.st_size} octets")
        print(f"Modifié le    : {date_modif}")


if __name__ == "__main__":
    # Si aucun argument n'est donné, on analyse le répertoire courant "."
    cible = sys.argv[1] if len(sys.argv) > 1 else "."
    afficher_infos_chemin(cible)
