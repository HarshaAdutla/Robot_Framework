
*** Settings ***
Documentation        Verifying the Radio buttons and Dropdowns and alerts too
Library              SeleniumLibrary
Library              Collections
Resource             ../Resources/resource.robot
Resource             ../POM/LandingPage.robot
Resource             ../POM/ShopPage.robot



*** Variables ***
@{required_items}            Blackberry        Nokia Edge        iphone X
${country_name}        Ind

*** Test Cases ***

Verify Successful Functionality
    Open browser and go to rahulshetty page
    LandingPage.Successful login        ${User_name}      ${Valid_Password}

Verify Unsuccessful Functionality
    Open browser and go to rahulshetty page
    LandingPage.Unsuccessful login        ${User_name}      ${Invalid_Password}

Verify all the items in the shop home page
    Open browser and go to rahulshetty page
    LandingPage.Successful login       ${User_name}      ${Valid_Password}
    ShopPage.Wait for the page to load
    ShopPage.Verify the items in the shop
    ShopPage.Add Items to Cart        ${required_items}
    Verify Items in the checkout page and proceed    ${required_items}


*** Keywords ***



# Here in this script we have completed adding items to the cart and going to the cart page. In the next script we will
# we will be working on the checkout page. For that we will create one more page object file and also one more python
# file.


