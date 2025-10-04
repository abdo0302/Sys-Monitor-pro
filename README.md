# SysMonitor-Pro

**SysMonitor-Pro** est un outil de surveillance système complet pour Linux, permettant de suivre les ressources système, les processus, les services et la connectivité réseau en temps réel.

---

## Fonctionnalités

- Surveillance CPU, RAM et espace disque avec seuils configurables.
- Suivi des processus les plus gourmands en ressources.
- Vérification de l'état des services critiques (nginx, MySQL, SSH).
- Génération de rapports HTML quotidiens (`system_report_YYYYMMDD.html`).
- Journalisation complète dans `logs/sysmonitor.log`.
- Vérification de la connectivité réseau.

---

## Installation

1. Cloner le dépôt :
```bash
git clone https://github.com/abdo0302/Sys-Monitor-pro.git
cd Sys-Monitor-pro
```

2. Rendre le script principal exécutable :
```bash
chmod +x main.sh
```

3. Installer les dépendances nécessaires :
```bash
sudo apt update
sudo apt install bc -y
sudo apt install nginx mysql-server openssh-server -y
```

> **Remarque** : Assurez-vous que les services `nginx`, `mysql` et `ssh` sont installés et activés sur votre système Linux réel (pas WSL).

---

## Utilisation

Lancer le script principal :

```bash
./main.sh
```

Le script :
- Surveille les ressources système à intervalle régulier (défini dans `config/settings.conf`).
- Affiche les 5 processus les plus consommateurs de CPU.
- Vérifie les services essentiels et le réseau.
- Génère les logs et les rapports dans les dossiers `logs/` et `reports/`.

---

## Configuration

- `config/settings.conf` : Paramètres généraux (intervalle, fichiers logs, dossier rapports).  
- `config/thresholds.conf` : Seuils CPU, RAM et disque pour déclencher des alertes.

---

## Structure du projet

```
SysMonitor-Pro/
├─ config/
│  ├─ settings.conf
│  └─ thresholds.conf
├─ lib/
│  ├─ logger.sh
│  ├─ system_monitor.sh
│  ├─ process_manager.sh
│  ├─ service_checker.sh
│  └─ network_utils.sh
├─ logs/
├─ reports/
├─ main.sh
├─ README.md
└─ ARCHITECTURE.md
```


