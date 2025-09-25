

# In 'testDemo6' we have seen selecting an item (Single item) and adding it to the cart, for that we created a list and
# applied for loop and if condition.

#If we need to add multiple items then it will be very complex to do that in robotframework that's why we will  create
# out own keywords in python and use them in the robot script. Complexity will be less if we do this.



*** Settings ***
Documentation        Customized Keywords using python
Library              SeleniumLibrary
Library              String
Library               Collections
Library              ../customLibraries/ShopPage.py


*** Variables ***
@{required_items}            Blackberry        Nokia Edge        iphone X



*** Test Cases ***
Login To Rahulshetty Page And Verify
    Open chrome browser
    Go to rahulshetty page and login

Add Items To Cart
    Add items to the cart and verify    ${required_items}
#    Scroll Element Into View        css:.btn-primary
#    Click Element        css:.btn-primary

#    Above two refers to the same thing which I have already mentioned in the python file. Which is clicking on 
#    checkout button.
    Sleep    5s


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
    


# So here we have list of items that we need to add to the cart, so will create a python file in customizedLibraries
# directory nad we will create a customized keyword there we will import it here then will use it.


       






