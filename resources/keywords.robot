*** Settings ***
Library     SeleniumLibrary
Variables   variables.py

*** Variables ***
${USERNAME_FIELD}      id=user-name
${PASSWORD_FIELD}      id=password
${LOGIN_BUTTON}        id=login-button
${ERROR_MESSAGE}       css=.error-message-container
${PRODUCT_TITLE}       css=.title
${CART_ICON}           css=.shopping_cart_link
${CART_BADGE}          css=.shopping_cart_badge
${FINISH_BUTTON}       id=finish

*** Keywords ***
Ouvrir Swag Labs
    Open Browser    ${URL}    ${BROWSER}
    Set Window Size    1920    1080
    Wait Until Element Is Visible    ${LOGIN_BUTTON}    10s

Fermer Navigateur
    Close All Browsers

Verifier Page Connexion
    Wait Until Element Is Visible    ${USERNAME_FIELD}    10s
    Wait Until Element Is Visible    ${PASSWORD_FIELD}    10s
    Wait Until Element Is Visible    ${LOGIN_BUTTON}    10s

Lire Message Erreur
    Wait Until Element Is Visible    ${ERROR_MESSAGE}    5s
    ${message}=    Get Text    ${ERROR_MESSAGE}
    RETURN    ${message}

Verifier Message Erreur
    [Arguments]    ${message}
    ${message_actuel}=    Lire Message Erreur
    Should Be Equal    ${message_actuel}    ${message}

Verifier Titre Page
    [Arguments]    ${titre}
    Wait Until Element Is Visible    ${PRODUCT_TITLE}    10s
    Element Text Should Be    ${PRODUCT_TITLE}    ${titre}
