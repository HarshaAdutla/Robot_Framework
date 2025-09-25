*** Settings ***
Documentation    Here in this script I am going to validate some of the data from the response
Library    RequestsLibrary
Library    Collections
Library    BuiltIn
Library    JSONLibrary

*** Variables ***
${base_url}        https://www.thetestingworldapi.com/
${relative_url}    api/studentsDetails/
${student_id}    10511584
*** Test Cases ***
Get Request Fetch And Validate Content
    Get User Details and Validate The Response

*** Keywords ***
Get User Details and Validate The Response
    Create Session    Get_API     ${base_url}
    ${response}=    GET On Session    Get_API    ${relative_url}${student_id}
    Log To Console    ${response.content}
    Log    ${response.content}
    ${json_response}=    Set Variable    ${response.json()}
    Log    ${json_response}
    @{first_name_as_list}=    Get Value From Json    ${json_response}    data.first_name
#   The above data.first_name was fetched from the json. I have used json path finder to locate the data.
    ${f_name}=    Get From List    ${first_name_as_list}    0
    Should Be Equal    ${f_name}    Testing
#   Here in the below line i have changed the expected value so the script will fail here. Just for the validation.
#   So I am commenting the below line.
#    Should Be Equal    ${f_name}    Testing3

# Note:- The Above Process of extracting data from the response will be optimized in the coming scripts.