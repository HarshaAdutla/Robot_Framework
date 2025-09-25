*** Settings ***
Library    RequestsLibrary
Library    JSONLibrary
Library    Collections

*** Variables ***
${base_url}    https://thetestingworldapi.com/
${id}
*** Test Cases ***
Validate the POST Request By Adding Data
    [Tags]    Smoke
    Create Session    ADD Data    ${base_url}
    &{body}=    Create Dictionary    first_name=Nothing    middle_name=Something    last_name=Anything    date_of_birth=12/12/1998
    &{header}=    Create Dictionary    Content-Type=application/json
    ${response}=     Post Request    ADD Data    api/studentsDetails    data=${body}    headers=${header}
    ${code}=     Convert To String    ${response.status_code}
    Log To Console    ${response.content}
    Should Be Equal    ${code}    201
    ${json_response}=     To Json    ${response.content}
    @{id_from_json}=    Get Value From Json    ${json_response}    id
    ${id}=    Get From List    ${id_from_json}    0
#    ${id_from_post_request} =    Get Value From Json    ${json_response}    id
    Log To Console    Generated ID is: ${id}
    Set Global Variable    ${id}

Validate the PUT Request By Updating the Data
    [Tags]    Smoke
    Create Session    Update the Data    ${base_url}
    &{body}=     Create Dictionary    id=${id}    first_name=Viswa    middle_name=Evariki Telusu Ra    last_name=Reddy    date_of_birth=16/12/1992
    &{header}=    Create Dictionary    Content-Type=application/json
    ${response}=    Put Request    Update the Data    api/studentsDetails/${id}    data=${body}    headers=${header}
    Convert To String    ${response.status_code}
    ${json_response}=    To Json    ${response.content}
    Log To Console    ${json_response}
    @{status_list}=    Get Value From Json    ${json_response}    status
    ${status}=    Get From List    ${status_list}    0
    Should Be Equal    ${status}    true
    