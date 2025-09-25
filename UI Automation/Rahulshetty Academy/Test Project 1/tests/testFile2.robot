

# Here in this cript I am continuing the previous script and I am adding the checkout page to the test cases
*** Settings ***
Documentation        Verifying the Radio buttons and Dropdowns and alerts too
Library              SeleniumLibrary
Library              Collections
Resource             ../Resources/resource.robot
Resource             ../POM/LandingPage.robot
Resource             ../POM/ShopPage.robot
Resource             ../POM/CheckoutPage.robot


*** Variables ***
@{required_items}            Blackberry        Nokia Edge        iphone X
${country_name}        India

*** Test Cases ***

Verify all the items in the shop home page
    Open browser and go to rahulshetty page
    LandingPage.Successful login       ${User_name}      ${Valid_Password}
    ShopPage.Wait for the page to load
    ShopPage.Verify the items in the shop
    ShopPage.Add Items to Cart        ${required_items}
    Verify Items in the checkout page and proceed    ${required_items}

Verify Checkout page and success message
    CheckoutPage.Select Country name And Select terms    ${country_name}
    CheckoutPage.Verify the Success Message
    


*** Keywords ***





