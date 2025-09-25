
# In this Script I am going to do parameterizing the data.
# When we are checking the login flow we have different scenario's
# 1. Correct username, Invalid Password
# 2. Wrong username, Valid Password
# 3. Special characters


# To perform these test we have to pass all the sets of data, which we can achieve by parameterizing the data.

*** Settings ***
Documentation        Parameterizing the data to perform multiple tests
Library              SeleniumLibrary
Resource        ../resources/resource.robot
Test Setup            Open browser and URL        Firefox

*** Variables ***
${Chrome_Driver_Path}       /Users/harsha/PycharmProjects/RobotFramework/RobotFramework/Drivers/chromedriver
${URL}                      https://rahulshettyacademy.com/loginpagePractise/

# So we need to pass four sets of data to test cases as shown below
*** Test Cases ***    username    password
Invalid password          rahulshettyacademy    1234567
Invalid username          test                  Learning
Special characters        @#$                   Learning

# We need to define that test case as Test Template in the settings so that we can pass the parameters to it.
# Just image the above set as a xl sheet with test case_name column and username and password columns.

#Open rahulshetty page with url and validate the login form


# Open rahulshetty page with url and validate the login form       
#     Now this above test is a Test Template We don't have to mention it in the Test cases
#     We should define this in the Keywords. That's why commenting it here in test cases.

*** Keywords ***
Open rahulshetty page with url and validate the login form
    [Arguments]    ${username}    ${password}
    Open rahulshetty page with url
    Fill Login Form    ${username}    ${password}
Open rahulshetty page with url
    Open Browser    ${URL}     chrome     ${Chrome_Driver_Path}
    Maximize Browser Window

Fill login form
    [Arguments]    ${username}    ${password}
    Input Text    id:username    ${username}
    Input Password    id:password    ${password}
    Click Button    id:signInBtn
    Sleep    4s

# Here in this script we sent all the data in the test cases, We can pass the data through CSV.
# We have done it in the next script