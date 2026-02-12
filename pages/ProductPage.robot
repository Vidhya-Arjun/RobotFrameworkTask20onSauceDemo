*** settings ***
Library    ../libraries/SeleniumWrapper.py
Resource    ../steps/steps_loginpage_execution.robot

*** Variables ***
${hamburger_menu_button_xpath}    //button[@id='react-burger-menu-btn']
${logoutbutton_xpath}    //nav[@class='bm-item-list']/a[@id='logout_sidebar_link']
${add_to_cart_backpack_button_xpath}    //button[@id='add-to-cart-sauce-labs-backpack']
${shopping_cart_link_xpath}    //a[@class='shopping_cart_link']
${add_to_cart_bolttshirt_button_xpath}    //button[contains(@class,'btn_small btn_inventory') and @id='add-to-cart-sauce-labs-bolt-t-shirt']
${verify_product_xpath}    (//div[@class="inventory_item_name"])[1]
${product_count_xpath}  //div[@class='cart_quantity']

*** Keywords ***
Verify the User is in Products page
    Login To Application using valid credentials ${VALID_USERNAME}    ${VALID_PASSWORD}
    Wait Until Page Contains    Products
    Verify Login Successful
    Logout From Application
    Take Screenshot

Verify Product is correctly listed in cart
    Login To Application using valid credentials    ${VALID_USERNAME}    ${VALID_PASSWORD}
    Wait Until Page Contains    Products
    Clicking Element  xpath    ${add_to_cart_bolttshirt_button_xpath}
    Clicking Element  xpath    ${shopping_cart_link_xpath}
    Wait Until Page Contains    Your Cart
    ${actual_text}=    Get Text    xpath    ${verify_product_xpath}
    Should Be Equal   ${actual_text}    Sauce Labs Bolt T-Shirt
    Take Screenshot
    Logout From Application

Verify Correct items and quantity is listed in cart
    Login To Application using valid credentials    ${VALID_USERNAME}    ${VALID_PASSWORD}
    Wait Until Page Contains    Products
    Clicking Element  xpath   ${add_to_cart_backpack_button_xpath}
    Clicking Element  xpath   ${add_to_cart_bolttshirt_button_xpath}
    Clicking Element  xpath   ${shopping_cart_link_xpath}
    Wait Until Page Contains   Your Cart
    ${actual_text}=   Get Cart Item Count   xpath    ${product_count_xpath}
    Should Be Equal    ${actual_text}    ${2}
