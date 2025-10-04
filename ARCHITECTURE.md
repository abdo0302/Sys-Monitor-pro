# Documentation de l'Architecture - Sys-Monitor-pro

## 1. Vue d'ensemble

**Sys-Monitor-pro** est un système de surveillance complet pour Linux, conçu pour :

- Surveiller les ressources système (CPU, RAM, disque)
- Gérer et monitorer les processus actifs
- Vérifier l'état des services critiques (nginx, mysql, ssh)
- Contrôler la connectivité réseau
- Générer des rapports journaliers sous format HTML et des logs

Le projet est modulable et utilise des scripts Bash pour une installation et un déploiement simples.

---

## 2. Structure du projet

```
Sys-Monitor-pro/
├── main.sh   # Script principal
├── config/
│ ├── settings.conf  # Paramètres généraux (intervalle, chemins)
│ └── thresholds.conf  # Seuils CPU, RAM, disque
├── lib/
│ ├── logger.sh  # Fonctions de logging
│ ├── system_monitor.sh  # Surveillance CPU, RAM, disque
│ ├── process_manager.sh  # Gestion des processus
│ ├── service_checker.sh  # Vérification des services
│ └── network_utils.sh  # Vérification réseau
├── logs/  # Dossier des fichiers de logs
├── reports/  # Dossier des rapports HTML
└── README.md  # Documentation principale
```


## 3. Composants principaux

### 3.1 main.sh
- Point d’entrée du projet
- Charge les configurations et les librairies
- Exécute une boucle infinie qui :
  - Surveille le système
  - Gère les processus
  - Vérifie les services
  - Vérifie la connectivité réseau
  - Génère des rapports et logs

### 3.2 config/settings.conf
- Contient les paramètres globaux :
  - `INTERVAL` : intervalle entre chaque contrôle (en secondes)
  - `LOG_FILE` : chemin du fichier de log principal
  - `REPORT_DIR` : dossier où seront générés les rapports

### 3.3 config/thresholds.conf
- Contient les seuils critiques pour :
  - `CPU_THRESHOLD`
  - `MEMORY_THRESHOLD`
  - `DISK_THRESHOLD`

### 3.4 lib/logger.sh
- Fonctions pour écrire dans les logs :
  - `log_info`
  - `log_warn`
  - `log_error`

### 3.5 lib/system_monitor.sh
- Mesure l’utilisation des ressources CPU, RAM et disque
- Vérifie si elles dépassent les seuils configurés
- Génère des alertes dans les logs et le rapport HTML

### 3.6 lib/process_manager.sh
- Liste les processus consommant le plus de ressources CPU
- Peut être étendu pour gérer automatiquement les processus critiques

### 3.7 lib/service_checker.sh
- Vérifie l’état des services définis (`nginx`, `mysql`, `ssh`)
- Enregistre les résultats dans les logs et le rapport
- Support partiel pour WSL (système sans systemd)

### 3.8 lib/network_utils.sh
- Vérifie la connectivité Internet via ping
- Log les résultats et envoie des alertes en cas d’échec

---

## 4. Flux de données

1. **main.sh** lance la boucle principale  
2. Appelle **system_monitor.sh** → récupère l’état CPU, RAM, disque  
3. Appelle **process_manager.sh** → récupère les processus les plus consommateurs  
4. Appelle **service_checker.sh** → vérifie les services critiques  
5. Appelle **network_utils.sh** → vérifie la connectivité réseau  
6. Toutes les informations sont écrites dans **logs/sysmonitor.log**  
7. Génération du rapport HTML quotidien dans **reports/system_report_YYYYMMDD.html**

---

## 5. Sécurité et permissions

- Les scripts nécessitent des permissions d’exécution : `chmod +x *.sh`
- Les services doivent être installés et activés pour être monitorés correctement
- Les logs et rapports doivent être écrits dans des dossiers avec droits en écriture

---

## 7. Remarques

- Compatible avec Ubuntu (vrai système Linux recommandé)  
- Support partiel pour WSL (Windows Subsystem for Linux), mais certains services peuvent ne pas être détectés correctement  
- Génère des logs détaillés et des rapports HTML pour une visualisation facile

