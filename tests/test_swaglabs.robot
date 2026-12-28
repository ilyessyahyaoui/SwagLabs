*** Settings ***
Resource          ../resources/keywords.robot
Variables         ../resources/variables.py
Test Teardown     Fermer Navigateur

*** Test Cases ***
Afficher Page De Connexion
    [Documentation]    Vérifier les éléments de la page de connexion.
    Ouvrir Swag Labs
    Verifier Page Connexion

Connexion Avec Champs Vides
    [Documentation]    Vérifier le message si les deux champs sont vides.
    Ouvrir Swag Labs
    Click Button    ${LOGIN_BUTTON}
    ${message}=    Lire Message Erreur
    Should Be Equal    ${message}    Epic sadface: Username is required

Connexion Avec Identifiants Incorrects
    [Documentation]    Vérifier le refus d'identifiants invalides.
    Ouvrir Swag Labs
    Se Connecter    utilisateur_inconnu    mauvais_mot_de_passe
    ${message}=    Lire Message Erreur
    Should Be Equal    ${message}    Epic sadface: Username and password do not match any user in this service

Connexion Utilisateur Bloque
    [Documentation]    Vérifier le refus du compte locked_out_user.
    Ouvrir Swag Labs
    Se Connecter    ${LOCKED_USER}    ${PASSWORD}
    ${message}=    Lire Message Erreur
    Should Be Equal    ${message}    Epic sadface: Sorry, this user has been locked out.

Connexion Reussie
    [Documentation]    Vérifier la connexion et l'affichage du catalogue.
    Ouvrir Swag Labs
    Se Connecter
    Verifier Catalogue

Deconnexion
    [Documentation]    Vérifier le retour à la page de connexion.
    Ouvrir Swag Labs
    Se Connecter
    Verifier Catalogue
    Se Deconnecter

Afficher Catalogue Et Produits
    [Documentation]    Vérifier que le catalogue contient des produits.
    Ouvrir Swag Labs
    Se Connecter
    Verifier Catalogue

Trier Produits A-Z
    [Documentation]    Vérifier le tri alphabétique.
    Ouvrir Swag Labs
    Se Connecter
    Trier Produits Par Nom Croissant
    Verifier Premier Produit    Sauce Labs Backpack

Ajouter Un Produit Au Panier
    [Documentation]    Vérifier l'ajout d'un produit au panier.
    Ouvrir Swag Labs
    Se Connecter
    Ajouter Sac A Dos Au Panier
    Ouvrir Panier
    Verifier Nombre Articles Panier    1

Ajouter Deux Produits Au Panier
    [Documentation]    Vérifier l'ajout de deux produits.
    Ouvrir Swag Labs
    Se Connecter
    Ajouter Sac A Dos Au Panier
    Ajouter Lampe Au Panier
    Ouvrir Panier
    Verifier Nombre Articles Panier    2

Supprimer Un Produit Du Panier
    [Documentation]    Vérifier la suppression d'un produit.
    Ouvrir Swag Labs
    Se Connecter
    Ajouter Sac A Dos Au Panier
    Ouvrir Panier
    Supprimer Sac A Dos Du Panier
    Verifier Nombre Articles Panier    0

Passer Une Commande
    [Documentation]    Vérifier le parcours complet d'achat.
    Ouvrir Swag Labs
    Se Connecter
    Ajouter Sac A Dos Au Panier
    Ouvrir Panier
    Verifier Nombre Articles Panier    1
    Aller Au Checkout
    Remplir Informations Commande
    Continuer Commande
    Wait Until Element Is Visible    ${FINISH_BUTTON}    10s
    Terminer Commande
    Verifier Confirmation Commande
