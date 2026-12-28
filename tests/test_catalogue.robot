*** Settings ***
Resource    ../resources/auth_keywords.robot
Resource    ../resources/catalogue_keywords.robot
Test Teardown    Fermer Navigateur
*** Test Cases ***
Afficher Catalogue Et Produits
    Ouvrir Swag Labs
    Se Connecter
    Verifier Catalogue

Trier Produits A-Z
    Ouvrir Swag Labs
    Se Connecter
    Trier Produits Par Nom Croissant
    Verifier Premier Produit    Sauce Labs Backpack
