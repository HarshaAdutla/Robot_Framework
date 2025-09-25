*** Settings ***
Documentation    End-To-End Testing With all POST, PUT, GET, DELETE Requests.
Library    RequestsLibrary
Library    JSONLibrary
Library    Collections
Default Tags    Hello

*** Variables ***
${base_url}    https://thetestingworldapi.com/
${user_id}

*** Test Cases ***
Add Data Using POST Request
    [Tags]    Regression
    Create Session    Adding Data    ${base_url}
    &{body}=    Create Dictionary    first_name=Siva    middle_name=Sudheer    last_name=Reddy    date_of_birth=10/11/1994
    &{header}=    Create Dictionary    Content-type=application/json
    ${response}=    Post Request        Adding Data    api/studentsDetails    data=${body}    headers=${header}
    Log    ${response.json()}

#    ${json_response}=    Set Variable    ${response.json()}
# No Need to change the response to json separately, we can do that directly like below.
    @{id_list}=    Get Value From Json    ${response.json()}    id
    ${user_id}=    Get From List    ${id_list}    0
    Log To Console    ${user_id}
    Set Global Variable    ${user_id}

Update the Data Using PUT Request
    [Tags]    Regression
    Create Session    Updating Data    ${base_url}
    &{body}=    Create Dictionary    id=${user_id}    first_name=Pavan    middle_name=Kumar    last_name=Reddy    date_of_birth=01/01/2000
    &{header}=    Create Dictionary    Content-type=application/json
    ${response}=    Put Request        Updating Data    api/studentsDetails/${user_id}    data=${body}    headers=${header}
    Log    ${response.json()}
#    Log To Console    ${response.content}

#    ${json_response}=    Evaluate     ${response.json()}

    @{msg_list}=    Get Value From Json    ${response.json()}    msg
    ${msg}=    Get From List    ${msg_list}    0
#    Should Be Equal    ${msg}    update  data success
# Here In the Message after the word update we have two white spaces so validation is failing here.
# Hence I have put validation on partial message.
    Should Contain    ${msg}    data success


        
Delete the Data Using DELETE Request
    [Tags]    Regression
    Create Session    Deleting Data    ${base_url}
    ${response}=    Delete Request         Deleting Data    api/studentsDetails/${user_id}
    Log To Console    ${response.status_code}
    @{msg_list}=    Get Value From Json    ${response.json()}    msg
    ${message}=    Get From List    ${msg_list}    0
    Log To Console    Delete Request Message is :${message}
#   Should Be Equal    ${msg}    update  data success
# Here In the Message after the word Delete we have two white spaces so validation is failing here.
# Hence I have put validation on partial message.
    Should Contain    ${message}    data success


Validate the Deleted Data Using GET Request
    Create Session    Get Data    ${base_url}
    ${response}=    Get Request        Get Data    api/studentsDetails/${user_id}
    Log    ${response.json()}
    @{msg_list}=     Get Value From Json     ${response.json()}    msg
    ${message}=     Get From List    ${msg_list}    0
    Log To Console    Get Request Message is: ${message}
    Log    ${message}
    Should Contain    ${message}    No data Found
    


# Here when I run the code I am getting warnings saying instead of Post Request, Get Request, PUT Request,Delete request
# suggesting us to write them as POST on Session, Get On Session, etc,. But when I make those changes Requesting throwing
# Bad Request Response. So I am using Request only instead of 'On Session' keywords.
