*** Settings ***
Resource          ../resources/low_level_keywords.resource
Resource          ../resources/medium_level_keywords.resource
Resource          ../resources/high_level_keywords.resource

*** Test Cases ***
US25 Verifying the Functionality of Custom Search Filter that are displayed
    Login to Sora Fuel
    Navigate to MEA Dashboard Page
    Reset and then Navigate to Custom Search Filter from MEA Dashboard Page
    From Custom Search Filter "Super ID" input Value "P0014-E0002-M0001" and verify all the results

    Reset and then Navigate to Custom Search Filter from MEA Dashboard Page
    From Custom Search Filter "Membrane ID" DropDown input Value "2-1-099 T1" and verify all results
    Reset and then Navigate to Custom Search Filter from MEA Dashboard Page

    [Teardown]    Close the Browser