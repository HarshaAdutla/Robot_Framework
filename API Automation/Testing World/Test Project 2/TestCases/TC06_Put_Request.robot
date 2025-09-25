*** Settings ***
Documentation    Here in this script I am going to update an existing users data using PUT Request.
Library          RobotFramework
Library          RequestsLibrary
Library          Collections
Library          BuiltIn

*** Variables ***
${base_url}          https://www.thetestingworldapi.com/
${put_url}           api/studentsDetails/
${student_id}        10553694

*** Test Cases ***
Update User Details Using PUT Request
    Update User Details On The Server


*** Keywords ***
# For PUT Request we need to pass the entire data along with the updated values so we need to pass the body and headers. parameters if needed.
Update User Details On The Server
    Create Session    PutAPI    ${base_url}
    &{body}=    Create Dictionary    id=10553694    first_name=Daambar    middle_name=Neekendhuku Ra    last_name=QA    date_of_birth=19/11/1991
    &{header}=    Create Dictionary    Content-Type=application/json
    ${response}=    PUT On Session    PutAPI    ${put_url}${student_id}    data=${body}    headers=${header}
    ${put_json_response}=    Set Variable    ${response.json()}
    Log    ${put_json_response}


# For this I am getting 400 Client Error bcz the PUT Request is not working.
# We have another request too PATCH. PATCH is same as Put but we will send only the updated values only to the request, not the entire data.




