*** Settings ***
Documentation        All the page objects and keywords of landing page
Library              SeleniumLibrary
Library              Collections
Library            ../customLibraries/ShopPage.py
Resource           ../Resources/resource.robot



*** Variables ***
${Home_Page}                css:.nav-link
${cardName}            Blackberry
@{required_items}            Blackberry        Nokia Edge        iphone X

*** Keywords ***

Wait for the page to load
    Wait until element is located in the page     ${Home_Page}


Verify the items in the shop
    @{expected_List} =     Create List    iphone X    Samsung Note 8    Nokia Edge    Blackberry
    ${elements} =     Get WebElements        css:.card-title
    @{actual_List} =     Create List
    FOR    ${element}     IN    @{elements}
        Log    ${element.text}
        Append To List     ${actual_List}     ${element.text}
    END

    Lists Should Be Equal     ${expected_List}     ${actual_List}

Add Items To Cart
    [Arguments]    ${required_items}
    Add items to the cart and verify    ${required_items}
    Set Global Variable    ${required_items}
#    Scroll Element Into View        css:.btn-primary
#    Click Element        css:.btn-primary
#    Sleep    5s

#Verify Items in the checkout page and proceed
#    @{all_items_in_checkout_page} =     Get Webelements    css:.media-body a
#    ${index} =     Set Variable    1
#    @{actual_items_in_checkout_page} =   Create List
#    FOR    ${item}    IN     ${all_items_in_checkout_page}
#        ${itemName} =     Get Text    css:.media-body a
#        Log     ${itemName}
#        IF    ${itemName}    IN    ${required_items}
#            Append To List    @{actual_items_in_checkout_page}    ${itemName}
#        END
#      ${index} =     Evaluate    index + 1