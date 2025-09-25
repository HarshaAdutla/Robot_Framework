
*** Settings ***
Documentation        Validating the child windows
Library              SeleniumLibrary
Library              Collections
Library              String
#Resource             ../Resources/resource2.robot
Test Teardown        Close Browser

*** Variables ***
${Chrome_Driver_Path}       /Users/harsha/PycharmProjects/RobotFramework/RobotFramework/Drivers/chromedriver
${URL}                      https://rahulshettyacademy.com/loginpagePractise/


*** Test Cases ***
Validate child window functionality
    [Tags]    SMOKE
    Open rahulshettyacademy page with chrome
    Select the child window link
    Verify user is Switched to child window
    Extract the Email from child window
    Switch to parent window and enter the Email


*** Keywords ***
Open rahulshettyacademy page with chrome
    Open Browser    ${URL}    chrome      ${Chrome_Driver_Path}
    Maximize Browser Window

Select the child window link
    Click Element    css:.blinkingText
    Sleep    4s

Verify user is Switched to child window
    Switch Window    NEW
    Sleep    4s
    Element Text Should Be    xpath:(//div[@class='inner-box'])/h1    DOCUMENTS REQUEST

Extract the Email from child window
    ${Text} =     Get Text    css:.red
    Log    ${Text}
#    In above step by using Get Text we gt entire text and it is stored in 'Text' variable.
#    Text - Please email us at mentor@rahulshettyacademy.com with below template to receive response
#    Now we need to extraxt the email which is in the middle of that line so we need to do some string operations.
#    In robotframework we need to import another library called String to perform any string operations.

    @{words} =     Split String    ${Text}    at
    Log    ${words}
#    In above step it will check where 'at' present in the above line string will splits  and after splitting the string
#    the words will be stored in list with indexes(starting from 0).
#    So we are storing them in a new list so we need to create a new list so we have to use @{<list name>}
#    Please email us- 0    mentor@rahulshettyacademy.com with below templ - 1  e to receive response - 2
#    As mentioned above these three strings will be stored in @{words} list with respective indexes.
#    We need email so we need to perform split on second list item(1s index item).
    ${text_split} =     Get From List    ${words}    1
    @{words_2} =     Split String    ${text_split}
#    Now Words_2 have 'mentor@rahulshettyacademy.com with below templ' this text we need to split with white space
#    In above I haven't mentioned anything so by default it will split the string by whitespace
    Log    ${words_2}
#    Now the list is ['mentor@rahulshettyacademy.com', 'with', 'below', 'templ']
#    We can take the 0th index which is email and switch back to main window and enter the email in the filed
    ${email} =     Get From List    ${words_2}    0
#    Now email is defined in this keyword, by default in robotframework variable life will be restricted to that keyword
#    If we want to use any variable which defined in another keyword then we need to make as 'Global Variable'
#    We can do that by setting it as "Set Global Variable"
    Set Global Variable    ${email}
   
Switch to parent window and enter the Email
    Switch Window    MAIN
#   This will switch the control to main window again
#   Now we need to check whether the control is switched to main window or not so I am checking the Title of the page.
    Title Should Be     LoginPage Practise | Rahul Shetty Academy
#   Now I am passing the extracted email id to the username field in the login form
    Input Text    id:username    ${email}
    Sleep    5s

