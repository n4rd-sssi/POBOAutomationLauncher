*** Settings ***
Library    SeleniumLibrary
Documentation    PQUE Excavation & Ground Online Encoder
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
    Wait Until Element Is Visible   xpath=//div[@class='col-lg-4 btn-asset']//label[text()='Excavation & Ground Permit']/ancestor::a  timeout=20s
    Click Element    xpath=//div[@class='col-lg-4 btn-asset']//label[text()='Excavation & Ground Permit']/ancestor::a

Owner Information
    Sleep                      2s
    Input Text                 id:permit_no     12345678
    Scroll Element Into View                 xpath=//button[text()[contains(., 'Add an Individual')]]
    Sleep                                    5s
    Click Element                            xpath=//button[text()[contains(., 'Add an Individual')]]
    Input Text                               id:applicant_last_name_1  ${ApplicantLN}
    Input Text                               id:applicant_first_name_1  ${ApplicantFN}
    Input Text                               id:applicant_ctc_id_1    12345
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
    Log To Console                          [START] Location Details
    Sleep                                   5s
    Wait Until Element Is Visible           id:project_title                 timeout=30s
    Input Text                              id:project_title                 Excav Project Test
    Select From List By Label               id:form_ownership                Sole Proprietorship
    Input Text                              id:tct_no                        12345678
    Input Text                              id:tax_no_lot                    1234
    Input Text                              id:tax_no_impr                   5678
    Select From List By Label               id:loc_brgy_id                   Baclaran
    Input Text                              id:loc_zipcode                   33333
    Input Text                              id:loc_house_no                  5A
    Input Text                              id:loc_lotno                     Lot 5
    Input Text                              id:loc_blockno                   Blk 02
    Input Text                              id:loc_building                  Building
    Input Text                              id:loc_street                    Street
    Input Text                              id:loc_village                   Village
    Input Text                              id:lot_owner_ctc_no              123456
    Input Text                              id:lot_owner_date_issued         0322026
    Input Text                              id:lot_owner_place_issued        Paranaque City

    Log To Console                          [CHECKPOINT] Clicking scope type checkboxes
    Execute Javascript                      document.getElementById('scope_type_1').click();
    Execute Javascript                      document.getElementById('scope_type_2').click();
    Execute Javascript                      document.getElementById('scope_type_3').click();
    Execute Javascript                      document.getElementById('scope_type_4').click();
    Execute Javascript                      document.getElementById('scope_type_5').click();
    Execute Javascript                      document.getElementById('scope_type_6').click();

    Select From List By Label               id:occu_character                Residential (Dwellings)

    Log To Console                          [CHECKPOINT] Clicking excavation nature checkboxes
    Execute Javascript                      document.getElementById('excav_nature_1').click();
    Execute Javascript                      document.getElementById('excav_nature_2').click();
    Execute Javascript                      document.getElementById('excav_nature_3').click();
    Execute Javascript                      document.getElementById('excav_nature_4').click();
    Execute Javascript                      document.getElementById('excav_nature_5').click();

    Wait Until Element Is Visible           id:field_for_excav_nature_5      timeout=30s
    Input Text                              id:field_for_excav_nature_5      Excav Nature Other

    Sleep                                   2s
    Wait Until Element Is Visible           id:field_for_scope_type_4        timeout=30s
    Input Text                              id:field_for_scope_type_4        Renovation Text
    Input Text                              id:field_for_scope_type_5        Repair Text
    Input Text                              id:field_for_scope_type_6        Other Scope

    Log To Console                          [CHECKPOINT] Opening map
    Scroll Element Into View                xpath=//button[@type='button' and @class='btn-med btn-secondary' and @onclick='open_map()']
    Sleep                                   1s
    Execute Javascript                      document.querySelector("button[onclick='open_map()']").click();

    Wait Until Element Is Visible           id:gmaps_modal                  timeout=30s
    Sleep                                   2s
    Click Element At Coordinates            id:map                          14    120

    Sleep                                   1s
    Execute Javascript                      document.querySelector("button[onclick='close_modal_proceed();']").click();

    Sleep                                   2s
    Log To Console                          [CHECKPOINT] Submitting Location Details
    Scroll Element Into View                id:btn-location-details
    Sleep                                   1s
    Execute Javascript                      document.getElementById('btn-location-details').click();

    Wait Until Element Is Visible           xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']         timeout=30s
    Click Button                            xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']
    Wait Until Element Is Not Visible       xpath=//div[contains(@class,'swal2-container')]        timeout=30s
    Log To Console                          [DONE] Location Details

Professionals Tab
    Sleep                                    5s
    Scroll Element Into View                 id:engr_ptr_no
    Wait Until Element Is Visible            id:search_prc_no_0_1
    Input Text                               id:search_prc_no_0_1              ${PRC}
    Sleep                                    2s
    Click Element                            id:search_prc_no_btn_0_1
    Wait Until Element Is Visible            xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']         timeout=10s
    Click Button                             xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']
    Sleep                                    4s
     
    Wait Until Element Is Visible            id:search_prc_no_0_2
    Input Text                               id:search_prc_no_0_2              ${PRC}
    Click Element                            id:search_prc_no_btn_0_2
    Sleep                                    2s
    Wait Until Element Is Visible            xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']         timeout=10s
    Click Button                             xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']
    Sleep                                    5s
    Click Element                            id:btn-professionals-egp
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
    Click Element                            id:is_required_8
    Click Element                            id:is_required_9
    Click Element                            id:is_required_10
    Sleep                                    2s
    Choose File                              id=document_1              ${File1}
    Choose File                              id=document_2              ${File2}
    Choose File                              id=document_3              ${File3}
    Choose File                              id=document_4              ${File4}
    Choose File                              id=document_5              ${File5}
    Choose File                              id=document_6              ${File6}
    Choose File                              id=document_7              ${File6}
    Choose File                              id=document_8              ${File7}
    Choose File                              id=document_9              ${File8}
    Choose File                              id=document_10             ${File9}
    Sleep                                    2s
    Click Element                            id:btn-document
    Wait Until Element Is Visible            xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']         timeout=10s
    Click Button                             xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']
