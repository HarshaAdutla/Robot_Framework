*** Settings ***
Documentation        All the Required resources will be mentioned here in this file.
Library              SeleniumLibrary
Library              Collections
Library              RequestsLibrary
Library              JSONLibrary
Library              ../ReadContent/ReadJsonContent.py


*** Variables ***
${URL}        https://rahulshettyacademy.com/loginpagePractise/
${Valid_UserName}        rahulshetty
${Valid_Password}        learning
${Invalid_UserName}      Nothing
${Invalid_Password}      123456

#${base_url}        https://thetestingworldapi.com/
#${relative_url}    api/studentsDetails/
${global_response}

*** Keywords ***
Open Any Browser and Land on the Page
    [Arguments]    ${Browser_Name}
    Open Browser        ${URL}    ${Browser_Name}
    Maximize Browser Window
#    Go To    ${URL}

Fetch and Validate Status Code
    [Arguments]    ${base_url}     ${relative_url}     ${student_ID}    ${expected_status_code}
    Create Session    FetchAPI    ${base_url}
    ${response}=    GET On Session        FetchAPI    ${relative_url}${student_ID}
    ${status_code}=    Convert To String    ${response.status_code}
    Should Be Equal    ${expected_status_code}    ${status_code}
    Set Suite Variable    ${global_response}    ${response.json()}
    Log    Global Response is:${global_response}
    [Return]    ${response}
# This will return the entire response to the Test Case Keyword and we captured it in a variable in the test case script
# In above Keyword I have set the response to global response so that I can perform multiple operations on the response-
# in the resource section.

Fetch A Value From The Response
    [Arguments]    ${value}
    Log    Global Response In another Test Case is: ${global_response}
    @{value_in_list}=    Get Value From Json    ${global_response}    data.${value}
    Log    ${value_in_list}
    ${actual_value}=    Get From List    ${value_in_list}        0
    Log   Student ${value} is: ${actual_value}

Fetch Same Value For Multiple Users
    [Arguments]   ${base_url}    ${relative_url}     ${users_list}    ${value}  ${expected_status_code}
    Create Session    FetchAPI    ${base_url}
    FOR    ${id}    IN    @{users_list}
        ${response}=    GET On Session        FetchAPI    ${relative_url}${id}
        ${status_code}=    Convert To String    ${response.status_code}
        Should Be Equal    ${expected_status_code}    ${status_code}
        @{value_in_list}=    Get Value From Json    ${response.json()}    data.${value}
        Log    ${value_in_list}
        ${actual_value}=    Get From List    ${value_in_list}        0
        Log   Student ${value} is: ${actual_value}
    END
        
Fetch Multiple Values For A User
    [Arguments]   ${base_url}    ${relative_url}    ${student_ID}  ${expected_status_code}    ${needed_values}
    Create Session    FetchAPI    ${base_url}
    ${response}=    GET On Session        FetchAPI    ${relative_url}${student_ID}
    ${status_code}=    Convert To String    ${response.status_code}
    Should Be Equal    ${expected_status_code}    ${status_code}
    FOR    ${value}    IN    @{needed_values}
        @{value_list}=    Get Value From Json    ${response.json()}    data.${value}
        ${actual_value}=    Get From List    ${value_list}    0
        Log    User ${value} is: ${actual_value}
    END
    
    
Fetch Different For Different Users
    [Arguments]    ${base_url}    ${relative_url}    ${students_ids}  ${expected_status_code}    ${needed_values}
    Create Session    FetchAPI    ${base_url}
    FOR    ${id}    IN    @{students_ids}
        ${response}=    GET On Session        FetchAPI    ${relative_url}${id}
        ${status_code}=    Convert To String    ${response.status_code}
        Should Be Equal    ${expected_status_code}    ${status_code}
        FOR    ${value}    IN    @{needed_values}
            @{value_list}=    Get Value From Json    ${response.json()}    data.${value}
            ${actual_value}=    Get From List    ${value_list}    0
            Log    User ${value} is: ${actual_value}
        END
    END

# Here in above I have extracted multiple data values from the response for multiple users by applying for loop inside -
# another for loop.


Fetch Request Content
    ${json_body}=    read_request_content
    [Return]    ${json_body}