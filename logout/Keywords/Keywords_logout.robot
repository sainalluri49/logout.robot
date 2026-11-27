
*** Settings ***
Library    SeleniumLibrary
Resource   ../Settings/Settings_logout.robot

*** Keywords ***
Testing The Website For The Logout Is Successful
    [Documentation]    Verify that user can logout from the application

    Open Browser    ${URL}    Chrome
    Maximize Browser Window

    # Enter username
    Wait Until Element Is Visible    ${USERNAME_FIELD}    timeout=15s
    Input Text    ${USERNAME_FIELD}    ${VALID_USERNAME}

    # Enter password
    Wait Until Element Is Visible    ${PASSWORD_FIELD}    timeout=15s
    Input Password    ${PASSWORD_FIELD}    ${VALID_PASSWORD}

    # Click Login
    Click Element    ${SUBMIT}

    # Click Logout
    Wait Until Element Is Visible    ${LOG_OUT}    timeout=15s
    Click Element    ${LOG_OUT}

    # Verify logout
    Wait Until Element Is Visible    ${USERNAME_FIELD}    timeout=15s
    Page Should Contain Element    ${SUBMIT}

    Log To Console    PASS: Login and logout completed successfully
    Close Browser
