*** Settings ***
Library    SeleniumLibrary
Documentation    PQUE Sign Online Encoder
Resource   ../resources/PQUE.resource
Suite Setup    Open Browser    https://paranaquelgu.unifysyscontrol.com/    chrome
Suite Teardown   NONE


*** Variables ***
${URL}    https://paranaquelgu.unifysyscontrol.com/
${BROWSER}    chrome
${USERNAME}    obo_citizen01@sharklasers.com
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
    Wait Until Element Is Visible   xpath=//img[@src="https://paranaquelgu.unifysyscontrol.com/assets/images/paranaque_main/menu-images/obo-menu.png"]  timeout=30s
    Click Element    xpath=//img[@src="https://paranaquelgu.unifysyscontrol.com/assets/images/paranaque_main/menu-images/obo-menu.png"]
    Select Frame  xpath=//div[@class='iframe-container']//iframe[@id='page-content-wrapper']
    Wait Until Element Is Visible   xpath=//a[@href='https://paranaqueobo.unifysyscontrol.com/obo-citizen/category' and .//h5[text()='Submit Online Application']]  timeout=30s
    Click Element    xpath=//a[@href='https://paranaqueobo.unifysyscontrol.com/obo-citizen/category' and .//h5[text()='Submit Online Application']]
    Wait Until Element Is Visible   xpath=//div[@class='col-lg-4 btn-asset']//label[text()='Sign Permit']/ancestor::a  timeout=20s
    Click Element    xpath=//div[@class='col-lg-4 btn-asset']//label[text()='Sign Permit']/ancestor::a

Owner Information
    Sleep                      2s
    Input Text                 id:permit_no      12345678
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
    Input Text                               id:owner_house_no               4-A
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
    Input Text                               id:project_title                 Sign Project Test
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
    Select From List By Label                id:occu_character               Residential (Dwellings)
    Select From List By Label                id:occu_classified_as           A-1
    Click Element                            id:scope_type_1
    Click Element                            id:install_type_1
    Input Text                               id:meter_length                  15
    Input Text                               id:meter_width                   15
    Input Text                               id:area_total                    150
    Input Text                               id:sign_label                    Sign Label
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
    Scroll Element Into View                 id:prof_ptr_no_1
    Wait Until Element Is Visible            id:search_prc_no_0_1
    Input Text                               id:search_prc_no_0_1              ${PRC}
    Click Element                            id:search_prc_no_btn_0_1
    Wait Until Element Is Visible            xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']         timeout=10s
    Click Button                             xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']
    Scroll Element Into View                 id:prof_ptr_no_2
    Wait Until Element Is Visible            id:search_prc_no_0_2
    Input Text                               id:search_prc_no_0_2              ${PRC}
    Click Element                            id:search_prc_no_btn_0_2
    Wait Until Element Is Visible            xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']         timeout=10s
    Click Button                             xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']
    Sleep                                    4s
    Click Element                            id:btn-professionals-sbp
    Wait Until Element Is Visible            xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']         timeout=10s
    Click Button                             xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']


Documents Tab
    Sleep                                    5s
    Choose File                              id=document_1              ${File1}
    Choose File                              id=document_2              ${File2}
    Choose File                              id=document_3              ${File3}
    Choose File                              id=document_4              ${File4}
    Choose File                              id=document_5              ${File5}
    Choose File                              id=document_6              ${File6}
    Choose File                              id=document_11              ${File7}
    Choose File                              id=document_13              ${File8}
    Sleep                                    2s
    Click Element                            id:btn-document
    Wait Until Element Is Visible            xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']         timeout=10s
    Click Button                             xpath=//div[@class='swal2-actions']/button[@class='swal2-confirm swal2-styled' and text()='OK']
 