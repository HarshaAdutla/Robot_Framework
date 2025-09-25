
# Here I am trying to Perform End to End Testing but Post and Put Requests are not working Hence I will be working on the Get and Delete Requests.

# Whats is Request Chaining?
#    Request Chaining is nothing but using the response/ response values in another request.
#    Ex:- Creating a new user using POST request and then fetch that user using the ID generated while creating.
#     Then verify the user details using multiple keywords and then update the user details using Put or Patch Request.
#    Then Fetch again using Get request verify whether the changes took place or not then Delete that user using the user ID.

#     To do this entire process we are using Post to Create and Get to Fetch and Put/Patch to Update the information then, Delete to delete the 
#     resource from the server.

# In this script I want to so request chaining but PUT and POST request are not working so I am just doing the request chaining between Get 
# and Delete Request.

#     This Entire process is called Request chaining.
*** Settings ***
Documentation    In  this script ia m going perform and end to end testing. Means I will be using Get, Post, Put, Delete Requests.
Library        RobotFramework
Library        RequestsLibrary
Library        JSONLibrary
Library        Collections

*** Variables ***
${base_url}        https://www.thetestingworldapi.com/
${get_url}         api/studentsDetails/             # No need to pass any data. Headers and Authorization should be passed if needed.
${post_url}        api/studentsDetails/             # Need to send the body, and headers.
${delete_url}      api/studentsDetails/        # We need to pass the ID from the test cases as argument.
${put_url}        api/studentsDetails/{id}         # We need to pass only the updated data only in the body  
${student_id}        10553694

${get_response}
*** Test Cases ***
Add New User To The Server
    Create New User Using Post Request

Fetch User Details From The Server
    [Tags]    SMOKE
    Fetch User Details Using Get Request

Change User Information
    Update User Details Using Put Request
    
Remove User From The Server
    [Tags]    SMOKE
    Delete User Details From The Server    ${user_id}
    
*** Keywords ***
#    The below Test case will create a new user in the server and checking the status code with expected value.
Create New User Using Post Request
    &{body}=    Create Dictionary    first_name=Harshavardhan    middle_name=Reddy    last_name=Nothing    date_of_birth=5/7/1996
    &{header}=    Create Dictionary    Content-type=application/json
    ${response}=    POST On Session    PosTestingWorldAPItAPI    ${post_url}    data=${body}    headers=${header}
    ${post_response}=    Set Variable    ${response.json()}
    ${statusCode}=    Set Variable    ${post_response.status_code}
    ${status_code}=    Convert To String    ${statusCode}
    Should Be Equal    ${status_code}    201
    
    
# In the below test case I am going to fetch the user details using get request. and verifying the status code.
Fetch user Details Using Get Request
    Create Session    TestingWorldAPI    ${base_url}
    ${response}=    GET On Session    TestingWorldAPI    ${get_url}10553706
    ${get_response}=    Set Variable    ${response.json()}
    ${statusCode}=    Set Variable    ${response.status_code}
    ${status_code}=    Convert To String    ${statusCode}
    Should Be Equal    ${status_code}    200
    Set Global Variable    ${get_response}
    @{user_id_as_list}=    Get Value From Json    ${get_response}    data.id
    ${user_id}=    Get From List    ${user_id_as_list}    0
    Set Global Variable    ${user_id}


Update User Details Using Put Request
    &{body}=    Create Dictionary    first_name=Namaste    middle-name=Guru    last_name=good morning    date_of_birth=5/7/1994
    &{header}=    Create Dictionary    Content-Type=application/json
    
    ${response}=    PUT On Session    TestingWorldAPI    ${put_url}${student_id}    data=${body}    headers=${header}
    ${statusCode}=    Set Variable    ${response.status_code}
    ${status_code}=    Convert To String    ${statusCode}
    Should Be Equal    ${status_code}    200
    
    
# Here I am extracting the ID from the above test case which is "Fetch user Details Using Get Request"
Delete User Details From The Server
    [Arguments]    ${user_id}
    @{user_id_as_list}=    Get Value From Json    ${get_response}    data.id
    ${user_id}=    Get From List    ${user_id_as_list}    0
    Create Session    TestingWorldAPI    ${base_url}
    ${response}=    DELETE On Session    TestingWorldAPI    ${delete_url}${user_id}
    ${delete_response}=    Set Variable    ${response.json()}
    @{message_as_list}=    Get Value From Json    ${delete_response}    msg
    ${message}=    Get From List    ${message_As_list}    0
    Should Contain     ${message}    Delete
    
    