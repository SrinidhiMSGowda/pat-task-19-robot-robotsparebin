*** Settings ***
Documentation     Reusable keywords for the RobotSpareBin intranet.
Library           SeleniumLibrary
Library           OperatingSystem
Resource          variables.robot

*** Keywords ***
Open Application
    [Documentation]    Opens the browser on the intranet login page and waits for the form.
    ${options}=    Evaluate    selenium.webdriver.ChromeOptions()    modules=selenium.webdriver
    ${headless}=    Get Environment Variable    HEADLESS    0
    IF    '${headless}' == '1'
        Call Method    ${options}    add_argument    --headless\=new
    END
    Open Browser    ${URL}    ${BROWSER}    options=${options}
    Set Selenium Timeout    ${TIMEOUT}
    Wait Until Element Is Visible    ${USERNAME_FIELD}

Login With Valid Credentials
    [Documentation]    Types the demo username and password and submits the login form.
    Input Text        ${USERNAME_FIELD}    ${USERNAME}
    Input Password    ${PASSWORD_FIELD}    ${PASSWORD}
    Click Button      ${LOGIN_BUTTON}

Verify Login Succeeded
    [Documentation]    Login worked when the sales form and the Log out button are visible.
    Wait Until Element Is Visible    ${SALES_FORM}
    Element Should Be Visible        ${LOGOUT_BUTTON}

Logout
    [Documentation]    Clicks Log out and waits for the login form to return.
    Click Button    ${LOGOUT_BUTTON}
    Wait Until Element Is Visible    ${USERNAME_FIELD}

Verify Login Page Is Displayed
    [Documentation]    Username, password and the LOG IN button are on screen.
    Element Should Be Visible    ${USERNAME_FIELD}
    Element Should Be Visible    ${PASSWORD_FIELD}
    Element Should Be Visible    ${LOGIN_BUTTON}

Close Application
    [Documentation]    Closes every browser opened by the test.
    Close All Browsers
