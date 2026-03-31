*** Settings ***
Documentation     Example of morse transmitter test
...
...               Change this example to use data driven style 
...               Test with different texts and speeds

Library           AtCommandLibrary.py
Test Template   Send Text And Verify Output

*** Keywords ***
Verify Send Echo
    [Documentation]  Did device correctly echo the command
    [Arguments]    ${input}
    ${expected_echo}=    Catenate    AT+SEND="${input}"
    Response Should Be    ${expected_echo}

Send Text And Verify Output
     [Arguments]    ${input}    ${expected_output}
    Send Text    ${input}
    Verify Send Echo    ${input}
    ${expected_sent_line}=    Catenate    SENT="${expected_output}"
    Response Should Be    ${expected_sent_line}

*** Test Cases ***
Only letters              this is a test        THIS IS A TEST
Letters and numbers       a1 b2 c3              A1 B2 C3
Multiple spaces           a${SPACE}${SPACE}b    A${SPACE}${SPACE}B
Punctuation to X          hello, world!         HELLOX WORLDX
Mixed symbols             ping@123 Zz           PINGX123 ZZ