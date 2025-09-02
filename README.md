# 🌦️ Météo Sénégal – Projet Flutter
Examen Développement Mobile – LIAGE / ISI KM 2025

---

## 👨‍💻 Auteurs
- **Nom Prénom** Pape Omar Gueye

---

## 🎯 Objectif
Développer une application Flutter qui :
- Récupère des données météo en temps réel depuis **OpenWeatherMap API**.
- Affiche une **jauge animée** pendant le chargement.
- Montre les résultats météo de **5 villes du Sénégal** dans un **tableau interactif**.
- Permet d’accéder à une page **Détails** avec plus d’infos et la **carte Google Maps**.
- Gère les erreurs (clé invalide, pas de connexion) avec un message + bouton **Réessayer**.
- Propose un mode **clair / sombre** automatique.

---

## 🖥️ Fonctionnalités
✅ Écran d’accueil avec bouton **Commencer**  
✅ Écran principal avec jauge + messages tournants  
✅ Récupération météo pour **Dakar, Thiès, Saint-Louis, Ziguinchor, Kaolack**  
✅ Tableau interactif : Température, Météo, Vent, Humidité  
✅ Bouton **Détails** pour chaque ville → affiche infos + Google Maps  
✅ Mode clair 🌞 / sombre 🌙 selon le système  
✅ Gestion des erreurs API / Internet  
✅ Bouton **Recommencer** après chargement

---

## 🛠️ Technologies utilisées
- **Flutter 3.x**
- **Dart**
- **Provider** (gestion d’état)
- **Dio + Retrofit** (appels API)
- **Google Maps Flutter**
- **Intl** (formatage)
- **OpenWeatherMap API**

---

## 🚀 Installation & Lancement

### 1. Cloner le projet
```bash
git clone <lien_du_repo>
cd meteo_app
