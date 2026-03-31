from robot.api.deco import keyword, library
import serial

@library(scope='SUITE')
class FlukeSerialCommand():
    ''' Library for interacting with Fluke ProSim 8
    '''
    

    def __init__(self, port):
        self._port = serial.Serial(port, 115200, timeout = 5)
        
        
    @keyword
    def send_command(self, text):
        self._port.reset_input_buffer()
        self._port.write(bytes(text + '\n', 'iso-8859-1'))


    @keyword
    def response_should_be(self, expected_text):
        text = self._port.readline().strip().decode('iso-8859-1')
        if text != expected_text:
            raise AssertionError('Expected: ' + expected_text + ' got: ' + text)
            

    @keyword
    def ignore_response(self):
        self._port.readline()

    @keyword
    def read_response(self):
        return self._port.readline().strip().decode('iso-8859-1')