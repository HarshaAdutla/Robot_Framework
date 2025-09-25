import json

def read_json_content_with_python():
    file = open("/Users/harsha/Downloads/getResponse.json", "r")
    jsonfile = file.read()
    json_content = json.loads(jsonfile)
    return json_content


