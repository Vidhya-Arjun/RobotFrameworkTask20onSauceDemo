*** Settings ***
Documentation     This is a test suite for validating the login functionality of the Robot Spare Bin Industries website
Resource    ../resources/Conftest.robot
Resource    env.robot
Resource    ../steps/steps_loginpage_execution.robot

Test Setup    Open Application      ${BROWSER}    ${QA_URL}
Test Teardown    Close Application

*** Test Cases ***
To validate login with valid credentials And User is in Products page
    Login To Application using valid credentials   ${VALID_USERNAME}    ${VALID_PASSWORD}

To validate login with invalid credentials
    Login To Application using invalid credentials    ${INVALID_USERNAME}    ${INVALID_PASSWORD}

To validate User is able to verify product is correctly listed in cart
    Verify Product is correctly listed in cart

To validate User add Correct items and quantity is listed in cart
    Verify Correct items and quantity is listed in cart


