from robot.api.deco import library, keyword


# Here class name should be same as file name.

@library
class Shop:
    @keyword
    def hellow_world(self):
        print("Hello ,Namaste")

# Above I have created a class but to convert that as  keyword we need to import some libraries as mentioned above.
# We need to annotate class as 'library' and method as 'keyword'.
# Now we can use this keyword in the robot script. In the keywords section.
# When we are using custom keywords we have to chane the _ with spaces in robotframework. Like
# if add_item_to_cart was the keyword which we defined in the python file, then we need to write it as
# 'add item to cart' / 'Add Item To Cart' in the robot script.


# In this script we have created keyword/ python function as 'hello_world' but in the script we mentioned it as
# 'Hello World'.