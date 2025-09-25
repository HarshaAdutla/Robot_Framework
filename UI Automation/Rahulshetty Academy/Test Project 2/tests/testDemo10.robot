*** Settings ***
Documentation        Running a test template along with other test cases
Library              SeleniumLibrary
Library              String
Library              Collections
Test Template        Verify Login Functionality
Resource             ../Resources/resource2.robot

# In robot framework we can pass the data through CSV file. To do that we need to add another package in the settings
# section. we need to add 'DataDriver' package.

# Once we define test template we can't define any other test cases in the script.
# WE need add this in the settings>interpreter>search for robotframework-datadriver>Install package

*** Variables ***
${url} =     https://rahulshettyacademy.com/loginpagePractise/

*** Test Cases ***        username        password
Invalid Username          abcde          learning
Invalid Password          rahulshetty     12345
Special Characters        2@h%$           12345


#Verify Login Functionality
#    Open Rahulshetty web page
#    Enter the details
#    Wait for the error message
#    Check the error message

Add Item To The Cart
    Open browser and go to rahulsheety page
    Fill the Login details and Form    ${User_name}      ${Valid_Password}
    Choose one item        Blackberry
    Click on Add button
    Check in the cart

*** Keywords ***



Verify Login Functionality
    [Arguments]    ${User_name}    ${Valid_Password}
    Open Rahulshetty web page
    Maximize Browser Window
    Enter the details        ${User_name}      ${Valid_Password}
    Wait for the error message
    Check the error message
Open Rahulshetty web page
    Create Webdriver    Chrome
    Go To    ${url}
    Title Should Be    LoginPage Practise | Rahul Shetty Academy
    
Enter the details
    [Arguments]    ${username}    ${password}
    Input Text        id:username        ${username}
    Input Password    id:password        ${password}
    Click Button      id:signInBtn

Wait for the error message
    Wait Until Element Is Visible    css:.alert-danger
    ${Error_Message} =     Get Text    css:.alert-danger
    Log    ${Error_Message}
    Set Global Variable    ${Error_Message}


Check the error message
    Element Text Should Be    css:.alert-danger    Incorrect username/password.


# Adding Item to the Cart 2nd test Case

Open browser and go to rahulsheety page
    Create Webdriver    Chrome
    Go To    ${url}
    
Fill the Login details and Form
    [Arguments]    ${User_name}      ${Valid_Password}
    Input Text           id:username        ${User_name}
    Input Password       id:password        ${Valid_Password}
    Click Button       id:signInBtn
    
Choose one item
    [Arguments]        ${required_item}
    @{all_items} =    Get Webelements    css:.card-title
    ${index} =     Set Variable    1
    FOR    ${item}     IN    ${all_items}
        Log    ${item.text}
        Exit For Loop If    '${required_item}' =     '${item.text}'
        ${index} =     Evaluate    ${index} + 1
    END
    Set Global Variable    ${index}


Click on Add button
    Click Button    (//*[@class="card-footer"]) [${index}]/button
    Sleep    4s


Check in the cart
    Click Button    .btn-primary
    Sleep    5s


