*** Settings ***
Library           SeleniumLibrary
Resource          locators.resource
Resource          low_level_keywords.resource
Resource          medium_level_keywords.resource

*** Keywords ***

Enter all the credentials in New Project Page "${Name}", "${Details}", "${SDate}", "${Owner}" 
    [Documentation]    Enter all the credentials in New Project Page 
    ...
    ...    == Description: ==
    ...    Enter all the credentials in New Project Page
    ...
    ...    == Author: ==
    ...    Ahmed Mazhar

    [Tags]    DONE
    Click On Locator    ${new_project_name}
    Write On Locator    ${new_project_name}    ${Name}
    Click On Locator    ${new_project_detail}
    Capture Page Screenshot
    Write On Locator    ${new_project_detail}    ${Details}
    Click On Locator    ${new_project_start_date}
    Mouse Over    ${new_project_start_date}
    Sleep    0.5
    Press Keys    NONE    CTRL+A
    Sleep    0.5
    Press Keys    NONE    BACKSPACE
    Write On Locator    ${new_project_start_date}    ${SDate}
    Click On Locator    ${new_project_owner_dropdown}
    Send Keys To Locator    ${new_project_owner_input}    ${Owner}
    Press Key    ${new_project_owner_input}    \\13
    Capture Page Screenshot


Enter all the following credentials in New Project Page "${Name}", "${Details}", "${Owner}" 
    [Documentation]    Enter all the credentials in New Project Page 
    ...
    ...    == Description: ==
    ...    Enter all the credentials in New Project Page
    ...
    ...    == Author: ==
    ...    Ahmed Mazhar

    [Tags]    DONE
    Click On Locator    ${new_project_name}
    Write On Locator    ${new_project_name}    ${Name}
    Click On Locator    ${new_project_detail}
    Capture Page Screenshot
    Write On Locator    ${new_project_detail}    ${Details}
    Click On Locator    ${new_project_owner_dropdown}
    Send Keys To Locator    ${new_project_owner_input}    ${Owner}
    Sleep    2
    Press Key    ${new_project_owner_input}    \\13
    Capture Page Screenshot




Create Multiple Incremental Experiments "${Experiment}" "${Value}"
    [Documentation]    Create multiple new incremental experiments
    ...
    ...    == Description: ==
    ...    Create multiple new incremental experiments
    ...
    ...    == Author: ==
    ...    Ahmed Mazhar


    FOR    ${index}    IN RANGE    ${Experiment}
        ${current_value}=    Evaluate    ${Value} + ${index}
        Create New Experiment "${current_value}" from Select Experiment Page
    END


Select File with "${number}" iterations from Google Drive for DC Page
    [Documentation]    Select File with a number of iterations from Google Drive for DC Page
    ...
    ...    == Description: ==
    ...    Select File with a number of iterations from Google Drive for DC Page
    ...
    ...    == Author: ==
    ...    Ahmed Mazhar

    [Tags]    DONE

    Convert To Integer    ${number}
    Sleep    2
    FOR    ${index}    IN RANGE    ${number}
        Press Keys    NONE    ARROW_RIGHT
        Sleep    1
    END
    Sleep    2
    Press Keys    NONE    ENTER 
    Sleep    3
    Unselect Frame
    Sleep    2
    ${is_visible} =    Run Keyword And Return Status    Element Should Be Visible    ${warning_file_not_created}
    Run Keyword If    ${is_visible}    Run Keywords
    ...    Click Element    ${ok_universal}
    ...    AND    Click On Composed Locator    ${import_option_select}    Local
    ...    AND    Click On Composed Locator    ${import_option_select}    Google Drive
    ...    AND    Sleep    3
    ...    AND    Browse from Google Drive
    ...    AND    Navigate to "SoraFuel" from Google Drive
    ...    AND    Select File with "${number}" iterations from Google Drive 
    Capture Page Screenshot


Verify that in both Anode and Cathode, the Catalyst Layer, the field Catalyst is not editable
    [Documentation]    Verify that in both Anode and Cathode, the Catalyst Layer, the field Catalyst is not editable
    ...
    ...    == Description: ==
    ...    Verify that in both Anode and Cathode, the Catalyst Layer, the field Catalyst is not editable
    ...
    ...    == Author: ==
    ...    Ahmed Mazhar

    [Tags]    DONE

    Verify that in Anode Catalyst Layer, the field Catalyst is not editable
    Verify that in Cathode Catalyst Layer, the field Catalyst is not editable


Verify the tabular values for GC Results for Run "${Run}": "${V1}" "${V2}" "${V3}" "${V4}" "${V5}"
    [Documentation]    Save Changes from GC File Upload from MEA Edit Page
    ...
    ...    == Description: ==
    ...    Save Changes from GC File Upload from MEA Edit Page
    ...
    ...    == Author: ==
    ...    Ahmed Mazhar

    [Tags]    DONE

    ${locator} =   Composed Locator    ${category_results_page}    Gas Chromatography Results
    Wait For Locator    ${locator}
    Scroll Element Into View    ${locator}
    Click On Locator    ${locator}
    Click On Locator    ${header_results_page}
    FOR    ${index}    IN RANGE    3
        Press Keys    NONE    ARROW_DOWN
        Sleep    0.05
    END
    Wait For Composed Locator made with two inputs    ${gc_table_results}    ${Run}    ${V1}
    Double click on Composed Locator made with two inputs    ${gc_table_results}    ${Run}    ${V1}
    Capture Page Screenshot
    Wait For Composed Locator made with two inputs    ${gc_table_results}    ${Run}    ${V2}
    Double click on Composed Locator made with two inputs    ${gc_table_results}    ${Run}    ${V2}
    Capture Page Screenshot
    Wait For Composed Locator made with two inputs    ${gc_table_results}    ${Run}    ${V3}
    Double click on Composed Locator made with two inputs    ${gc_table_results}    ${Run}    ${V3}
    Capture Page Screenshot
    Wait For Composed Locator made with two inputs    ${gc_table_results}    ${Run}    ${V4}
    Double click on Composed Locator made with two inputs    ${gc_table_results}    ${Run}    ${V4}
    Capture Page Screenshot
    Wait For Composed Locator made with two inputs    ${gc_table_results}    ${Run}    ${V5}
    Double click on Composed Locator made with two inputs    ${gc_table_results}    ${Run}    ${V5}
    Click On Locator    ${locator}
    Capture Page Screenshot



Browse to Recent Files from Google Drive and Select File with Iterations "${Number}"
    [Documentation]    Browse to Recent Files from Google Drive and Select File with Iterations "${Number}"
    ...
    ...    == Description: ==
    ...    Browse to Recent Files from Google Drive and Select File with Iterations "${Number}"
    ...
    ...    == Author: ==
    ...    Ahmed Mazhar
    
    [Tags]    DONE


    Press Keys    NONE    ARROW_RIGHT
    Sleep    2
    Press Keys    NONE    ARROW_RIGHT
    Sleep    2
    Press Keys    NONE    ARROW_RIGHT
    Sleep    2
    Press Keys    NONE    ENTER
    Sleep    5
    FOR    ${index}    IN RANGE    ${Number}
        Press Keys    NONE    ARROW_RIGHT
        Sleep    2
    END
    Capture Page Screenshot
    Press Keys    NONE    ENTER
    Sleep    3
    Capture Page Screenshot
    
Verify Incorrect file upload and reupload the file with Iterations "${Number}"
    [Documentation]    Verify Incorrect file upload and reupload the file with Iterations "${Number}"
    ...
    ...    == Description: ==
    ...    Verify Incorrect file upload and reupload the file with Iterations "${Number}"
    ...
    ...    == Author: ==
    ...    Ahmed Mazhar

    [Tags]    DONE

    Wait For Locator    ${update_universal}
    Scroll Element Into View    ${update_universal}
    Click On Locator    ${update_universal}
    Wait For Locator    ${proceed_universal}
    Click On Locator    ${proceed_universal}
    Wait Until Element Is Not Visible    ${loader_gc_files}
    Wait For Locator    ${error_universal}
    Capture Page Screenshot
    Sleep    3
    Press Keys    NONE    ENTER
    Sleep    3
    ${is_visible}=    Run Keyword And Return Status    Element Should Be Visible    ${ok_universal}
    Run Keyword If    ${is_visible}    Click On Locator    ${ok_universal}
    Sleep    2
    ${is_visible}=    Run Keyword And Return Status    Element Should Be Visible    ${reset_universal}
    Run Keyword If    ${is_visible}    Reset before Upload from Google Drive
    Sleep    2
    Click On Locator    ${browse_drive}
    Sleep    5
    Browse to Recent Files from Google Drive and Select File with Iterations "${Number}"


Navigate to Initiate Remotely and Choose User: "${User}"
    [Documentation]    Create multiple new incremental experiments
    ...
    ...    == Description: ==
    ...    Create multiple new incremental experiments
    ...
    ...    == Author: ==
    ...    Ahmed Mazhar


    Click On Locator    ${initiate_remotely_universal}
    Wait For Composed Locator    ${select_remote_user}    ${User}
    Click on Composed Locator    ${select_remote_user}    ${User}
    Wait For Locator    ${connect_user}
    Scroll Element Into View    ${connect_user}
    Click On Locator    ${connect_user}
    Sleep    40
    Select Frame    ${iframe_pre_connect}
    Sleep    2
    Wait For Locator    ${screen_option}
    Click On Locator    ${screen_option}
    Sleep    10
    Select Frame    ${iframe_post_connect}

