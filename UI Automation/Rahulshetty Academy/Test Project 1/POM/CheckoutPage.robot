
*** Settings ***
Documentation        We will be working on checkout page.
Library              SeleniumLibrary
Resource             ../Resources/resource.robot

*** Variables ***
${checkout_button}            css:.btn-success
${country_name_input_box}     id:country
${Success_Message}            xpath://div[contains(@class, 'alert-success')]


*** Keywords ***

Select Country name And Select terms
    [Arguments]    ${country_name}
    Input Text    ${country_name_input_box}           ${country_name}
    Sleep    3s
    Wait Until Element Is Located In The Page    xpath://a[text()='${country_name}']
    Click Element    xpath://a[text()='${country_name}']
    Click Element        css:.checkbox label
    Sleep    2s
    Click Element    css:.btn-success

Verify the Success Message
    Wait Until Element Is Located In The Page        ${Success_Message}
    Element Should Contain    ${Success_Message}    Success!
    Page Should Contain    Success!    # We can use any method to verify the subtext
    ${actual_message} =    Get Text    ${Success_Message}
    Log    ${actual_message}




#Purchase and verify the Success message
