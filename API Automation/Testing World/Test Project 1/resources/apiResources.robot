*** Settings ***
Library    RequestsLibrary
Library    JSONLibrary
Library    Collections

*** Variables ***
${base_url}            https://thetestingworldapi.com/
${post_endpoint}       api/studentsDetails
${get_endpoint}        api/studentsDetails
${delete_endpoint}     api/studentsDetails/{id}
${put_endpoint}        api/studentsDetails/{id}

*** Keywords ***
Perform POST Request Operation
    [Arguments]    ${body}    ${headers}
    Create Session    ADD Data    ${base_url}
    ${response}=    POST On Session    ADD Data    ${post_endpoint}    data=${body}    headers=${headers}
    [Return]    ${response}

