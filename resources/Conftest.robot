*** Settings ***
Library           ../libraries/SeleniumWrapper.py
Resource    env.robot
*** Keywords ***

#Step Up -- intialsing browser
Open Application
    [Arguments]    ${BROWSER}    ${QA_URL}
    Start Browser  ${BROWSER}     ${QA_URL}

#TEAR DOWN -- closing browser
Close Application
    Close App