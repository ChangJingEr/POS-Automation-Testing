*** Settings ***
Resource         ../../resources/web/pages/login_page.resource
Test Teardown    Close All Browsers

*** Test Cases ***
TC_WEB_001 Valid User Login
    [Documentation]    Verify that a standard user can log in and reach the Products page.
    [Tags]    smoke    web    login
    Open Login Page
    Login With Credentials    ${STANDARD_USERNAME}    ${STANDARD_PASSWORD}
    Verify Products Page
