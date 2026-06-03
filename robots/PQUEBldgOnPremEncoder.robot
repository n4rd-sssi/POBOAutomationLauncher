*** Settings ***
Library    SeleniumLibrary
Resource   ../resources/PQUE.resource
Documentation    PQUE Bldg OnPrem Encoder
Suite Setup    Open Browser    https://adminparanaquelguqa.unifysyscontrol.com/    chrome
Suite Teardown   NONE


*** Variables ***
${URL}    https://adminparanaquelguqa.unifysyscontrol.com/
${BROWSER}    chrome
${USERNAME}    ootd01@sharklasers.com
${PASSWORD}    P@ssw0rd


*** Keywords ***
Select Checkbox By Text
    [Arguments]    ${text}
    Click Element    xpath=//label[normalize-space()='${text}']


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
    Wait Until Element Is Visible   xpath=//div[@class='col-lg-4 btn-asset']//label[text()='Building Permit']/ancestor::a  timeout=20s
    Click Element    xpath=//div[@class='col-lg-4 btn-asset']//label[text()='Building Permit']/ancestor::a

Application Form
    Sleep                                    5s
    Wait Until Element Is Visible            xpath=//div[@class='col-lg-12 mb-2']//input[@type='radio' and @name='application_type' and @value='1']        
    Click Element                            xpath=//div[@class='col-lg-12 mb-2']//input[@type='radio' and @name='application_type' and @value='1']  
    Scroll Element Into View                 xpath=//button[text()[contains(., 'Add an Individual')]]
    Click Element                            xpath=//button[text()[contains(., 'Add an Individual')]]
    Input Text                               id:applicant_last_name_1  ${ApplicantLN}
    Input Text                               id:applicant_first_name_1  ${ApplicantFN}     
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
    Input Text                               id:owner_house_no               4-A
    Input Text                               id:owner_lot_no                 Lot 4
    Input Text                               id:owner_block_no               Blk 01
    Input Text                               id:owner_building               Building
    Input Text                               id:owner_street                 Street
    Input Text                               id:owner_village                Village
    Scroll Element Into View                 id: is_no       
    Click Element                            id: is_same_ai
    sleep                                    5s
    Click Element                            id: is_same_cd
    Click Element                            id: is_same_loa  
    Sleep                                    5s
    Scroll Element Into View                 xpath=//button[text()[contains(., 'Proceed to Location Details')]]
    Click Element                            id: btn-owner-details
    Sleep                                    5s
    Wait Until Element Is Visible            xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']        timeout=30s
    Click Button                             xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']
    

Location Details
    Wait Until Element Is Visible            id:project_title
    Input Text                               id:project_title                 Project Title
    Scroll Element Into View                 id:location_conforming
    Sleep                                    1s
    Wait Until Element Is Visible            id:location_conforming           timeout=30s
    Execute Javascript                       document.getElementById('location_conforming').click();
    Select From List By Label                id:form_ownership                Sole Proprietorship
    Input Text                               id:tct_no                        11111
    Input Text                               id:ctd_no                        22222
    Sleep                                    5s
    Select From List By Label                id:loc_brgy_id                   Baclaran
    Input Text                               id:loc_zipcode                   33333
    Input Text                               id:loc_house_no                  5A
    Input Text                               id:loc_lotno                     Lot 5
    Input Text                               id:loc_blockno                   Blk 02
    Input Text                               id:loc_building                  Building
    Input Text                               id:loc_street                    Street
    Input Text                               id:loc_village                   Village
    Input Text                               id:latitude                      14.457941106453934
    Input Text                               id:longtitude                     121.03250294189455
    Scroll Element Into View                 xpath=//button[text()[contains(., 'Proceed to Building Permit')]]
    Click Element                            id:btn-location-details
    Wait Until Element Is Visible            xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']         timeout=10s
    Click Button                             xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']
    


Building Permit
    Wait Until Element Is Visible            id:scope_type
    Select From List By Label                id:scope_type                      NEW CONSTRUCTION
    Select From List By Label                id:occupancy_type                  Residential (Dwellings)
    Select From List By Label                id:occupancy_classified            A-1
    Input Text                               id:no_units                        5
    Input Text                               id:no_story                        5
    Input Text                               id:total_flr                       5
    Input Text                               id:floor_area_covered              5
    Input Text                               id:building_height                 5
    Input Text                               id:lot_area                        5
    Input Text                               id:total_estimated_cost            5
    Input Text                               id:proposed_date                   0322026
    Input Text                               id:expected_date                   0422026
    Input Text                               id:land_owner                      Land Owner Test
    Input Text                               id:leased                          Leased Test
    Input Text                               id:other_rights                    Others Test
    Scroll Element Into View                 id:industrial_waste     
    Sleep                                    5s
    Click Element                            id:manufactured
    Input Text                               id:manufactured_input              Products to be Manufactured Test
    Click Element                            id:raw_material
    Input Text                               id:raw_material_input              Raw Material Test
    Click Element                            id:machine_utilize
    Input Text                               id:machine_utilize_input           Machine Test
    Click Element                            id:employment_size
    Input Text                               id:employment_size_input           Employment Size Test
    Click Element                            id:prod_output
    Input Text                               id:prod_output_input               Average Prod Test
    Click Element                            id:industrial_waste
    Input Text                               id:industrial_waste_input          Industrial Waste Test
    Click Element                            id:litigation_no
    Click Element                            id:btn-building-permit
    Wait Until Element Is Visible            xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']         timeout=10s
    Click Button                             xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']

Sanitary/Plumbing Tab
    Sleep                                    15s
    Click Element                            id:water_distribution_sys
    Click Element                            id:water_closet
    Click Element                            id:flood_drain
    Click Element                            id:lavatories
    Click Element                            id:kitchen_sink
    Click Element                            id:faucet
    Click Element                            id:shower_head
    Click Element                            id:water_meter
    Click Element                            id:grease_trap
    Click Element                            id:bath_tubs
    Click Element                            id:slop_sink
    Click Element                            id:urinal
    Click Element                            id:ac_unit
    Click Element                            id:water_tr
    Click Element                            id:bidette
    Click Element                            id:laundry_trays
    Input Text                               id:fixture_quantity_water_closet    10
    Input Text                               id:fixture_quantity_flood_drain     10
    Input Text                               id:fixture_quantity_lavatories      10
    Input Text                               id:fixture_quantity_kitchen_sink    10
    Input Text                               id:fixture_quantity_faucet          10
    Input Text                               id:fixture_quantity_shower_head     10
    Input Text                               id:fixture_quantity_water_meter     10
    Input Text                               id:fixture_quantity_grease_trap     10
    Input Text                               id:fixture_quantity_bath_tubs       10
    Input Text                               id:fixture_quantity_slop_sink       10
    Input Text                               id:fixture_quantity_urinal          10
    Input Text                               id:fixture_quantity_ac_unit         10
    Input Text                               id:fixture_quantity_water_tr        10
    Input Text                               id:fixture_quantity_bidette         10
    Input Text                               id:fixture_quantity_laundry_trays   10
    Click Element                            id:shallow_well
    Click Element                            id:waste_water_treatement_plant
    Click Element                            id:btn-plumbing-permit   
    Wait Until Element Is Visible            xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']         timeout=10s
    Click Button                             xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']
    
Electrical Tab
    Wait Until Element Is Visible            id:light
    Input Text                               id:light                               10
    Input Text                               id:convenience                         10
    Input Text                               id:aircon                              10
    Input Text                               id:cooking_unit                        10
    Input Text                               id:water_heater                        10
    Input Text                               id:water_pump                          10
    Input Text                               id:toggle_switch                       10
    Input Text                               id:bells                               10
    Input Text                               id:push_button                         10
    Input Text                               id:fa_detector                         10
    Input Text                               id:total_connected_load_kva            10
    Input Text                               id:total_connected_load_amp            10
    Input Text                               id:total_transformer_capacity_kva      10
    Input Text                               id:total_transformer_capacity_amp      10
    Input Text                               id:renewable_energy_capacity_kva       10
    Input Text                               id:renewable_energy_capacity_amp       10
    Input Text                               id:renewable_energy_capacity_specify   10
    Click Element                            id:btn-electrical-permit
    Wait Until Element Is Visible            xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']         timeout=10s
    Click Button                             xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']

Electronics Tab
    Sleep                                    2s
    Click Element                            id:MQ==
    Click Element                            id:Mg==
    Click Element                            id:Mw==
    Click Element                            id:NA==
    Click Element                            id:NQ==
    Click Element                            id:Ng==
    Click Element                            id:Nw==
    Click Element                            id:OA==
    Click Element                            id:MTA=
    Click Element                            id:OQ==
    Click Element                            id:MTE=
    Click Element                            id:MTI=
    Click Element                            id:MTM=
    Click Element                            id:MTQ=
    Click Element                            id:btn-electronics-permit
    Wait Until Element Is Visible            xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']         timeout=10s
    Click Button                             xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']

Mechanical Tab
    Sleep                                    2s

    Click Element                            id:btn-mechanical-permit
    Wait Until Element Is Visible            xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']         timeout=10s
    Click Button                             xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']

Professionals Tab
    Sleep                                    5s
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
    Wait Until Element Is Not Visible    xpath=//div[contains(@class,'swal2-container')]    15s
    Wait Until Keyword Succeeds    10s    1s    Click Element                           id:search_prc_no_btn_0_2
    Wait Until Element Is Visible            xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']         timeout=30s
    Click Button                             xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']
    Sleep                                    2s
    Scroll Element Into View                 id:prof_ptr_no_3
    Wait Until Element Is Visible            id:search_prc_no_0_3              timeout=30s
    Input Text                               id:search_prc_no_0_3              ${PRC}
    Wait Until Element Is Not Visible    xpath=//div[contains(@class,'swal2-container')]    15s
    Wait Until Keyword Succeeds    10s    1s    Click Element                            id:search_prc_no_btn_0_3
    Wait Until Element Is Visible            xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']         timeout=30s
    Click Button                             xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']
    Sleep                                    2s
    Scroll Element Into View                 id:prof_ptr_no_4
    Wait Until Element Is Visible            id:search_prc_no_0_4              timeout=30s
    Input Text                               id:search_prc_no_0_4              ${PRC}
    Wait Until Element Is Not Visible    xpath=//div[contains(@class,'swal2-container')]    15s
    Wait Until Keyword Succeeds    10s    1s    Click Element                            id:search_prc_no_btn_0_4
    Wait Until Element Is Visible            xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']         timeout=30s
    Click Button                             xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']
    Sleep                                    2s
    Scroll Element Into View                 id:prof_ptr_no_5
    Wait Until Element Is Visible            id:search_prc_no_0_5              timeout=30s
    Input Text                               id:search_prc_no_0_5              ${PRC}
    Wait Until Element Is Not Visible    xpath=//div[contains(@class,'swal2-container')]    15s
    Wait Until Keyword Succeeds    10s    1s    Click Element                            id:search_prc_no_btn_0_5
    Wait Until Element Is Visible            xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']         timeout=30s
    Click Button                             xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']
    Sleep                                    2s
    Scroll Element Into View                 id:prof_ptr_no_6
    Wait Until Element Is Visible            id:search_prc_no_0_6              timeout=30s
    Input Text                               id:search_prc_no_0_6              ${PRC}
    Wait Until Element Is Not Visible    xpath=//div[contains(@class,'swal2-container')]    15s
    Wait Until Keyword Succeeds    10s    1s    Click Element                            id:search_prc_no_btn_0_6
    Wait Until Element Is Visible            xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']         timeout=30s
    Click Button                             xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']
    Sleep                                    2s
    Scroll Element Into View                 id:prof_ptr_no_7
    Wait Until Element Is Visible            id:search_prc_no_0_7              timeout=30s
    Input Text                               id:search_prc_no_0_7              ${PRC}
    Wait Until Element Is Not Visible    xpath=//div[contains(@class,'swal2-container')]    15s
    Wait Until Keyword Succeeds    10s    1s    Click Element                            id:search_prc_no_btn_0_7
    Wait Until Element Is Visible            xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']         timeout=30s
    Click Button                             xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']
    Sleep                                    2s
    Scroll Element Into View                 id:prof_ptr_no_8
    Wait Until Element Is Visible            id:search_prc_no_0_8              timeout=30s
    Input Text                               id:search_prc_no_0_8              ${PRC}
    Wait Until Element Is Not Visible    xpath=//div[contains(@class,'swal2-container')]    15s
    Wait Until Keyword Succeeds    10s    1s    Click Element                            id:search_prc_no_btn_0_8
    Wait Until Element Is Visible            xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']         timeout=30s
    Click Button                             xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']
    Sleep                                    2s
    Scroll Element Into View                 id:prof_ptr_no_9
    Wait Until Element Is Visible            id:search_prc_no_0_9              timeout=30s
    Input Text                               id:search_prc_no_0_9              ${PRC}
    Wait Until Element Is Not Visible    xpath=//div[contains(@class,'swal2-container')]    15s
    Wait Until Keyword Succeeds    10s    1s    Click Element                            id:search_prc_no_btn_0_9
    Wait Until Element Is Visible            xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']         timeout=30s
    Click Button                             xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']
    Sleep                                    2s
    Scroll Element Into View                 id:prof_ptr_no_10
    Wait Until Element Is Visible            id:search_prc_no_0_10              timeout=30s
    Input Text                               id:search_prc_no_0_10             ${PRC}
    Wait Until Element Is Not Visible    xpath=//div[contains(@class,'swal2-container')]    15s
    Wait Until Keyword Succeeds    10s    1s    Click Element                            id:search_prc_no_btn_0_10
    Wait Until Element Is Visible            xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']         timeout=30s
    Click Button                             xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']
    Sleep                                    2s
    Scroll Element Into View                 id:prof_ptr_no_11
    Wait Until Element Is Visible            id:search_prc_no_0_11             timeout=30s
    Input Text                               id:search_prc_no_0_11             ${PRC}
    Wait Until Element Is Not Visible    xpath=//div[contains(@class,'swal2-container')]    15s
    Wait Until Keyword Succeeds    10s    1s    Click Element                            id:search_prc_no_btn_0_11
    Wait Until Element Is Visible            xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']         timeout=30s
    Click Button                             xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']
    Sleep                                    2s
    Wait Until Element Is Visible            id:btn-professionals            timeout=30s
    Click Button                             id:btn-professionals
    Wait Until Element Is Visible            xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']         timeout=30s
    Click Button                             xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']
    Sleep                                    2s

Documents Tab
    Sleep                                    5s
    Click Element                            id:is_gov_required
    Click Element                            id:is_proj_required
    Click Element                            id:is_loc_required
    Click Element                            id:is_sign_required
    Click Element                            id:is_required_1
    Click Element                            id:is_required_2
    Click Element                            id:is_required_3
    Click Element                            id:is_required_4
    Click Element                            id:is_required_5
    Wait Until Element Is Visible            id:gov_id
    Select From List By Label                id:gov_id                     Philippine Passport
    Choose File                              id=select_upload_gov_file     ${File1}

    Execute Javascript                       document.getElementById('select_upload_project_file').style.display='block'
    Choose File                              id=select_upload_project_file   ${PDFFile1}
    Execute Javascript                       document.getElementById('select_upload_project_file').style.display='none'
    Sleep                                    3s
    Execute Javascript                       document.getElementById('select_upload_project_file').style.display='block'
    Choose File                              id=select_upload_project_file    ${PDFFile2}
    Execute Javascript                       document.getElementById('select_upload_project_file').style.display='none' 
    Sleep                                    3s
    Execute Javascript                       document.getElementById('select_upload_project_file').style.display='block'
    Choose File                              id=select_upload_project_file    ${PDFFile3}
    Execute Javascript                       document.getElementById('select_upload_project_file').style.display='none'
    Sleep                                    3s
    Execute Javascript                       document.getElementById('select_location_file').style.display='block'
    Choose File                              id=select_location_file    ${File2}
    Execute Javascript                       document.getElementById('select_location_file').style.display='none'
    Sleep                                    3s
    Execute Javascript                       document.getElementById('select_location_file').style.display='block'
    Choose File                              id=select_location_file    ${File3}
    Execute Javascript                       document.getElementById('select_location_file').style.display='none'
    Sleep                                    3s
    Choose File                              id=select_signature_file   ${File4}
    Choose File                              id=document_1              ${File5}
    Choose File                              id=document_2              ${File6}
    Choose File                              id=document_3              ${File7}
    Choose File                              id=document_4              ${File8}
    Choose File                              id=document_5              ${File9}
    Scroll Element Into View                 id:document_remarks
    Sleep                                    2s
    Input Text                               id:document_remarks        Document Remarks
    Sleep                                    3s
    Click Element                            id:btn-document    
    Wait Until Element Is Visible            xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']         timeout=10s
    Click Button                             xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']       
    Log To Console                           Putting Automation to Sleep due to Manual Upload of Specific Files
    Sleep                                    99999         

