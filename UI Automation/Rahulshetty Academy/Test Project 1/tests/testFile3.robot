
# Here I am creating an END To END test Cases for Green Kart/Rahulshetty Pages

*** Settings ***
Documentation    Writing END TO END Test Cases
Library          SeleniumLibrary

*** Test Cases ***
Verify LoginFunctionality
    [Tags]    SMOKE
    Check with Valid Credentials
    Check with Invalid Credentials
    Check with Special Characters

Verify the Home Page
    [Tags]    SANITY
    Check with Valid Credentials
    Verify for the items in the page

Verify Adding Items To Cart
    [Tags]    REGRESSION
    Check with Valid Credentials
    Add Items To the Cart
    Complete The Shopping
