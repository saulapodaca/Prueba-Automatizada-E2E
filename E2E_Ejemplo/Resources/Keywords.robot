*** Settings ***
Library     SeleniumLibrary

*** Keywords ***
Login
    [Arguments]     ${user}     ${password}
    Input Text    id=user-name    ${user}
    Input Password    id=password    ${password}
    Click Button    id=login-button