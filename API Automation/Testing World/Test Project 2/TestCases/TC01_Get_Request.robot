*** Settings ***
Documentation    Here in this script I am going to hit an API with GET request.
Library    RequestsLibrary
Library    Collections
Library    BuiltIn

# Here in this Script we will be creating variables in the variables section and also in the test case section.
# Creating variables in the Variables section and in the Test Case section are different.

*** Variables ***
${base_url}    https://www.thetestingworldapi.com/


*** Test Cases ***
Get Request And Fetch Status Code
    Fetch User Details And verify Status Code


Get Request And Check With Wrong Status Code
    Fetch User Details And Verify With Wrong Status Code

*** Keywords ***
Fetch User Details And verify Status Code
#    Here Get Request And fetch Status Code is the Test case name and the next line was the test step to achieve the above test cases.
    Create Session    Get_API    ${base_url}
    ${response}=    GET On Session        Get_API        api/studentsDetails/10511583
    Log To Console    "Base URL is:" ${base_url}
    ${Get_Response}=     Set Variable    ${response.content}
    Log        "Response is:" ${Get_Response}
    Log        "Status Code is: ${response.status_code}
    ${statusCode}=     Convert To String    ${response.status_code}
    Should Be Equal    ${statusCode}        200
#   When we fetch status code from the response that will be on integer type, so when we try to check the status code equality that will through an error
#   because the status code which we sent was in the string type. So we need to convert the status code before checking the equality.

#   After hitting the request we are strong the response in the ${response} variable but when log this variable we didn't see any data.
#   We need to log the response content (${response.content}).


#   I am creating a new test case below to check the status code with wrong status code.

Fetch User Details And Verify With Wrong Status Code
    Create Session    Get_API    ${base_url}
    ${response}=    GET On Session    Get_API    api/studentsDetails/1257834
    ${statusCode}=    Convert To String    ${response.status_code}        # Status Code will be an Integer we need to convert this to String to validate.
    Log    ${response.status_code}
    Should Be Equal    ${statusCode}    400
    
# This Second test case will be failed (as Expected). Bcz we are checking with the wrong status code.



    