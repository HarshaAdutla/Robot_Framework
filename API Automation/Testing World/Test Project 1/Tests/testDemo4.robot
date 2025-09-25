*** Settings ***
Library        RequestsLibrary
Library        JSONLibrary
Library        Collections

*** Variables ***
${base_url}        https://reqres.in
${testing_world_url}        https://thetestingworldapi.com/
${student_id}      10510209

*** Test Cases ***
Validate Get Request With Parameters
    Create Session    Get Request with Params    ${base_url}
    &{params}=     Create Dictionary    page=2
    ${response}=     Get Request    Get Request with Params    /api/users    params=${params}
    Log To Console    ${response.status_code}
#    Log To Console    ${response.content}
    ${json_response}=     Set Variable    ${response.json()}
    Log To Console    ${json_response}
    ${status_code}=     Convert To String    ${response.status_code}
    Should Be Equal    ${status_code}    200
    
    
Validate Delete Request
    Create Session    Delete Student Information    ${testing_world_url}
    ${response}=     Delete Request       Delete Student Information     api/studentsDetails/${student_id}
    Log To Console    ${response.status_code}
    Log To Console    ${response.content}
    ${json_response}=     To Json    ${response.content}
    @{status_list}=    Get Value From Json    ${json_response}    status
    ${status}=     Get From List    ${status_list}    0
    Should Be Equal    ${status}    true
