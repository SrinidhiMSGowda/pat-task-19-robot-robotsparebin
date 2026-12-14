*** Settings ***
Documentation     Login test for https://robotsparebinindustries.com (keyword-driven).
Resource          ../resources/keywords.robot
Test Setup        Open Application
Test Teardown     Close Application

*** Test Cases ***
Login Page Is Displayed
    [Documentation]    The login form is shown when the application opens.
    [Tags]    smoke
    Verify Login Page Is Displayed

Valid Login And Logout
    [Documentation]    Log in with valid credentials, verify the landing page, then log out.
    [Tags]    login
    Login With Valid Credentials
    Verify Login Succeeded
    Logout
    Verify Login Page Is Displayed
