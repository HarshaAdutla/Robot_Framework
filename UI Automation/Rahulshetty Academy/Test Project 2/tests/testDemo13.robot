

# Here in this script I am continuing the process to the checkout page and will add country name and verify the success
# message

*** Settings ***
Documentation        Customized Keywords using python
Library              SeleniumLibrary
Library              String
Library            Collections
Library              ../customLibraries/ShopPage.py
Resource             ../Resources/resource.robot


*** Variables ***
@{required_items}            Blackberry        Nokia Edge        iphone X
${countryName}               Ind
${country_locator}           //a[text()='India']



*** Test Cases ***
Login To Rahulshetty Page And Verify
    Open chrome browser
    Go to rahulshetty page and login

Add Items To Cart
    Add items to the cart and verify    ${required_items}


# Till then it is the same previous script and test cases
Select Country Name
    Enter Country Details    ${countryName}


*** Keywords ***

Open chrome browser
    Create Webdriver    Chrome
    Maximize Browser Window
Go to rahulshetty page and login
    Go To    https://rahulshettyacademy.com/loginpagePractise/
    Input Text        id:username        rahulshettyacademy
    Input Password    id:password        learning
    Click Button        id:signInBtn
    Sleep    5s
    Title Should Be        ProtoCommerce
    
# Till then it is the same previous script.

Enter Country Details
    [Arguments]    ${countryName}
    Input Text    id:country    ${countryName}
    Wait Until Element Is Located In The Page    //a[text()='${countryName}']
    Click Button     //a[text()='${countryName}']
    Sleep    5s
    
    





