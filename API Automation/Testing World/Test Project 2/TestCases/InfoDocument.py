"""
Before we jump into the API automation, we need to understand some concepts.

What is an API?
    API stands for Application Programming Interface.
    It is a set of rules and tools that lets different software applications talk to each other. It's like a bridge
    that allows two programs to share data and functionality.

What is the difference between REST api and SOAP api?
    REST api stands for Representational State Transfer api. It follows architectural style.
    REST is flexible and efficient, using HTTP methods and various data formats like JSON and XML.

    SOAP api stands for Simple Object Access Protocol api.
    SOAP is a protocol. Soap is more rigid and relaying on XML and specific protocol stack.
    SOAP primarily uses XML for data transmission.

What is Web Service?
    A web service is a way for two computers/systems to communicate through the network using standard protocols like HTTP.
    It allows one application (the client/user) to request data/functionality from another application(the server).
    Platform and language independent. Client and Server may build in different languages (Java & Python) it doesn't matter.

    Ex: Best example to explain the web service is a Waiter in a restaurant - it will take your request, takes to the
    kitchen, delivers the response back to you.

    Ex:
    Let's say I want to book a flight ticket from Bangalore to Mumbai.
    First, I will go to one website, in my case I am taking http://makemytrip.com. So will fill all the details like date
    and time.
    Here make my trip is an application which I am using to book a ticket, so make my trip is the clint.

    When I click on the Search button, it will send a request to all the airline servers and collect the data gave it as
    response.
    So it will send single/multi request to the airlines(multiple airlines).
"""

"""
So we will be automating these APIs using Robot Framework.
Robot Framework is an open-source automation framework used for Test automation. It is a keyword driven testing.
It follows tabular format.

With robot framework, we can automate UI and API. For UI, we use SeleniumLibrary and for API we use RequestsLibrary.

"""

"""
Structure of robot framework?
    Robot Framework has four sections. 1. Settings, 2. Variables, 3. Test Cases, 4. Keywords
    
Different files we use in robot framework id:
    1. Test case files (with .robot extension)   -> Used to write test cases
    2. Resource file (with .robot extension)     -> Used to write re-usable code
    3. Python file (with .py extension)          -> Used to write custom keywords
    4. Excel file (with .xlsx extension)         -> Used for test data
    5. JSON file (Response content)              -> Used fot the response content
    
    We will have other file types too for logs(.html files), which are report.html and log.html and output.xml. 

"""

"""
As mentioned above we have two different type of files which are Test cases files (testcase.robot) and resource file (resource.robot)
Test case will have all the four section of robot framework but the resource file will have only three section, except the 
Test Case section (*** Test Cases ***).

Bcz we should not write test cases inside the resource file. If we define the Test Case section in the resource file it will through an error.
So Resource file (resource.robot) will have Settings, Variables and Keywords.

"""

"""
When we hit any api, we will get some response from the server but that response won't be in the JSON, To validate that response and to perform 
any operation that response we need to convert that response to JSON.

When we extract status code from any response that code will be on Integer but when we try verifying with Should Be Equal this will expect a String so
we need to convert the status code to integer before validating.
JSON (JavaScript Object Notation) is most widely used format. To perform any operations on JSON we need to download JSON Library (JSONLibrary)to the Project.

"""


