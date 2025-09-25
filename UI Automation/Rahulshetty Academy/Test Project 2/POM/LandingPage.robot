*** Settings ***
Documentation        All the page objects and keywords of landing page
Library              SeleniumLibrary
Resource            ../Resources/resource.robot

*** Variables ***
${Error_Message}      css:.alert_danger
${Home_Page}                css:.nav-link

*** Keywords ***

Successful login
    [Arguments]    ${Username}    ${Valid_password}
    Input Text        id:username    ${Username}
    Input Password    id:password    ${Valid_password}
    Click Button    signInBtn
    Wait until element is located in the page   ${Home_Page}

Unsuccessful login
    [Arguments]    ${Username}    ${Invalid_password}
    Input Text        id:username    ${Username}
    Input Password    id:password    ${Invalid_password}
    Click Button    signInBtn
    Wait until element is located in the page    ${Error_Message}
    ${Err_Msg} =     Get Text    ${Error_Message}
    Log    ${Err_Msg}
    Element Text Should Be     ${Error_Message}     Incorrect username/password.