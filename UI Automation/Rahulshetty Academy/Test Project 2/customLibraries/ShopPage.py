

from robot.api.deco import library, keyword
from robot.libraries.BuiltIn import BuiltIn
from robot.libraries.Collections import Collections




@library
class ShopPage:
    def __init__(self):
        self.selLib = BuiltIn().get_library_instance("SeleniumLibrary")
        self.colLib = BuiltIn().get_library_instance("Collections")


    @keyword
    def add_items_to_the_cart_and_verify(self, productsList):
        productsTitles = self.selLib.get_webelements("css:.card-title")
        i = 1
        for productTitle in productsTitles:
            if productTitle.text in productsList:
                self.selLib.click_button("xpath:(//*[@class='card-footer'])["+str(i)+"]/button")
            i = i + 1

        self.selLib.click_link("css:li.active a")
        self.selLib.click_button("css:.btn-success")



'''
    Here in this script i have added items to the cart and clicked on the checkout page and just landed in the checkout
page. In the next script(testDemo13.robot) will see how to enter the country name and how to select country name from
the dropdown.
'''
