*** Settings ***
Resource    keywords.robot
Library    Dialogs

*** Keywords ***
Commencer Commande
    Click Button    id=checkout
    Wait Until Location Contains    checkout-step-one.html    15s
    Wait Until Element Is Visible    id=first-name    15s

Aller Au Checkout
    Commencer Commande

Remplir Informations Client
    Input Text    id=first-name       ${FIRST_NAME}
    Input Text    id=last-name        ${LAST_NAME}
    Input Text    id=postal-code      ${POSTAL_CODE}

Remplir Informations Commande
    Remplir Informations Client

Continuer Commande
    Click Button    id=continue
    #Pause Execution    Vérifie la page avant de continuer
    Wait Until Element Is Visible    ${FINISH_BUTTON}    10s

Valider Commande
    Click Button    ${FINISH_BUTTON}
    Wait Until Element Is Visible    css=.complete-header    10s

Terminer Commande
    Valider Commande

Verifier Commande Terminee
    Element Text Should Be    css=.complete-header    Thank you for your order!

Verifier Confirmation Commande
    Verifier Commande Terminee
