*** Settings ***
Documentation        Shopping Groceries
Library              SeleniumLibrary
Library              Collections

*** Variables ***
${Greenkart_Webpage}        https://rahulshettyacademy.com/seleniumPractise/#/


*** Test Cases ***
Open The Browser And Go To The Website
    Open Chrome
    Navigate To The Webpage
Add Items To The Cart
    Search And Add Items To The Cart

Verify Items In The Cart
    Open The Shop Cart
#    Compare The Items in the Cart With Required List of Items
#
#Compare The Prices In The Cart
#    Get The Prices Of All Items
#    Compare The Price With Homepage Price
#
Apply Promo Code
    Apply Promo Code
    Verify That Promo Code Is Applied Or Not
#
#Check The Price Difference
#    Check The Total Amount After Promo Code applied
#    Compare With Items Total Amount
#
Place The Order
    Confirm The Order And Select The Country
#    Confirm The Order
#
#Confirm The Order Status
#    Check The Confirmation Status

*** Keywords ***
Open Chrome
    Create Webdriver        Chrome
    Maximize Browser Window
Navigate To The Webpage
    Go To    ${Greenkart_Webpage}
Search And Add Items To The Cart
    @{items} =     Create List    Brocolli    Brinjal
    FOR    ${item}     IN    @{items}
        Input Text    css:.search-keyword    ${item}
        Sleep    2s
        Click Element    xpath://div[@class='product-action']/button[@type='button']
        Sleep    4s
        Clear Element Text    css:.search-keyword
    END
    Click Element    css:.cart-icon
    Sleep    4s

Open The Shop Cart
    Click Element    //div[@class='action-block']/button[@type='button']
    Sleep    2s
#    ${items_in_cart} =     Get Webelements    css:.product-name
#    @{added_items} =     Create List
#    FOR    ${item}    IN    ${items_in_cart}
#        ${item_name} =     Get Text    ${item}
#        Log    ${item_name}
#    END

Apply Promo Code
    Input Text    css:.promoCode    rahulshettyacademy
    Click Button    css:.promoBtn

Verify That Promo Code Is Applied Or Not
    Wait Until Element Is Visible        css:.promoInfo    timeout=10s
    ${info} =     Get Text    css:.promoInfo
    Log    ${info}

Confirm The Order And Select The Country
    Click Button    //button[text()='Place Order']
    Sleep    2s
    Select From List By Value    xpath://select[option[text()="Select"]]    India
    Sleep    4s
    Select Checkbox    css:.chkAgree
    Click Button    xpath://button[text()='Proceed']
    Wait Until Element Is Visible        css:.wrapperTwo
    ${Success_message} =     Get Text    css:.wrapperTwo
    Log    ${Success_message}

