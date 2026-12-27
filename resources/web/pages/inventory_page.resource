*** Settings ***
Library    SeleniumLibrary
Resource   ../../../variables/web_variables.resource

*** Variables ***
${PRODUCTS_TITLE}    css:span.title
${MENU_BUTTON}       id:react-burger-menu-btn
${LOGOUT_LINK}       id:logout_sidebar_link

*** Keywords ***
Verify Products Page
    Wait Until Element Is Visible    ${PRODUCTS_TITLE}    ${TIMEOUT}
    Element Text Should Be    ${PRODUCTS_TITLE}    Products

Logout From Products Page
    Click Element    ${MENU_BUTTON}
    Wait Until Element Is Visible    ${LOGOUT_LINK}    ${TIMEOUT}
    Click Element    ${LOGOUT_LINK}
