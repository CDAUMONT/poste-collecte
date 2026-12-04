# Poste de collecte

Le projet consiste à mettre en service un Raspberry Pi capable de collecter l'état du système et du réseau et de générer un rapport.

## Contenu du dépôt

Le dépôt contient :

- README.md → présente le projet et explique comment l'utiliser.
- .gitignore → indique à Git quels fichiers ne doivent pas être suivis.
- scripts/etat_systeme.sh → script qui collecte les informations du système et du réseau et génère le rapport.
- docs/installation.md → documentation de l'installation et de la mise en service du Raspberry Pi.
- docs/reseau.md → documentation de la configuration réseau du Raspberry Pi.

## Installation

Le projet est destiné à un Raspberry Pi. L'installation consiste à :

- préparer et configurer le Raspberry Pi ;
- configurer le réseau ;
- mettre en place l'accès SSH ;
- récupérer le dépôt GitHub ;
- rendre le script exécutable ;
- tester le script de collecte.

## Utilisation

Le script doit recevoir en argument le dossier dans lequel le rapport sera créé.


```bash
bash scripts/etat_systeme.sh /tmp
```
## Auteur

Clarence Daumont
