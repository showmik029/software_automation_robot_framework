*** Settings ***
Documentation     Fluke ProSim 8 Simulator Tests
Library           String
Library           FlukeSerialCommand.py    ${PORT}

*** Variables ***
${PORT}           COM7

*** Test Cases ***
Connect To Fluke
    [Documentation]    Tests connection, checks identity, and logs firmware/serial.

    Send Command    IDENT
    Ignore Response

    Send Command    IDENT
    ${identity}=    Read Response
    Should Contain    ${identity}    PROSIM8

    @{parts}=    Split String    ${identity}    ,
    Log    Firmware Version: ${parts}[1]

    Send Command    SERIAL?
    ${serial}=    Read Response
    Log    Serial Number: ${serial}

Set Simulator State
    [Documentation]    Sets remote mode, temp, heart rate, std dev, and ECG wave.

    Send Command    REMOTE
    Response Should Be    RMAIN

    Send Command    TEMP=36.5
    Response Should Be    *

    Send Command    NSRA=078
    Response Should Be    *

    Send Command    STDEV=+0.05
    Response Should Be    *

    Send Command    ECGRUN=TRUE
    Response Should Be    *