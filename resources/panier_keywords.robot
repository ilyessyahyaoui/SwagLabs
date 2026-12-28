*** Settings ***
Resource    keywords.robot

*** Keywords ***
Ajouter Sac Au Panier
    Click Button    id=add-to-cart-sauce-labs-backpack

Ajouter Sac A Dos Au Panier
    Ajouter Sac Au Panier

Ajouter Lampe Au Panier
    Click Button    id=add-to-cart-sauce-labs-bike-light

Ajouter Deux Produits Au Panier
    Ajouter Sac Au Panier
    Ajouter Lampe Au Panier

Ouvrir Panier
    Click Link    ${CART_ICON}
    Wait Until Element Is Visible    css=.cart_list    10s

Verifier Nombre Produits Panier
    [Arguments]    ${nombre}
    Verifier Nombre Articles Panier    ${nombre}

Verifier Nombre Articles Panier
    [Arguments]    ${nombre}
    ${nombre_reel}=    Get Element Count    css=.cart_item
    Should Be Equal As Integers    ${nombre_reel}    ${nombre}

Supprimer Sac Du Panier
    Click Button    id=remove-sauce-labs-backpack

Supprimer Sac A Dos Du Panier
    Supprimer Sac Du Panier
