*** Settings ***
Documentation     This is a test suite for validating the login functionality of the Robot Spare Bin Industries website
Library           ../libraries/SeleniumWrapper.py
Resource    ../pages/loginpage.robot

*** Keywords ***

Login To Application using valid credentials
    [Arguments]    ${VALID_USERNAME}    ${VALID_PASSWORD}
    Enter Username      ${VALID_USERNAME}
    Enter Password      ${VALID_PASSWORD}
    Wait Until Element Is Enabled    xpath    ${loginbutton_xpath}
    Clicking On login Button
    Wait Until Page Contains    Products
    Verify Login Successful
    Logout From Application
    Take Screenshot

Login To Application using invalid credentials
    [Arguments]    ${INVALID_USERNAME}    ${INVALID_PASSWORD}
    Enter Username      ${INVALID_USERNAME}
    Enter Password      ${INVALID_PASSWORD}
    Clicking On login Button
    Verify Login Failed Message    ${error_message_xpath}
    Take Screenshot