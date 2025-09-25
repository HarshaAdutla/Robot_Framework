*** Settings ***
Documentation    All the repeated keywords will be defined here and will be used on the Test case Scripts.
Library    RequestsLibrary
Library    Collections
Library    BuiltIn
Library    JSONLibrary

*** Variables ***
${base_url}        https://www.thetestingworldapi.com/
${get_url}         api/studentsDetails             # No need to pass any data. Headers and Authorization should be passed if needed.
${post_url}        api/studentsDetails             # Need to send the body, and headers.
${delete_url}      api/studentsDetails/{id}        # We need to pass the ID from the test cases as argument.
${put_url}        api/studentsDetails/{id}         # We need to pass only the updated data only in the body  
#${student_id}
#${json_get_response}
*** Keywords ***
Hit a Get Request and Verify
    [Arguments]    ${student_id}
    Create Session    GetAPI    ${base_url}
    ${response}=    GET On Session    GetAPI    ${get_url}/${student_id}
    ${json_get_response}=     Set Variable    ${response.json()}
    Set Global Variable    ${json_get_response}
    
Get Value From the JSON Response
    [Arguments]    ${response}    ${value}
    ${value_as_list}=    Get Value From Json    ${json_get_response}    ${value}
    ${value}=    Get From List    ${value_As_list}    0
    [Return]    ${value}
Create A New User In The Server    # We need to pass body, headers and params from the test case when we are creating a new user.
    [Arguments]    ${body}    ${header}    ${param}
    Create Session    PostAPI    ${base_url}
    ${post_response}=    POST On Session    PostAPI    ${post_url}    data=${body}    headers=${header}    params=${param}
    Set Global Variable    ${post_response}
    
Remove User From Server
    [Arguments]    ${user_id}
    DELETE On Session    GetAPI    ${delete_url}/${user_id}        # We need to Pass the User Id which we want to delete from the Test case
    