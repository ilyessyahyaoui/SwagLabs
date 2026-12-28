*** Settings ***
Resource    keywords.robot

*** Keywords ***
Saisir Identifiants
    [Arguments]    ${username}    ${password}
    Input Text        ${USERNAME_FIELD}    ${username}
    Input Password    ${PASSWORD_FIELD}    ${password}

Cliquer Sur Connexion
    Click Button    ${LOGIN_BUTTON}

Se Connecter
    [Arguments]    ${username}=${STANDARD_USER}    ${password}=${PASSWORD}
    Saisir Identifiants    ${username}    ${password}
    Cliquer Sur Connexion

Verifier Connexion Reussie
    Wait Until Location Contains    inventory.html    10s
    Verifier Titre Page    Products

Se Deconnecter
    Click Button    id=react-burger-menu-btn
    Wait Until Element Is Visible    id=logout_sidebar_link    10s
    Click Link    id=logout_sidebar_link
    Wait Until Location Is    ${URL}
    Verifier Page Connexion
