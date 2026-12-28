*** Settings ***
Resource    ../resources/auth_keywords.robot
Resource    ../resources/panier_keywords.robot
Resource    ../resources/commande_keywords.robot
Test Teardown    Fermer Navigateur

*** Test Cases ***
Passer Une Commande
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
