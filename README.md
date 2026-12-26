<div align="center">

  # Vidalossa

  **Une boutique en ligne sur mobile : catalogue, panier et paiement.**

  ![Flutter](https://img.shields.io/badge/Flutter-02569B?style=flat-square&logo=flutter&logoColor=white)
  ![Dart](https://img.shields.io/badge/Dart-0175C2?style=flat-square&logo=dart&logoColor=white)
  ![Firebase](https://img.shields.io/badge/Firebase-222222?style=flat-square&logo=firebase&logoColor=FFCA28)
  ![Provider](https://img.shields.io/badge/Provider-1B4F8F?style=flat-square)
  ![Flutterwave](https://img.shields.io/badge/Flutterwave-F5A623?style=flat-square)
</div>

<p align="center">
  <img src="assets/page_acceuil.jpeg" alt="Accueil : promotions et produits populaires" width="24%" />
  <img src="assets/category.jpeg" alt="Catégories de produits" width="24%" />
  <img src="assets/list_produit.jpeg" alt="Liste de produits" width="24%" />
  <img src="assets/produit_item.jpeg" alt="Fiche d'un produit" width="24%" />
</p>

## Ce que fait l'app

- **Compte** : inscription, connexion par e-mail ou avec Google, mot de passe oublié.
- **Catalogue** : produits classés par catégorie, avec une fiche détaillée.
- **Panier** : ajout de produits et calcul du total.
- **Paiement** : intégration de Flutterwave.
- **Messagerie et notifications** : avec Firestore et Firebase Cloud Messaging.
- **Carte** : la position de l'utilisateur sur l'écran des commandes.

## Lancer l'app

Le projet date de 2024 et demande un SDK Dart 2.19 ou plus récent, mais antérieur à la version 3.

```sh
git clone https://github.com/ClichyMercury/vidalossa.git
cd vidalossa
flutter pub get
flutter run
```

Pour utiliser vos propres services :

1. Créez un projet Firebase et lancez `flutterfire configure`.
2. Mettez votre clé publique Stripe dans `assets/config/stripe.json`.
3. Saisissez vos clés de test Flutterwave sur l'écran de paiement.
4. Pour la carte, passez votre clé TomTom au lancement : `flutter run --dart-define=TOMTOM_API_KEY=votre_cle`.

## Organisation du code

```
lib/
├── auth/       Connexion et accès à Firestore
├── models/     Produits, panier, utilisateur
├── Payments/   Intégration de Flutterwave
├── screens/    Écrans de l'app
└── widgets/    Composants réutilisables
```

## Auteur

**Gaël Sassan** : [gsdot.dev](https://gsdot.dev) · [GitHub](https://github.com/ClichyMercury)
