*** Settings ***
Library    SeleniumLibrary
Resource   ../../../variables/web_variables.resource

*** Variables ***
${USERNAME_INPUT}    id:user-name
${PASSWORD_INPUT}    id:password
${LOGIN_BUTTON}      id:login-button
${LOGIN_ERROR}       css:h3[data-test="error"]
${CHROME_OPTIONS}    add_argument("--disable-features=PasswordLeakDetection");add_experimental_option("prefs", {"credentials_enable_service": False, "profile.password_manager_enabled": False, "profile.password_manager_leak_detection": False})

*** Keywords ***
Open Login Page
    Open Browser    ${WEB_BASE_URL}    ${BROWSER}    options=${CHROME_OPTIONS}
    Maximize Browser Window
    Wait Until Element Is Visible    ${USERNAME_INPUT}    ${TIMEOUT}

Login With Credentials
    [Arguments]    ${username}    ${password}
    Input Text    ${USERNAME_INPUT}    ${username}
    Input Password    ${PASSWORD_INPUT}    ${password}
    Click Element    ${LOGIN_BUTTON}

Verify Login Page
    Wait Until Element Is Visible    ${USERNAME_INPUT}    ${TIMEOUT}

Verify Login Error
    [Arguments]    ${expected_message}
    Wait Until Element Is Visible    ${LOGIN_ERROR}    ${TIMEOUT}
    Element Text Should Be    ${LOGIN_ERROR}    ${expected_message}

Close Web Browser
    Close All Browsers
