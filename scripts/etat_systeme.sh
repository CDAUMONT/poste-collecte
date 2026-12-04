#!/bin/bash

# Vérifier qu'un dossier de destination a été fourni
if [ -z "$1" ]; then
    echo "Erreur : vous devez indiquer un dossier de destination."
    exit 1
fi

DEST="$1"

# Vérifier que le dossier existe
if [ ! -d "$DEST" ]; then
    echo "Erreur : le dossier '$DEST' n'existe pas."
    exit 1
fi

# Vérifier que le dossier est accessible en écriture
if [ ! -w "$DEST" ]; then
    echo "Erreur : le dossier '$DEST' n'est pas accessible en écriture."
    exit 1
fi

# Créer le nom du rapport avec la date et l'heure
DATE=$(date +"%Y%m%d_%H%M%S")
RAPPORT="$DEST/etat_${DATE}.txt"

# Création du rapport
{
    echo "========================================"
    echo "       RAPPORT D'ETAT DU SYSTEME"
    echo "========================================"
    echo

    echo "===== IDENTIFICATION ====="
    echo "Nom d'hôte : $(hostname)"
    echo "Utilisateur : $(whoami)"
    echo "Date : $(date)"
    echo "Architecture : $(uname -m)"
    echo

    echo "===== SYSTEME ====="
    echo "Version du noyau : $(uname -r)"
    echo "Temps de fonctionnement : $(uptime -p)"
    echo

    echo "===== RESSOURCES ====="
    echo "--- Espace disque ---"
    df -h
    echo
    echo "--- Mémoire disponible ---"
    free -h
    echo

    echo "===== RESEAU ====="
    echo "--- Adresses IP ---"
    ip addr
    echo
    echo "--- Passerelle ---"
    ip route
    echo
    echo "--- Serveurs DNS ---"
    cat /etc/resolv.conf
    echo

    echo "===== CONNECTIVITE ====="

    PASSERELLE=$(ip route | awk '/default/ {print $3; exit}')

    if [ -n "$PASSERELLE" ]; then
        echo "Test passerelle ($PASSERELLE) :"
        if ping -c 2 -W 2 "$PASSERELLE" > /dev/null 2>&1; then
            echo "OK"
        else
            echo "ECHEC"
        fi
    else
        echo "Aucune passerelle par défaut trouvée."
    fi

    echo
    echo "Test Internet (8.8.8.8) :"
    if ping -c 2 -W 2 8.8.8.8 > /dev/null 2>&1; then
        echo "OK"
    else
        echo "ECHEC"
    fi

    echo
    echo "Test DNS :"
    if getent hosts google.com > /dev/null 2>&1; then
        echo "OK"
    else
        echo "ECHEC"
    fi

    echo

    echo "===== PROCESSUS ====="
    echo "Les 5 processus les plus consommateurs de mémoire :"
    ps aux --sort=-%mem | head -n 6

} > "$RAPPORT"

# Afficher le chemin du rapport
echo "Rapport créé : $RAPPORT"

# Succès
exit 0
