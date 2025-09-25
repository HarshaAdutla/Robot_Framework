from robot.api.deco import library, keyword
from robot.libraries.BuiltIn import BuiltIn
from robot.libraries.Collections import Collections



@library
class dummyFile:


    def __init__(self):
        self.selLib = BuiltIn().get_library_instance("SeleniumLibrary")
        self.colLib = BuiltIn().get_library_instance("Collections")
        self.bltLib = BuiltIn().get_library_instance("BuiltIn")


    @keyword
    def add_items_to_the_cart_and_proceed(self, itemsList):
        all_items = self.selLib.get_webelements("css:h4[class='card-title']")
        # added_items = self.bltLib.create_list()
        i = 1
        for item in all_items:
            if item.text in itemsList:
                self.selLib.click_element("xpath:(//*[@class='card-footer'])[" + str(i) + "/button")

            i = i + 1










