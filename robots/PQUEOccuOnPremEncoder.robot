*** Settings ***
Library    SeleniumLibrary
Documentation    PQUE Occupancy Online Encoder
Resource   ../resources/PQUEOccu.resource
Suite Setup    Open Browser    https://adminparanaquelguqa.unifysyscontrol.com/    chrome
Suite Teardown   NONE


*** Variables ***
${URL}    https://adminparanaquelguqa.unifysyscontrol.com/
${BROWSER}    chrome
${USERNAME}    ootd01@sharklasers.com
${PASSWORD}    P@ssw0rd

${select_document_id}    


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
    Sleep                         3s
    Wait Until Element Is Visible   xpath=//a[@href='https://adminparanaqueoboqa.unifysyscontrol.com/obo-encoder' and .//h5[text()='Encode Application']]  timeout=30s
    Click Element    xpath=//a[@href='https://adminparanaqueoboqa.unifysyscontrol.com/obo-encoder' and .//h5[text()='Encode Application']]
    Wait Until Element Is Visible      id:select_permit
    Click Element                      id:select_permit
    Wait Until Element Is Visible   xpath=//div[@class='col-lg-4 btn-asset']//label[text()='Certificate of Occupancy']/ancestor::a  timeout=20s
    Click Element    xpath=//div[@class='col-lg-4 btn-asset']//label[text()='Certificate of Occupancy']/ancestor::a

Owner Information
    Wait Until Element Is Visible            id:building_permit_no   timeout=30s
    Input Text                               id:building_permit_no     12345678
    Input Text                               id:project_title       PQUE Bldg Occupancy Online Automation
    Input Text                               id:no_storeys          10
    Input Text                               id:commercial_units    20
    Input Text                               id:residential_units   30
    Click Element                            id:is_full_full
    Scroll Element Into View                 xpath=//button[text()[contains(., 'Add an Individual')]]
    Sleep                                    5s
    Click Element                            xpath=//button[text()[contains(., 'Add an Individual')]]
    Input Text                               id:applicant_last_name_1  ${ApplicantLN}
    Input Text                               id:applicant_first_name_1  ${ApplicantFN}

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
    Wait Until Element Is Not Visible        css:.swal2-container    30s
    Click Element                            xpath=//span[@id='select2-loc_brgy_id-container']
    Wait Until Element Is Visible            xpath=//input[@class='select2-search__field']
    Input Text                               xpath=//input[@class='select2-search__field']    Don Galo
    Press Keys                               xpath=//input[@class='select2-search__field']    ENTER
    Input Text                               id:loc_zipcode                       1107
    Input Text                               id:loc_house_no                      3
    Input Text                               id:loc_lot_no                        Lot 3
    Input Text                               id:loc_block_no                      Blk 01
    Input Text                               id:loc_building                      Building
    Input Text                               id:loc_street                        Street
    Input Text                               id:loc_village                       Village
    Select From List By Label                id:construction_loc_use              Residential (Dwellings)
    Input Text                               id:construction_loc_group            Group
    Click Element                            id:btn-owner-details
    Wait Until Element Is Visible            xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']        timeout=30s
    Click Button                             xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']

Professional Tab
    Sleep                                    2s
    Scroll Element Into View                 id:prof_ptr_no_1
    Wait Until Element Is Visible            id:search_prc_no_0_1              timeout=30s
    Input Text                               id:search_prc_no_0_1              ${PRC}
    Wait Until Keyword Succeeds    10s    1s    Click Element    id:search_prc_no_btn_0_1                
    Wait Until Element Is Visible            xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']         timeout=30s
    Click Button                             xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']

    Sleep                                    2s
    Scroll Element Into View                 id:prof_ptr_no_2
    Wait Until Element Is Visible            id:search_prc_no_0_2              timeout=30s
    Input Text                               id:search_prc_no_0_2              ${PRC}
    Wait Until Keyword Succeeds    10s    1s    Click Element    id:search_prc_no_btn_0_2                
    Wait Until Element Is Visible            xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']         timeout=30s
    Click Button                             xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']

    Sleep                                    2s
    Scroll Element Into View                 id:prof_ptr_no_3
    Wait Until Element Is Visible            id:search_prc_no_0_3              timeout=30s
    Input Text                               id:search_prc_no_0_3              ${PRC}
    Wait Until Keyword Succeeds    10s    1s    Click Element    id:search_prc_no_btn_0_3
    Wait Until Element Is Visible            xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']         timeout=30s
    Click Button                             xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']

    Sleep                                    2s
    Scroll Element Into View                 id:prof_ptr_no_4
    Wait Until Element Is Visible            id:search_prc_no_0_4              timeout=30s
    Input Text                               id:search_prc_no_0_4              ${PRC}
    Wait Until Keyword Succeeds    10s    1s    Click Element    id:search_prc_no_btn_0_4
    Wait Until Element Is Visible            xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']         timeout=30s
    Click Button                             xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']

    Sleep                                    2s
    Scroll Element Into View                 id:prof_ptr_no_5
    Wait Until Element Is Visible            id:search_prc_no_0_5              timeout=30s
    Input Text                               id:search_prc_no_0_5              ${PRC}
    Wait Until Keyword Succeeds    10s    1s    Click Element    id:search_prc_no_btn_0_5
    Wait Until Element Is Visible            xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']         timeout=30s
    Click Button                             xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']

    Sleep                                    2s
    Scroll Element Into View                 id:prof_ptr_no_6
    Wait Until Element Is Visible            id:search_prc_no_0_6              timeout=30s
    Input Text                               id:search_prc_no_0_6              ${PRC}
    Wait Until Keyword Succeeds    10s    1s    Click Element    id:search_prc_no_btn_0_6
    Wait Until Element Is Visible            xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']         timeout=30s
    Click Button                             xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']

    Sleep                                    2s
    Scroll Element Into View                 id:prof_ptr_no_7
    Wait Until Element Is Visible            id:search_prc_no_0_7              timeout=30s
    Input Text                               id:search_prc_no_0_7              ${PRC}
    Wait Until Keyword Succeeds    10s    1s    Click Element    id:search_prc_no_btn_0_7
    Wait Until Element Is Visible            xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']         timeout=30s
    Click Button                             xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']

    Sleep                                    2s
    Scroll Element Into View                 id:prof_ptr_no_8
    Wait Until Element Is Visible            id:search_prc_no_0_8              timeout=30s
    Input Text                               id:search_prc_no_0_8              ${PRC}
    Wait Until Keyword Succeeds    10s    1s    Click Element    id:search_prc_no_btn_0_8
    Wait Until Element Is Visible            xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']         timeout=30s
    Click Button                             xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']

    Sleep                                    2s
    Scroll Element Into View                 id:prof_ptr_no_9
    Wait Until Element Is Visible            id:search_prc_no_0_9              timeout=30s
    Input Text                               id:search_prc_no_0_9              ${PRC}
    Wait Until Keyword Succeeds    10s    1s    Click Element    id:search_prc_no_btn_0_9
    Wait Until Element Is Visible            xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']         timeout=30s
    Click Button                             xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']

    Sleep                                    2s
    Scroll Element Into View                 id:prof_ptr_no_10
    Wait Until Element Is Visible            id:search_prc_no_0_10              timeout=30s
    Input Text                               id:search_prc_no_0_10              ${PRC}
    Wait Until Keyword Succeeds    10s    1s    Click Element    id:search_prc_no_btn_0_10
    Wait Until Element Is Visible            xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']         timeout=30s
    Click Button                             xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']

    Sleep                                    2s
    Scroll Element Into View                 id:prof_ptr_no_11
    Wait Until Element Is Visible            id:search_prc_no_0_11              timeout=30s
    Input Text                               id:search_prc_no_0_11              ${PRC}
    Wait Until Keyword Succeeds    10s    1s    Click Element    id:search_prc_no_btn_0_11
    Wait Until Element Is Visible            xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']         timeout=30s
    Click Button                             xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']

    Sleep                                    2s
    Scroll Element Into View                 id:prof_ptr_no_12
    Wait Until Element Is Visible            id:search_prc_no_0_12              timeout=30s
    Input Text                               id:search_prc_no_0_12              ${PRC}
    Wait Until Keyword Succeeds    10s    1s    Click Element    id:search_prc_no_btn_0_12
    Wait Until Element Is Visible            xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']         timeout=30s
    Click Button                             xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']

    Sleep                                    2s
    Scroll Element Into View                 id:prof_ptr_no_13
    Wait Until Element Is Visible            id:search_prc_no_0_13              timeout=30s
    Input Text                               id:search_prc_no_0_13              ${PRC}
    Wait Until Keyword Succeeds    10s    1s    Click Element    id:search_prc_no_btn_0_13
    Wait Until Element Is Visible            xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']         timeout=30s
    Click Button                             xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']

    Sleep                                    2s
    Scroll Element Into View                 id:prof_ptr_no_14
    Wait Until Element Is Visible            id:search_prc_no_0_14              timeout=30s
    Input Text                               id:search_prc_no_0_14              ${PRC}
    Wait Until Keyword Succeeds    10s    1s    Click Element    id:search_prc_no_btn_0_14
    Wait Until Element Is Visible            xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']         timeout=30s
    Click Button                             xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']

    Sleep                                    2s
    Scroll Element Into View                 id:prof_ptr_no_15
    Wait Until Element Is Visible            id:search_prc_no_0_15              timeout=30s
    Input Text                               id:search_prc_no_0_15              ${PRC}
    Wait Until Keyword Succeeds    10s    1s    Click Element    id:search_prc_no_btn_0_15
    Wait Until Element Is Visible            xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']         timeout=30s
    Click Button                             xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']
    Sleep                                    2s
    Click Element                            id:btn-professionals
    Wait Until Element Is Visible            xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']        timeout=30s
    Click Button                             xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']

Documents Tab
    Sleep                                    5s
    Click Element                            id=is_required_1 
    Click Element                            id:is_required_2
    Click Element                            id:is_required_3
    Click Element                            id:is_required_4
    Click Element                            id:is_required_5
    Click Element                            id:is_required_6
    Click Element                            id:is_required_7
    Click Element                            id:is_required_8
    Click Element                            id:is_required_9
    Click Element                            id:is_required_10
    Click Element                            id:is_required_11
    Click Element                            id:is_required_12
    Click Element                            id:is_required_13
    Click Element                            id:is_required_14
    Click Element                            id:is_required_15
    Click Element                            id=is_required_16 
    Click Element                            id:is_required_17
    Click Element                            id:is_required_18
    Click Element                            id:is_required_19
    Click Element                            id:is_required_20
    Click Element                            id:is_required_21
    Click Element                            id:is_required_22
    Click Element                            id:is_required_23
    Click Element                            id:is_required_24
    Click Element                            id:is_required_25
    Click Element                            id:is_required_26
    Click Element                            id:is_required_36
    Click Element                            id:is_required_37
    Click Element                            id:is_required_38
    Click Element                            id:is_required_39
    Click Element                            id:is_required_35
    Click Element                            id:is_required_32
    Choose File                              id=select_upload_accomplished_form            ${File1}
    Choose File                              id=select_upload_approved_plans            ${File2}
    Choose File                              id=select_upload_built_plans            ${File3}
    Choose File                              id=document_1             ${File4}
    Choose File                              id=document_2             ${File5}
    Choose File                              id=document_3             ${File6}
    Choose File                              id=document_4             ${File7}
    Choose File                              id=document_5             ${File8}
    Choose File                              id=document_6             ${File9}
    Choose File                              id=select_upload_construction_logbook            ${File10}
    Choose File                              id=select_upload_steel_test             ${File11}
    Choose File                              id=select_upload_concrete_test             ${File12}
    Choose File                              id=select_upload_weld_test            ${File13}
    Choose File                              id=select_upload_megger_test             ${File14}
    Choose File                              id=select_upload_building_permit            ${File15}
    Choose File                              id=select_upload_unified_building_permit            ${File16}
    Choose File                              id=select_upload_electrical_permit           ${File17}
    Choose File                              id=select_upload_sanitary_permit            ${File18}
    Choose File                              id=select_upload_mechanical_permit           ${File19}
    Choose File                              id=document_14           ${File20}
    Choose File                              id=document_17            ${File21}
    Choose File                              id=document_18            ${File22}
    Choose File                              id=document_19            ${File23}
    Choose File                              id=document_20           ${File24}
    Choose File                              id=select_upload_locational_clearance           ${File25}
    Choose File                              id=select_upload_environmental_compliance           ${File26}
    Choose File                              id=select_upload_height_clearance           ${File27}
    Choose File                              id=select_upload_post_clearance          ${File28}
    Choose File                              id=document_16            ${File29}
    Sleep                                    2s
    Click Element                            id:applied_by_1
    Choose File                              id=document_12           ${File30}
    Choose File                              id=select_upload_safety_clearance          ${File31}
    Choose File                              id=select_upload_fire_safety         ${File32}
    Sleep                                    3s
    Click Element                            id:btn-document
    Wait Until Element Is Visible            xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']         timeout=10s
    Click Button                             xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']
 

