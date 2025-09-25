*** Settings ***
Documentation    Here in this Script I am going to pass parameters to the request. We have onl;y param available for the API which I used here.
Library    RequestsLibrary
Library    JSONLibrary
Library    Collections

*** Variables ***
${base_url}        https://reqres.in/
${student_id}      10511584

*** Test Cases ***
Get Request With Params
    Get User details Using Params

*** Keywords ***
Get User details Using Params
    &{parameters}=    Create Dictionary    page=2        # Here Page is a Parameter
    Create Session    Get_API    ${base_url}
    ${response}=    GET On Session    Get_API    api/users    params=${parameters}
    ${json_response}=    Set Variable    ${response.json()}
    Log To Console    ${json_response}
    Log     ${json_response}
    Log To Console    ${response.status_code}
    Log        ${response.status_code}
    