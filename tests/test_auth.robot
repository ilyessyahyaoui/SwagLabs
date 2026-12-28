*** Settings ***
Resource    ../resources/auth_keywords.robot
Resource    ../resources/catalogue_keywords.robot
Test Teardown    Fermer Navigateur

*** Test Cases ***
Afficher Page De Connexion
    Ouvrir Swag Labs
    Verifier Page Connexion

Connexion Avec Champs Vides
    Ouvrir Swag Labs
    Click Button    ${LOGIN_BUTTON}
    ${message}=    Lire Message Erreur
    Should Be Equal    ${message}    Epic sadface: Username is required

Connexion Avec Identifiants Incorrects
    Ouvrir Swag Labs
    Se Connecter    utilisateur_inconnu    mauvais_mot_de_passe
    ${message}=    Lire Message Erreur
    Should Be Equal    ${message}    Epic sadface: Username and password do not match any user in this service

Connexion Utilisateur Bloque
    Ouvrir Swag Labs
    Se Connecter    ${LOCKED_USER}    ${PASSWORD}
    ${message}=    Lire Message Erreur
    Should Be Equal    ${message}    Epic sadface: Sorry, this user has been locked out.

Connexion Reussie
    Ouvrir Swag Labs
    Se Connecter
    Verifier Catalogue

Deconnexion
    Ouvrir Swag Labs
    Se Connecter
    Verifier Catalogue
    Se Deconnecter
