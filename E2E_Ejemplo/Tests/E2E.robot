*** Settings ***
Library     SeleniumLibrary
Resource    ../Data/Variables.robot
Resource    ../Resources/Keywords.robot

*** Test Cases ***
TC_001_E2E_Flujo_Compra
    Open Browser  ${URL}  ${BROWSER}
    Page Should Contain    Swag Labs
    Login    ${valid_user}    ${valid_pwd}
    Page Should Contain Element    xpath=//span[@class='title']
    Wait Until Element Is Visible    xpath=(//img[@class='inventory_item_img'])[5]    10s
    Click Element    xpath=(//img[@class='inventory_item_img'])[5]
    Page Should Contain Element    id=back-to-products
    Click Element    name=add-to-cart
    Page Should Contain Element    css=span[class='shopping_cart_badge']
    Click Element    css=a[class='shopping_cart_link']
    Page Should Contain     Sauce Labs Onesie
    Click Button    id=checkout
    Page Should Contain     Checkout: Your Information
    Input Text    id=first-name    Saulin
    Input Text    id=last-name    Apodaca
    Input Text    id=postal-code    85000
    Click Element    id=continue
    Page Should Contain    Checkout: Overview
    Click Button    id=finish
    Page Should Contain    Thank you for your order!
    Click Button    id=back-to-products
    Page Should Contain    Products

    Close Browser

