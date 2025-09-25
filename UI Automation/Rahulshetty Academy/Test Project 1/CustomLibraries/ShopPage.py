import time
from traceback import print_tb

from robot.api.deco import library, keyword
from robot.libraries.BuiltIn import BuiltIn
from robot.libraries.Collections import Collections


from robot.api import logger
# from robotlibcore import keyword



@library
class ShopPage:
    def __init__(self):
        self.selLib = BuiltIn().get_library_instance("SeleniumLibrary")
        self.colLib = BuiltIn().get_library_instance("Collections")
        self.bltLib = BuiltIn().get_library_instance("BuiltIn")

    @keyword
    def add_items_to_the_cart_and_verify(self, productsList):
        productsTitles = self.selLib.get_webelements("css:.card-title")
        i = 1
        for productTitle in productsTitles:
            if productTitle.text in productsList:
                self.selLib.click_button("xpath:(//*[@class='card-footer'])["+str(i)+"]/button")
            i = i + 1

        self.selLib.click_link("css:li.active a")

    @keyword
    def verify_items_in_the_checkout_page_and_proceed(self, expectedItemsList):
        actualItemList = self.selLib.get_webelements("css:h4[class='media-heading']")
        actualItems = self.bltLib.create_list()
        for item in actualItemList:
            self.colLib.append_to_list(actualItems, item.text)

        actualItems = sorted(actualItems)
        expectedItemsList = sorted(expectedItemsList)
        self.colLib.lists_should_be_equal(actualItems, expectedItemsList)
        self.selLib.click_button("css:.btn-success")




'''
Why did use sorting here?
    The items in the input(${expected_items}) and the items we extracted from the checkout page are same but indexs are
different so list comparison won't work it throws an error bcz 'Lists Should be Equal' keyword also checks the index
too. So to overcome this we sorted two lists before performing the comparison operation. So we sorted them, means 
items in the list will be placed in alphabetic order.
'''

