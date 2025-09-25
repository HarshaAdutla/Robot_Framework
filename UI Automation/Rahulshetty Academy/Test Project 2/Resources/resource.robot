# In resource file also we can have all the Four section ( Settings, Variables, Test Cases, Keywords)

*** Settings ***
Documentation        A Resource file with reusable keywords and variables
Library              SeleniumLibrary

*** Variables ***
${Chrome_Driver_Path}       /Users/harsha/PycharmProjects/RobotFramework/RobotFramework/Drivers/chromedriver
${URL}                      https://rahulshettyacademy.com/loginpagePractise/
${User_name}                rahulshettyacademy
${Valid_Password}           learning
${Invalid_password}         123456
${Error_Message}            css:.alert_danger
${Home_Page}                css:.nav-link

${Chrome_Driver_Path}       /Users/harsha/PycharmProjects/RobotFramework/RobotFramework/Drivers/chromedriver
${URL}                      https://rahulshettyacademy.com/loginpagePractise/
${User_name}                rahulshettyacademy
${Valid_Password}           learning
${Home_Page}                css:.nav-link
#*** Test Cases ***


*** Keywords ***
Open browser and go to rahulsheety page
    Open Browser        ${URL}        chrome        ${Chrome_Driver_Path}
    Maximize Browser Window

Open browser and URL
    [Arguments]    ${Browser_Name}
    Create Webdriver            ${URL}        ${Browser_Name}        executable_path=Drivers/${Browser_Name}
    Maximize Browser Window

Wait until element is located in the page
    [Arguments]    ${page_locator}
    Wait Until Element Is Visible    ${page_locator}