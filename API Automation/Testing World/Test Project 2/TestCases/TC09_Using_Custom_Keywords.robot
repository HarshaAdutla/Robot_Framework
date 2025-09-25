
# To do this we need to create a resource file with robot extension and keep all the repeated keywords inside the resource file.
# In Each test Method I am going fetch different value from the response. So I have created a common method fetch a value from the response in the
# resource file, so when ever i want to fetch a value I will simply call that method with the required value by passing it as argument.



*** Settings ***
Documentation    In this script I am going to create repeated keywords in resources file and then we will use them where ever we want.
Library        RobotFramework
Library        JSONLibrary
Library        RequestsLibrary
Resource        ../resources/resource2.robot

*** Variables ***
${user_id}        10553706

*** Test Cases ***
Get User Details Using User ID
    Fetch User Details Using Get Request    ${user_id} # Here we are passing the user id to the Test method and the test method is declared in the resource file.
    Verify Status Code
    Fetch User First Name And Verify
    Fetch User Middle Name And Verify
    Fetch User Last Name And Verify
    Fetch User Dob Name And Verify

*** Keywords ***
Verify Status Code
    Should Be Equal As Strings    ${status_code}    200
Fetch User First Name And Verify
    ${f_name}=    Fetch Value From The Data    first_name
    Log    ${f_name}
    Should Be Equal    ${f_name}    Tester
    
Fetch User Middle Name And Verify
    ${m_name}    Fetch Value From The Data    middle_name
    Log    ${m_name}
    Should Be Empty    ${m_name}
    
Fetch User Last Name And Verify
    ${l_name}    Fetch Value From The Data    last_name
    Log    ${l_name}
    Should Be Equal    ${l_name}    B

    
Fetch User Dob Name And Verify
    ${dob}    Fetch Value From The Data    date_of_birth
    Log    ${dob}
    Should Be Equal    ${dob}    19/11/1991
    



    
    
    