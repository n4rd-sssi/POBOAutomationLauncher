*** Settings ***
Library    SeleniumLibrary
Documentation    PQUE Fencing OnPrem Encoder
Resource         ../resources/PQUE.resource
Suite Setup    Open Browser    https://adminparanaquelguqa.unifysyscontrol.com/    chrome
Suite Teardown   NONE


*** Variables ***
${URL}    https://adminparanaquelguqa.unifysyscontrol.com/
${BROWSER}    chrome
${USERNAME}    ootd01@sharklasers.com
${PASSWORD}    P@ssw0rd


*** Test Cases ***
Get Browser ID
    ${ids}=    Get Browser Ids
    Log To Console    ${ids}

Login To PQUE
    Maximize Browser Window
    Wait Until Element Is Visible    xpath=//a[normalize-space()="here"]    timeout=10s
    Click Link    xpath=//a[normalize-space()="here"]
    Select Frame    id:sssi_main
    Wait Until Element Is Visible    xpath=//button[normalize-space()="Log In"]    timeout=10s
    Click Button    xpath=//button[normalize-space()="Log In"]


Enter Email and Password
    Wait Until Element Is Visible    id:input_username    timeout=20s
    Input Text    id:input_username    ${USERNAME}
    Input Text    id:input_password    ${PASSWORD}
    Click Button    id:login-btn

After Login
    Wait Until Element Is Visible   xpath=//img[@src="https://adminparanaquelguqa.unifysyscontrol.com/assets/images/paranaque_main/menu-images/obo-menu.png"]  timeout=30s
    Click Element    xpath=//img[@src="https://adminparanaquelguqa.unifysyscontrol.com/assets/images/paranaque_main/menu-images/obo-menu.png"]
    Select Frame  xpath=//div[@class='iframe-container']//iframe[@id='page-content-wrapper']
    Wait Until Element Is Visible       xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']        timeout=30s
    Select From List By Label    xpath=//select[@class='swal2-select']    OFFICER OF THE DAY
    Click Button                             xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']
    Wait Until Element Is Visible   xpath=//a[@href='https://adminparanaqueoboqa.unifysyscontrol.com/obo-encoder' and .//h5[text()='Encode Application']]  timeout=30s
    Click Element    xpath=//a[@href='https://adminparanaqueoboqa.unifysyscontrol.com/obo-encoder' and .//h5[text()='Encode Application']]
    Wait Until Element Is Visible      id:select_permit
    Click Element                      id:select_permit
    Wait Until Element Is Visible   xpath=//div[@class='col-lg-4 btn-asset']//label[text()='Fencing Permit']/ancestor::a  timeout=20s
    Click Element    xpath=//div[@class='col-lg-4 btn-asset']//label[text()='Fencing Permit']/ancestor::a

Owner Information
    Sleep                      2s
    Scroll Element Into View                 xpath=//button[text()[contains(., 'Add an Individual')]]
    Sleep                                    5s
    Click Element                            xpath=//button[text()[contains(., 'Add an Individual')]]
    Input Text                               id:applicant_last_name_1  ${ApplicantLN}
    Input Text                               id:applicant_first_name_1  ${ApplicantFN}
    Input Text                               id:applicant_res_cert_1    12345
    Input Text                               id:applicant_date_issued_1  0322026    
    Input Text                               id:applicant_place_issued_1  Paranaque City
    Input Text                               id:applicant_tin_1  111111111111
    Scroll Element Into View                 id:owner_building 

    Input Text                               id:owner_mobile_no              09762071564
    Input Text                               id:owner_email                  ${ApplicantEmail}
    Select From List By Label                id:owner_region_id              National Capital Region (NCR)
    Sleep                                    2s
    Select From List By Label                id:owner_province_id            National Capital Region (NCR)
    Sleep                                    2s
    Select From List By Label                id:owner_city_id                Quezon City
    Sleep                                    2s
    Select From List By Label                id:owner_brgy_id                Culiat
    Input Text                               id:owner_zip                    1128
    Input Text                               id:owner_house_no               4A
    Input Text                               id:owner_lot_no                 Lot 4
    Input Text                               id:owner_block_no               Blk 01
    Input Text                               id:owner_building               Building
    Input Text                               id:owner_street                 Street
    Input Text                               id:owner_village                Village
    Scroll Element Into View                 id: is_no       
    Click Element                            id: is_same_ai
    Sleep                                    5s
    Click Element                            id: is_same_cd
    Sleep                                    5s
    Click Element                            id: is_same_loa  
    Sleep                                    5s
    Scroll Element Into View                 xpath=//button[text()[contains(., 'Proceed to Location Details')]]
    Click Element                            id: btn-owner-details
    Sleep                                    5s
    Wait Until Element Is Visible            xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']        timeout=30s
    Click Button                             xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']

Location Details
    Sleep                                    5s
    Input Text                               id:project_title                 Fencing Project Automation
    Select From List By Label                id:form_ownership                Sole Proprietorship
    Input Text                               id:tct_no                        12345678
    Input Text                               id:tax_no_lot                    1234
    Input Text                               id:tax_no_impr                   5678
    Select From List By Label                id:loc_brgy_id                   Baclaran
    Input Text                               id:loc_zipcode                   33333
    Input Text                               id:loc_house_no                  5A
    Input Text                               id:loc_lotno                     Lot 5
    Input Text                               id:loc_blockno                   Blk 02
    Input Text                               id:loc_building                  Building
    Input Text                               id:loc_street                    Street
    Input Text                               id:loc_village                   Village
    Sleep                                    2s
    Click Element                            id:scope_type_55
    Click Element                            id:scope_type_56
    Click Element                            id:scope_type_57
    Click Element                            id:scope_type_58
    Click Element                            id:scope_type_59
    Input Text                               id:scope_type_description   Scope of Work - Others
    Input Text                               id:meter_length      20
    Input Text                               id:meter_height      20
    Execute Javascript    document.querySelector("input[name='fencing_types[]'][value='1']").click();
    Execute Javascript    document.querySelector("input[name='fencing_types[]'][value='2']").click();
    Execute Javascript    document.querySelector("input[name='fencing_types[]'][value='3']").click();
    Execute Javascript    document.querySelector("input[name='fencing_types[]'][value='4']").click();
    Execute Javascript    document.querySelector("input[name='fencing_types[]'][value='5']").click();
    Execute Javascript    document.querySelector("input[name='fencing_types[]'][value='6']").click();
    Execute Javascript    document.querySelector("input[name='fencing_types[]'][value='7']").click();
    Execute Javascript    document.querySelector("input[name='fencing_types[]'][value='8']").click();
    Execute Javascript    document.querySelector("input[name='fencing_types[]'][value='9']").click();
    Input Text            xpath=//input[@name='fencing_types_others_text']    Fencing Types - Others
    Scroll Element Into View                 xpath=//button[@type='button' and @class='btn-med btn-secondary' and @onclick='open_map()']
    Click Button                             xpath=//button[@type='button' and @class='btn-med btn-secondary' and @onclick='open_map()']
    Wait Until Element Is Visible            gmaps_modal            3s
    Click Element At Coordinates             map               14    120
    Click Button                             xpath=//div[@class='modal-footer']//button[@onclick='close_modal_proceed();']
    Sleep                                    2s
    Click Element                            id:btn-location-details
    Wait Until Element Is Visible            xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']         timeout=10s
    Click Button                             xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']

Professionals Tab
    Sleep                                    5s
    Scroll Element Into View                 id:engr_ptr_no
    Wait Until Element Is Visible            id:search_prc_no_0_1
    Input Text                               id:search_prc_no_0_1              ${PRC}
    Click Element                            id:search_prc_no_btn_0_1
    Wait Until Element Is Visible            xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']         timeout=10s
    Click Button                             xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']
    Sleep                                    4s

    Wait Until Element Is Visible            id:search_prc_no_0_2
    Input Text                               id:search_prc_no_0_2              ${PRC}
    Click Element                            id:search_prc_no_btn_0_2
    Wait Until Element Is Visible            xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']         timeout=10s
    Click Button                             xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']
    Sleep                                    4s

    Wait Until Element Is Visible            id:search_prc_no_0_3
    Input Text                               id:search_prc_no_0_3              ${PRC}
    Click Element                            id:search_prc_no_btn_0_3
    Wait Until Element Is Visible            xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']         timeout=10s
    Click Button                             xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']
    Sleep                                    4s

    Wait Until Element Is Visible            id:search_prc_no_0_4
    Input Text                               id:search_prc_no_0_4              ${PRC}
    Click Element                            id:search_prc_no_btn_0_4
    Wait Until Element Is Visible            xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']         timeout=10s
    Click Button                             xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']
    Sleep                                    4s

    Click Element                            id:btn-professionals-fp
    Wait Until Element Is Visible            xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']         timeout=10s
    Click Button                             xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']

Documents Tab
    Sleep                                    5s
    Click Element                            id:is_required_1
    Click Element                            id:is_required_2
    Click Element                            id:is_required_3
    Click Element                            id:is_required_4
    Click Element                            id:is_required_5
    Click Element                            id:is_required_6
    Click Element                            id:is_required_7
    Click Element                            id:is_required_9
    Click Element                            id:is_required_10
    Click Element                            id:is_required_11
    Click Element                            id:is_required_12
    Click Element                            id:is_required_13
    Click Element                            id:is_required_14
    Click Element                            id:is_required_15
    Click Element                            id:is_required_16
    Click Element                            id:is_required_17
    Sleep                                    2s

    Choose File                              id=document_1              ${File1} 
    Choose File                              id=document_2              ${File2}
    Choose File                              id=document_3              ${File3}
    Choose File                              id=document_4              ${File4}
    Choose File                              id=document_5              ${File5}
    Choose File                              id=document_6              ${File6}
    Choose File                              id=document_7              ${File7}
    Choose File                              id=document_9              ${File9}
    Choose File                              id=document_10             ${File10}
    Choose File                              id=document_11             ${File11}
    Choose File                              id=document_12             ${File12}
    Choose File                              id=document_13             ${File13}
    Choose File                              id=document_14             ${File14}
    Choose File                              id=document_15             ${File15}
    Choose File                              id=document_16             ${File16}
    Choose File                              id=document_17             ${File17}
    Sleep                                    2s
    Click Element                            id:btn-document
    Wait Until Element Is Visible            xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']         timeout=10s
    Click Button                             xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']
