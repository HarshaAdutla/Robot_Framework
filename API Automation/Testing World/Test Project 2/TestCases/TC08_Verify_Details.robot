*** Settings ***
Documentation    Here In this script I am going to fetch one user details and I am verifying all the details with the expected values.
Library            RequestsLibrary
Library            RobotFramework
Library            Collections
Library            JSONLibrary

*** Variables ***
${base_url}        https://thetestingworldapi.com/
${get_url}        api/studentsDetails/
${student_id}        10553706
${get_json_response}
${expected_first_name}    
${expected_middle_name}    Tester
${expected_last_name}    QA
${expected_date_of_birth}    19/11/1991
*** Test Cases ***
Fetch User Details And Verify
    Fetch User Details
    Verify First Name And Middle Name And Lat Name
    Verify Date Of Birth
    
*** Keywords ***

Fetch User Details
    Create Session    GetAPI    ${base_url}
    ${response}=    GET On Session    GetAPI    ${get_url}${student_id}
    ${get_json_response}=    Set Variable    ${response.json()}
    Set Global Variable    ${get_json_response}
    ${status_code_as_integer}=    Set Variable    ${response.status_code}
    ${status_code}=    Convert To String    ${status_code_as_integer}
    Log To Console       ${status_Code}
    Should Be Equal    ${status_Code}    200

Verify First Name And Middle Name And Lat Name
        @{f_name_list}=    Get Value From Json    ${get_json_response}    data.first_name
        ${actual_first_name}=    Get From List    ${f_name_list}    0
        Should Be Empty    ${actual_first_name}
        
        @{m_name_list}=    Get Value From Json    ${get_json_response}    data.middle_name
        ${actual_middle_name}=    Get From List    ${m_name_list}    0
        Should Be Equal    ${actual_middle_name}    ${expected_middle_name}
        
        @{l_name_list}=    Get Value From Json    ${get_json_response}    data.last_name
        ${actual_last_name}=    Get From List    ${l_name_list}    0
        Should Be Equal    ${actual_last_name}    ${expected_last_name}
Verify Date Of Birth
        @{dob_list}=    Get Value From Json    ${get_json_response}    data.date_of_birth
        ${dob}=    Get From List    ${dob_list}    0
        Should Be Equal    ${dob}    ${expected_date_of_birth}


# Here in this script i have written one repeated code block which is Get value from json. We can optimize this by writing it on the resource file.
# And by passing json and required values as arguments to that keyword we can eliminate the repeated code block. We can see that in the coming scripts.