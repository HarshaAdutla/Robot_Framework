*** Settings ***
Documentation    Here in this script I am going to add new data using POST Request
Library    RequestsLibrary
Library    JSONLibrary
Library    Collections

*** Variables ***
${base_url}    https://thetestingworldapi.com
${post_url}    /api/studentsDetails
*** Test Cases ***
Create New Resource Using Post Request        # This is a Test Case
    Add New User To The Server                # This is a Test Method in the above Test case
    
*** Keywords ***
Add New User To The Server
    Create Session    PostAPI     ${base_url}
    &{body}=    Create Dictionary    first_name=Harshavardhan    middle_name=Reddy    last_name=Nothing     date_of_birt=05/07/1998
    &{header}=    Create Dictionary    Content-Type=application/json
    
#    We need to pass body and headers to the post request.
    ${response}=    POST On Session    PostAPI    ${post_url}    data=${body}    headers=${header}
#   I have saved relative URL in the variable as ${post_url}.
    ${post_json_response}=    Set Variable    ${response.json()}
    Log    ${post_json_response}    
    
# Note:- Here in this the POST Request is not working throwing 400 Error.
