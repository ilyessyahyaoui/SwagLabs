*** Settings ***
Resource    keywords.robot

*** Keywords ***
Verifier Affichage Catalogue
    Verifier Titre Page    Products
    Wait Until Element Is Visible    css=.inventory_list    10s
    Page Should Contain Element    css=.inventory_item

Verifier Catalogue
    Verifier Affichage Catalogue

Trier Produits
    [Arguments]    ${option}
    Select From List By Label    css=.product_sort_container    ${option}

Trier Produits Par Nom Croissant
    Trier Produits    Name (A to Z)

Verifier Premier Produit
    [Arguments]    ${nom_attendu}
    ${premier_produit}=    Get Text    css=.inventory_item_name
    Should Be Equal    ${premier_produit}    ${nom_attendu}

Verifier Tri A-Z
    Trier Produits Par Nom Croissant
    Verifier Premier Produit    Sauce Labs Backpack
