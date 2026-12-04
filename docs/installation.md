# Installation du Raspberry Pi

## 1. Préparation de la carte SD

- Télécharger Raspberry Pi Imager.
- Insérer la carte SD dans le PC.
- Installer Raspberry Pi OS sur la carte SD.
- Insérer la carte SD dans le Raspberry Pi.

## 2. Configuration du Raspberry Pi

- Démarrer le Raspberry Pi.
- Configurer le nom du Raspberry Pi.
- Configurer le réseau.
- Effectuer les mises à jour du système.

## 3. Configuration de SSH

Activer et configurer le service SSH afin de pouvoir administrer le Raspberry Pi à distance depuis le PC.

## 4. Accès SSH par clé

Configurer une clé SSH sur le PC afin de pouvoir se connecter au Raspberry Pi sans saisir de mot de passe.

## 5. Récupération du projet

Depuis le Raspberry Pi, récupérer le dépôt GitHub du projet `poste-collect`.

## 6. Installation du script

Se placer dans le dossier du projet et rendre le script exécutable :

```bash
chmod +x scripts/etat_systeme.sh
```

## 7. Test du script

Exécuter le script en indiquant un dossier de destination pour le rapport :

```bash
. etat_systeme.sh ~/poste-collect/scripts
```

Le script doit créer un rapport horodaté dans le dossier indiqué et afficher le chemin du fichier créé.
