*** settings ***
Library    ../libraries/SeleniumWrapper.py
Resource    ../steps/steps_loginpage_execution.robot

*** Variables ***
${usernameinput_id}   user-name
${passwordinput_id}    password
${loginbutton_xpath}   //input[@id = 'login-button']
${error_message_xpath}   //h3[@data-test='error']
${hamburger_menu_button_xpath}    //button[@id='react-burger-menu-btn']
${logoutbutton_xpath}    //nav[@class='bm-item-list']/a[@id='logout_sidebar_link']


*** Keywords ***
Enter Username
    [Arguments]    ${username}
    Enter Text    id    ${usernameinput_id}    ${username}

Enter Password
    [Arguments]    ${password}
    Enter Text    id    ${passwordinput_id}    ${password}

Clicking On login Button
    Clicking Element  xpath  ${loginbutton_xpath}

Verify Login Failed Message
    [Arguments]    ${error_message_xpath}

    Wait Until Element Is Enabled   xpath  ${error_message_xpath}
    ${actual_text}=    Get Text    xpath    ${error_message_xpath}
    Should Be Equal   ${actual_text}    ${ERROR_MESSAGE_INVALID_LOGIN}

Verify Login Successful
    Wait Until Element Is Enabled   xpath  ${hamburger_menu_button_xpath}


Logout From Application
    Clicking Element  xpath   ${hamburger_menu_button_xpath}
    Wait Until Element Is Enabled    xpath    ${logoutbutton_xpath}
    Clicking Element  xpath   ${logoutbutton_xpath}


