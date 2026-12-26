*** Settings ***
Library    SeleniumLibrary
Resource   ../../../variables/web_variables.resource

*** Variables ***
${USERNAME_INPUT}    id:user-name
${PASSWORD_INPUT}    id:password
${LOGIN_BUTTON}      id:login-button
${PRODUCTS_TITLE}    css:span.title

*** Keywords ***
Open Login Page
    Open Browser    ${WEB_BASE_URL}    ${BROWSER}
    Maximize Browser Window
    Wait Until Element Is Visible    ${USERNAME_INPUT}    ${TIMEOUT}

Login With Credentials
    [Arguments]    ${username}    ${password}
    Input Text    ${USERNAME_INPUT}    ${username}
    Input Password    ${PASSWORD_INPUT}    ${password}
    Click Element    ${LOGIN_BUTTON}

Verify Products Page
    Wait Until Element Is Visible    ${PRODUCTS_TITLE}    ${TIMEOUT}
    Element Text Should Be    ${PRODUCTS_TITLE}    Products
