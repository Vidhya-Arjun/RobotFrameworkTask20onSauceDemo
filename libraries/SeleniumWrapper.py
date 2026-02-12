import time

from robot.api.deco import keyword
from selenium import webdriver
from selenium.common import NoSuchElementException, TimeoutException
from robot.api import logger
from selenium.webdriver.common.by import By
from selenium.webdriver.support import expected_conditions as EC
from selenium.webdriver.support.wait import WebDriverWait


class SeleniumWrapper():
    def __init__(self,driver=None):
        self.driver = driver  # Instance variable to hold the WebDriver instance

    @keyword('Start Browser')
    def start_browser(self,browser, url): # defining a function to start the browser and navigate to the specified URL

        if browser.lower() == "chrome":

            chrome_options = webdriver.ChromeOptions() # creating an instance of ChromeOptions to customize the behavior of the Chrome browser

            prefs = {
                "credentials_enable_service": False,
                "profile.password_manager_enabled": False
            }

            chrome_options.add_experimental_option("prefs", prefs)

            # Optional: Disable notifications
            chrome_options.add_argument("--disable-notifications")
            chrome_options.add_argument("--incognito")

            self.driver = webdriver.Chrome(options=chrome_options)

        elif browser == 'firefox':
            self.driver = webdriver.Firefox()

        elif browser == 'edge':
            self.driver = webdriver.Edge()

        else:
            raise ValueError(f"Unsupported browser: {browser}")

        self.driver.get(url)
        self.driver.maximize_window()


    @keyword('Close App')
    def close_app(self):
        if self.driver:
            self.driver.quit()
            self.driver = None
            logger.info("Browser closed successfully")


        # Internal helper method

    def find_element(self,locator_type, locator_value):

        if locator_type == "id":
            return self.driver.find_element(By.ID, locator_value)

        elif locator_type == "xpath":
            return self.driver.find_element(By.XPATH, locator_value)

        elif locator_type == "css":
            return self.driver.find_element(By.CSS_SELECTOR, locator_value)

        elif locator_type == "class":
            return self.driver.find_element(By.CLASS_NAME, locator_value)

        else:
            raise ValueError("Unsupported locator type")

    def find_elements(self, locator_type, locator_value):

        if locator_type == "id":
            return self.driver.find_elements(By.ID, locator_value)

        elif locator_type == "xpath":
            return self.driver.find_elements(By.XPATH, locator_value)

        elif locator_type == "css":
            return self.driver.find_elements(By.CSS_SELECTOR, locator_value)

        elif locator_type == "class":
            return self.driver.find_elements(By.CLASS_NAME, locator_value)

        else:
            raise ValueError("Unsupported locator type")

    @keyword("Wait Until Element Is Enabled")
    def wait_until_element_visible(self, locator_type, locator_value, timeout=10):

        wait = WebDriverWait(self.driver, timeout)

        if locator_type == "id":
            wait.until(EC.visibility_of_element_located((By.ID, locator_value)))

        elif locator_type == "xpath":
            wait.until(EC.visibility_of_element_located((By.XPATH, locator_value)))

    @keyword("Wait Until Page Contains")
    def wait_until_page_contains(self, expected_text, timeout=10):

        logger.info(f"Waiting until page contains text: '{expected_text}'")

        try:
            WebDriverWait(self.driver, timeout).until(
                lambda driver: expected_text in driver.page_source
            )

            logger.info(f"Text found successfully: {expected_text}")

        except TimeoutException:
            raise AssertionError(
                f"Page did not contain text '{expected_text}' after {timeout} seconds"
            )

    @keyword('Clicking Element')
    def click_element(self,locator_type, locator_value):

        try:
            self.find_element(locator_type, locator_value).click()

        except NoSuchElementException:
            logger.debug("Failed to Click The Element")

    @keyword('Enter Text')
    def enter_text(self,locator_type, locator_value, text):

        try:
            self.find_element(locator_type, locator_value).send_keys(text)

        except NoSuchElementException:
            logger.debug("Failed to Enter Text in The Element")


    @keyword('Get Text')
    def get_text(self,locator_type, locator_value, element_name=""):

        try:
            text = self.find_element(locator_type, locator_value).text
            logger.debug(f"The Text of {element_name} is: {text}")

        except NoSuchElementException:
            logger.debug("Failed to Get Text from The Element")
            text = ""

        return text

    @keyword("Get Cart Item Count")
    def get_cart_item_count(self,locator_type,locator_value):

        items = self.find_elements(locator_type, locator_value)
        return len(items)

    @keyword('Switch To New Window')
    def switch_to_new_window(self):

        windows = self.driver.window_handles
        self.driver.switch_to.window(windows[1])

    @keyword('Take Screenshot')
    def take_screenshot(self):
        def take_screenshot(step_name="step", os=None):
            screenshot_dir = os.path.join(os.getcwd(), "screenshots")
            os.makedirs(screenshot_dir, exist_ok=True)

            file_path = os.path.join(screenshot_dir, f"{step_name}_{int(time.time())}.png")
            self.driver.save_screenshot(file_path)

            logger.info(f'<img src="{file_path}" width="384px" >', html=True)