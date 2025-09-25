*** Settings ***
Documentation    Deleting A resource/user using DELETE Request
Library        RequestsLibrary
Library        JSONLibrary
Library        Collections

*** Variables ***
${student_id}    10545794
${base_url}      https://www.thetestingworldapi.com/
${delete_url}    api/studentsDetails/
${user_id}       10553691

*** Test Cases ***
Delete User From The Server
    Remove User Details Using Delete Request

*** Keywords ***
Remove User Details Using Delete Request
    Create Session    DeleteAPI    ${base_url}
    ${delete_response}=    DELETE On Session    DeleteAPI    ${delete_url}${user_id}    # We need to pass the user id which we want to delete.
    ${status_code}=    Convert To String    ${delete_response.status_code}
    Log    "Status Code is:" ${status_code}
    Should Be Equal    ${status_code}    200
    ${json_delete_response}=    Set Variable        ${delete_response.json()}        # Converting the response to JSON.
#    Set Global Variable    ${json_delete_response}
    Log    ${json_delete_response}

