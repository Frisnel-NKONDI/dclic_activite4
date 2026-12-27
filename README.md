# Magazine Infos — Gestion des rédacteurs (Flutter + Firebase + MVC)

Application Flutter Android permettant de gérer les rédacteurs du magazine **Magazine Infos** avec un CRUD complet sur **Cloud Firestore**, structurée selon une architecture **MVC**.

> Atelier — Activité n°3 (Niveau approfondi)  
> Flutter + Firebase Firestore + Architecture MVC

---

## Fonctionnalités

- **Page d'accueil** : titre, image de couverture, description et menu Drawer
- **Drawer** : accès à *Ajouter un Rédacteur* et *Informations des Rédacteurs*
- **Ajouter un rédacteur** : formulaire validé (nom + spécialité) → Firestore
- **Lister les rédacteurs** : affichage en temps réel (`StreamBuilder`)
- **Modifier un rédacteur** : formulaire prérempli → mise à jour Firestore
- **Supprimer un rédacteur** : page de confirmation → suppression Firestore
- **Gestion des erreurs** : chargement, liste vide, messages de succès

---

## Packages utilisés

| Package | Rôle |
|---------|------|
| `firebase_core` | Initialisation de Firebase |
| `cloud_firestore` | Base de données Firestore (CRUD + temps réel) |
| `material_ui` | Widgets Material Design |

---

## Prérequis

- Flutter (version récente, canal stable)
- Android Studio / VS Code
- Android SDK + NDK
- Un appareil Android (physique recommandé) ou un émulateur
- Un projet Firebase avec Cloud Firestore

---

## Installation

### 1. Cloner le projet

```bash
git clone https://github.com/Frisnel-NKONDI/magazine_infos.git
cd magazine_infos
```
### 2. Installer les dépendances

```bash
flutter pub get
```
### 3. Configurer Firebase
 
1- Créer un projet sur Firebase Console

2- Créer une base Cloud Firestore (mode test pour le développement)

3- Créer la collection redacteurs avec les champs :

    - nom (string)

    - specialite (string)

4- Ajouter une application Android avec l'applicationId du projet

5- Télécharger google-services.json et le placer dans android/app/

6- Configurer Gradle :

    - android/settings.gradle.kts : ajouter id("com.google.gms.google-services") version "4.4.4" apply false

    - android/app/build.gradle.kts : ajouter id("com.google.gms.google-services") dans plugins + la BoM Firebase dans dependencies

### 4. Lancer l'application

```bash
flutter clean
flutter run
```

## Tester l'application

1- Ouvrir l'application → page d'accueil

2- Appuyer sur l'icône menu (hamburger) → le Drawer s'ouvre

3- Ajouter un Rédacteur → saisir nom + spécialité → valider

4- Informations des Rédacteurs → la liste se met à jour en temps réel

5- Sur une carte : icône crayon → modifier ; icône poubelle → supprimer

6- Vérifier dans la console Firebase que les documents sont bien créés/modifiés/supprimés

## Structure du projet

lib/
├── main.dart                          # Point d'entrée + PageAccueil + Drawer
├── models/
│   └── redacteur.dart                 # Modèle Redacteur (fromFirestore / toMap)
├── controllers/
│   └── redacteur_controller.dart      # CRUD Firestore centralisé
├── views/
│   ├── ajout_redacteur_page.dart      # Formulaire d'ajout
│   ├── redacteur_info_page.dart       # Liste temps réel (StreamBuilder)
│   ├── modifier_redacteur_page.dart   # Formulaire de modification
│   └── supprimer_redacteur_page.dart  # Confirmation de suppression
└── widgets/                           # Widgets réutilisables (accueil)

## Auteur

- Nom : Frisnel NKONDI

- Cours : Développement Mobile — Niveau Approfondi

- Activité : n°3 — Gestion des rédacteurs (Flutter + Firebase + MVC)

## Licence
Projet réalisé dans le cadre d'un cours. Usage pédagogique.