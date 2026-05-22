*** Settings ***
Resource          ../resources/low_level_keywords.resource
Resource          ../resources/medium_level_keywords.resource
Resource          ../resources/high_level_keywords.resource

*** Test Cases ***
US21 Testing MEA Edit Functionality, Deleting all Files, Verifying Deletion from Results Page, then Uploading all Files and Verifying Upload from Results Page 
    Login to Sora Fuel
    Navigate to MEA Dashboard Page
    Navigate to the Edit Functionality for the MEA "P0019-E0001-M0001" from MEA Dashboard Page
    Delete the Initial File/Files for GC from the MEA Edit Page
    Delete the File/Files for "PS" from the MEA Edit Page
    Delete the File/Files for "EIS" from the MEA Edit Page
    Delete the File/Files for "LSV" from the MEA Edit Page 
    Navigate to MEA Dashboard Page
    Navigate to the View Results Functionality for the MEA "P0019-E0001-M0001" from MEA Dashboard Page
    Verify Error "No DC Power Supply data available" being displayed for the Category "DC Power Supply Results"
    Verify Error "No PStat (LSV) data available" being displayed for the Category "Potentiostat Readings"
    Verify Error "No PStat (EIS) data available" being displayed for the Sub-Category EIS Results
    Verify Error "No GC data available" being displayed for the Category "Gas Chromatography Results"
    Navigate to MEA Dashboard Page
    Navigate to the Edit Functionality for the MEA "P0019-E0001-M0001" from MEA Dashboard Page
    Upload a new File for Intrument PS with Iterations "3"
    For Instrument GC While Remembering Folder upload a new File with Iterations "6" "7"
    For Instrument EIS While Remembering Folder upload a new File with Iterations "4"
    For Instrument LSV While Remembering Folder upload a new File with Iterations "5"
    Save and Close a Process from MEA Edit Page
    Navigate to the View Results Functionality for the MEA "P0019-E0001-M0001" from MEA Dashboard Page
    Verify File Name "PS.csv" being displayed for the Category "DC Power Supply Results"
    Verify File Name "3-12-002_BoL-02_01_LSV_C01.mpt" being displayed for the Category "Potentiostat Readings"
    Verify File Name "3-12-002_BoL-02_03_GEIS_C01.mpt" being displayed for the Category "Potentiostat Readings"
    Verify File Name "TCD_3-3-018_B2_Trial2_Run2.pdf" being displayed for the Category "Gas Chromatography Results"
    Verify File Name "FID_3-3-018_B2_Trial2_Run1.pdf" being displayed for the Category "Gas Chromatography Results"
    Verify File Name "PS.csv" being displayed for the Category "Gas Chromatography Results"

    [Teardown]    Close the Browser