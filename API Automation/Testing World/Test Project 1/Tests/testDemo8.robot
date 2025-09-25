*** Settings ***
Documentation    Here in this I am going to write test cases for GET, POST, DELETE, PUT request using resources file.
Library    RequestsLibrary
Library    JSONLibrary
Library    Collections
Resource    ../resources/apiResources.robot

*** Variables ***
${req_body}    {"first_name":"Siva", "middle_name":"Sudheer", "last_name":"Reddy", "date_of_birth":"00/00/000"}
&{header}      Content-type=application/json


*** Test Cases ***
Perform The POST request Operation
    ${response}=    Perform POST Request Operation    ${req_body}    ${header}
    Log To Console    ${response.content}
    

#Perform The GET request Operation
#Perform The PUT request Operation
#Perform The DELETE request Operation
*** Keywords ***
