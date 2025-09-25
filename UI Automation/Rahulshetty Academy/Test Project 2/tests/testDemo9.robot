
# In this Script I am going to do extract the data from an external csv file.
# So here in this script I am creating another file in the resources section, in that file I am going to keep all the
# data. And I am fetching that data in the Settings section.
# To fetch the data we need to import one library called DataDriver.
# Once we import this library we need to provide the path of the resource file.
# And also we defined two more parameters which are optional but it's better to add utf_8 and dialect=unix.
# These two operators are varies from operating systems. Mac users definitely has to add dialect operator.



*** Settings ***
Documentation        Parameterizing the data to perform multiple tests
Library              SeleniumLibrary
Library              DataDriver        file=../resources/resource.csv    encoding= utf_8    dialect=unix
Test Template        Validate login functionality
Test Teardown        Close Browser


*** Variables ***
${Chrome_Driver_Path}       /Users/harsha/PycharmProjects/RobotFramework/RobotFramework/Drivers/chromedriver
${URL}                      https://rahulshettyacademy.com/loginpagePractise/

*** Test Cases ***
Login Functionality with user ${username} and password ${password}
# Login Functionality with ${username} and ${password}     rahulshetty    learning
# If the resource file corrupted or didn't found then it will use some default credentials which we defined as in
# the above line. It's better to keep some default credentials.
    

*** Keywords ***
Validate login functionality
    [Arguments]    ${username}    ${password}
    Open Browser    ${URL}    Chrome    ${Chrome_Driver_Path}
    Sleep    2s
    Input Text        id:username    ${username}
    Input Password    id:password    ${password}
    Sleep    2s
    Click Button    signInBtn