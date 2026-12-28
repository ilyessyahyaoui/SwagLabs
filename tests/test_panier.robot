*** Settings ***
Resource    ../resources/auth_keywords.robot
Resource    ../resources/panier_keywords.robot
Test Teardown    Fermer Navigateur

*** Test Cases ***
Ajouter Un Produit Au Panier
    Ouvrir Swag Labs
    Se Connecter
    Ajouter Sac A Dos Au Panier
    Ouvrir Panier
    Verifier Nombre Articles Panier    1

Ajouter Deux Produits Au Panier
    Ouvrir Swag Labs
    Se Connecter
    Ajouter Sac A Dos Au Panier
    Ajouter Lampe Au Panier
    Ouvrir Panier
    Verifier Nombre Articles Panier    2

Supprimer Un Produit Du Panier
    Ouvrir Swag Labs
    Se Connecter
    Ajouter Sac A Dos Au Panier
    Ouvrir Panier
    Supprimer Sac A Dos Du Panier
    Verifier Nombre Articles Panier    0
