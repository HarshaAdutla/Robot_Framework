*** Settings ***
Documentation        Here we are reading request body from a python file.
Library    JSONLibrary
Library    RequestsLibrary
Library    Collections
Resource    ../resources/resource.robot
Library    ../ReadContent/ReadJsonContent.py
*** Variables ***
${base_url}        https://thetestingworldapi.com/
${relative_url}    api/studentsDetails/
${student_ID}      10510451


*** Test Cases ***
Fetch Request Content
    Create Session    ADD Data    ${base_url}
    ${json_content}=    Fetch Request Content
    Log    ${json_content}
    &{header}=    Create Dictionary    Content-Type=application/json
    ${response}=     Post Request    ADD Data    api/studentsDetails    data=${json_content}    headers=${header}
    ${code}=     Convert To String    ${response.status_code}
    Log To Console    ${response.content}
    Should Be Equal    ${code}    201

