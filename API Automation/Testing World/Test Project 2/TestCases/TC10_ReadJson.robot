
# When we are creating new user we use POSt request for the POST request we need to send the json body.
# So I have a json in my local storage i need to read that json file and upload that file to the post request as request body.
# In robot framework we don't have direct keywords to read data from a file. we can achieve this using python.
# So i have created a new directory with ReadContent name and there I will be writing the python script to read the local json file data.
# Then I am returning the data to the keyword defined in the resource file (resource2.robot) from there i will use that keyword in any test case.



*** Settings ***
Documentation      Read Json Content Using Python
Library            RequestsLibrary
Library            RobotFramework
Library            JSONLibrary
Library            Collections
Resource            ../resources/resource2.robot


*** Variables ***
${base_url}        https://www.thetestingworldapi.com/
${post_url}        api/studentsDetails/ 

*** Test Cases ***
Create New User Using Json
    ${json_content}    Fetch Request Content
    &{header}    Create Dictionary    Content-Type=application/json
    Log     ${json_content}
    Create Session    PostAPI    ${base_url}
    ${response}    POST On Session    PostAPI    ${post_url}    data=${json_content}    headers=${header}
    Log    ${response.content}


