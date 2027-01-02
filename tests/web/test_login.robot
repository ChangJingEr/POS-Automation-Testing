*** Settings ***
Resource         ../../resources/web/pages/login_page.resource
Resource         ../../resources/web/pages/inventory_page.resource
Test Teardown    Close Web Browser

*** Test Cases ***
TC_WEB_001 Valid User Login
    [Documentation]    驗證一般使用者可以成功登入並進入商品頁面。
    [Tags]    smoke    web    login    positive
    Open Login Page
    Login With Credentials    ${STANDARD_USERNAME}    ${STANDARD_PASSWORD}
    Verify Products Page

TC_WEB_002 Incorrect Password
    [Documentation]    驗證使用有效帳號搭配錯誤密碼時，系統會拒絕登入。
    [Tags]    web    login    negative
    Open Login Page
    Login With Credentials    ${STANDARD_USERNAME}    ${INVALID_PASSWORD}
    Verify Login Error    Epic sadface: Username and password do not match any user in this service

TC_WEB_003 Locked Account Login
    [Documentation]    驗證使用鎖定帳號登入時，系統會顯示帳號已鎖定的錯誤訊息。
    [Tags]    web    login    exception
    Open Login Page
    Login With Credentials    ${LOCKED_OUT_USERNAME}    ${STANDARD_PASSWORD}
    Verify Login Error    Epic sadface: Sorry, this user has been locked out.

TC_WEB_004 Empty Username
    [Documentation]    驗證帳號空白但密碼已輸入時送出表單，系統會顯示帳號必填錯誤。
    [Tags]    web    login    boundary
    Open Login Page
    Login With Credentials    ${EMPTY}    ${STANDARD_PASSWORD}
    Verify Login Error    Epic sadface: Username is required

TC_WEB_005 Logout And Login Again
    [Documentation]    驗證使用者登出後可以再次登入並進入商品頁面。
    [Tags]    web    login    regression
    Open Login Page
    Login With Credentials    ${STANDARD_USERNAME}    ${STANDARD_PASSWORD}
    Verify Products Page
    Logout From Products Page
    Verify Login Page
    Login With Credentials    ${STANDARD_USERNAME}    ${STANDARD_PASSWORD}
    Verify Products Page

TC_WEB_006 Empty Username And Password
    [Documentation]    驗證帳號與密碼皆空白時，系統會顯示帳號必填錯誤。
    [Tags]    web    login    boundary
    Open Login Page
    Login With Credentials    ${EMPTY}    ${EMPTY}
    Verify Login Error    Epic sadface: Username is required
