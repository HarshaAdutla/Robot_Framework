
*** Settings ***
Documentation        Verifying the Radio buttons and Dropdowns and alerts too
Library              SeleniumLibrary
Library              Collections
Resource             ../Resources/resource2.robot


*** Variables ***

*** Test Cases ***
Verify all the items in the shop home page
     [Tags]    SMOKE
    Open browser and go to rahulsheety page
    Fill the login form        ${User_name}      ${Valid_Password}
    Wait for the page to load    ${Home_Page}
    Verify the items in the shop
    Add Item to Cart        Blackberry

Select the Form and navigate to child window
    [Tags]    SMOKE    REGRESSION
    Open browser and go to rahulsheety page
    Fill the Login details and Form    ${User_name}      ${Valid_Password}


*** Keywords ***
Open browser and go to rahulsheety page
    Open Browser        ${URL}        chrome        ${Chrome_Driver_Path}
    Maximize Browser Window

Fill the login form
    [Arguments]    ${username}    ${password}
    Input Text        id:username    ${username}
    Input Password    id:password    ${password}
    Click Button    signInBtn

Wait for the page to load
    [Arguments]    ${element}
    Wait Until Element Is Visible     ${element}

Verify the items in the shop
    @{expected_List} =     Create List    iphone X    Samsung Note 8    Nokia Edge    Blackberry
    ${elements} =     Get WebElements        css:.card-title
    @{actual_List} =     Create List
    FOR    ${element}     IN    @{elements}
        Log    ${element.text}
        Append To List     ${actual_List}     ${element.text}
    END

    Lists Should Be Equal     ${expected_List}     ${actual_List}


Add Item to Cart
    [Arguments]    ${cardName}
    ${elements} =      Get WebElements        css:.card-title
    ${index} =     Set Variable    1
    FOR    ${element}    IN    @{elements}
        Log     ${element.text}
        Exit For Loop If    '${cardName}' == '${element.text}'
        ${index} =     Evaluate    ${index} + 1
    END
    Click Button        (//*[@class='card-footer'])[${index}]/button
    Sleep     4s

Fill the Login details and Form
    [Arguments]    ${username}    ${password}
    Sleep    4s
    Input Text        id:username    ${username}
    Input Password    id:password    ${password}
    Click Element    xpath:(//span[@class='radiotextsty'])[2]
    Sleep    2s
    Wait Until Element Is Visible        css:.modal-body
    Click Element    id:okayBtn
    Wait Until Element Is Not Visible    css:.modal-body
    Select From List By Value        css:select.form-control     teach
    Select Checkbox           terms         # xpath://input[@type='checkbox']        replaced xpath with ID as terms
    Checkbox Should Be Selected    xpath://input[@type='checkbox']
    Sleep    2s
    Click Button    signInBtn
    Sleep    4s
# Wait functions will wait for maximum of 5 seconds
