*** Settings ***
Documentation    Here I am going to create keywords which we are going to use in the multiple test cases.
Library        RobotFramework
Library        RequestsLibrary
Library        JSONLibrary
Library        Collections
Library        ../ReadContent/ReadJsonContent.py

*** Variables ***
${base_url}        https://www.thetestingworldapi.com/
${get_url}         api/studentsDetails/             # No need to pass any data. Headers and Authorization should be passed if needed.
${post_url}        api/studentsDetails/             # Need to send the body, and headers.
${delete_url}      api/studentsDetails/             # We need to pass the ID from the test cases as argument.
${put_url}        api/studentsDetails/{id}    

*** Keywords ***
Fetch User Details Using Get Request
    [Arguments]    ${user_id} 
    Create Session    GetAPI    ${base_url}
    ${response}=    GET On Session    GetAPI    ${get_url}10553707
    ${json_response}    Set Variable    ${response.json()}
    ${status_Code}    Set Variable    ${response.status_code}
    Set Global Variable      ${json_response}    # Made it as a global variable
    Set Global Variable    ${status_Code}        # Made it as a global variable
    @{data_list}    Get Value From Json    ${json_response}    data
    ${data}    Get From List    ${data_list}    0
    Set Global Variable    ${data}                # Made it as a global variable

Check The Status Code
    [Arguments]     ${get_response}
    ${status_code}=    Set Variable    ${get_response.status_code}
    RETURN    ${status_code}

Fetch Value From The Data
    [Arguments]    ${value}
    ${expected_value}    Get From Dictionary    ${data}    ${value}
    RETURN    ${expected_value}

Fetch Request Content
    ${json_body}    read_json_content_with_python
    RETURN    ${json_body}

# Once I got the response I have created two variables response and status code(${response} and ${response.status_Code}) then turned the response in to
# json. Then I kept those two variables (${response} and ${response.status_code}) as global variables.
# The response has two sections one is status and other is data. Data section is actually a dictionary, so i kept that dictionary as global variable.
# So that I can use that in any test case for further validations.

# It means I have made Three values as Global Values which are ${json_response}, ${status_code} and ${data}.
# It means I have made Three values as Global Values which are ${json_response}, ${status_code} and ${data}.

# When we import or chaining two different files we can use Resource    ../resource.robot but when we are using different files like java, python, txt, json
# We need to import it as Library only. If we import it as Resource it won't identify the Keyword.
