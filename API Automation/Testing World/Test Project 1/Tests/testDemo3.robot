*** Settings ***
Library         RequestsLibrary
Library         Collections
Library         JSONLibrary

*** Variables ***
${base_url}        https://thetestingworldapi.com/
${dummy_movies_base_url}        https://dummyapi.online/


*** Test Cases ***
Validate Get Request For Students Information
    Create Session        API Testing            ${base_url}
    ${all_students}=      GET On Session         API Testing    api/studentsDetails
    ${status_code}=       Convert To String      ${all_students.status_code}
    Should Be Equal       ${status_code}         200
#    Log To Console       ${all_students.content}



Validate Get Movies Information Request
    Create Session    API_Testing    ${dummy_movies_base_url}
    ${movies_response}=     GET On Session    API_Testing    api/movies
    Log To Console    ${movies_response.status_code}        # Logs directly to the Console 
#    Log    ${movies_response.status_code}    # Logs to the log file
#    ${response_json}=     Log    ${movies_response.json()}    level=ERROR
# If it's level is ERROR it will log in both Log file and also in the Console because ERROR has high priority.

    ${status_code}=        Convert To String    ${movies_response.status_code}
#  When we get the response status code was in integer value so we need to convert this to string to do validations.

    Should Be Equal        ${status_code}        200
    ${all_movies}=         Set Variable          ${movies_response.json()}
    ${count}=              Evaluate              len(${all_movies})
    ${type}=               Evaluate              type(${count}).__name__
    Log To Console         ${count}
    Log                    ${count}
    Log To Console         ${type}
    Log                    ${type}
    FOR     ${movie_details}     IN    ${all_movies}
        ${movie_name}=    Get From Dictionary     ${movie_details}    movie
        Log                 Movie Name is: ${movie_name}
    END

Validate Get Request For Any One Students Information and Perform Validations
    Create Session         Students API             ${base_url}
    ${get_response}=       GET On Session           Students API        api/studentsDetails/10510094
    ${json_response}=      Set Variable             ${get_response.json()}
    Log To Console         Middle Name is: ${json_response}[data][middle_name]
    
#    ${name_type}=          Evaluate    type(${json_response}[data][middle_name]).__name__
#    Log To Console         ${name_type}
    ${response_name}=      Get Value From Json     ${json_response}        data.middle_name
    Log To Console         Response Name is: ${response_name}
    
#     *****************************************************
# Here if we see response name is in list so we need to extract it from a list.
    @{middle_name}=         Get Value From Json    ${json_response}        data.middle_name
    ${m_name_from_list}=    Get From List          ${middle_name}          0
# We are extracting from the list so we use index hence we have only one name the index is 0.
#     *****************************************************

    ${m_name}=              Set Variable           ${json_response}[data][middle_name]
    Should Be Equal         ${m_name}              Aubrey
    