*** Settings ***
Resource          ../resources/low_level_keywords.resource
Resource          ../resources/medium_level_keywords.resource
Resource          ../resources/high_level_keywords.resource
Resource    ../resources/db_keywords.resource

*** Test Cases ***
US28 Skipping all Steps and then Uploading all Files from MEA Edit Page and Verifying Upload from Results Page
    Login to Sora Fuel
    # Create a New Project from Dashboard
    # Enter all the following credentials in New Project Page "Ahmed Mazhar", "File Upload Testing", "Ahmed"
    # Enter a New Project ID "9" from New Project Page and Save Changes
    # Navigate to the MEA Page for "P0009"
    # Initiate MEA
    # Create New Experiment "1" from Select Experiment Page
    # Start New Experiment "1" from Select Experiment Page
    # Create a New MEA UserInput ID "1" from Initiation Page
    # Set Fabricated by to "Ahmed" from MEA Details on Initiation Page
    # Select the following Value "-1032ur09wu" for the "Catalyst Layer Anode ID" from Experiment Initiation page
    # Select the following Value "456" for the "Catalyst Layer Cathode ID" from Experiment Initiation page
    # Save Changes from Initiation Page
    # Add Test Details "Test Station" from Testing Details Page with Value "DSV1"
    # Navigate to Upload DC Power Supply Results Page from Testing Details Page
    # Skip a Step
    # Skip a Step
    # Skip a Step
    # Skip a Step
    # Navigate to MEA Dashboard Page
    # Navigate to the View Results Functionality for the MEA "P0009-E0001-M0001" from MEA Dashboard Page
    # Verify Error "No DC Power Supply data available" being displayed for the Category "DC Power Supply Results"
    # Verify Error "No PStat (LSV) data available" being displayed for the Category "Potentiostat Readings"
    # Verify Error "No PStat (EIS) data available" being displayed for the Sub-Category EIS Results
    # Verify Error "No GC data available" being displayed for the Category "Gas Chromatography Results"
    # Navigate to MEA Dashboard Page
    # Navigate to the Edit Functionality for the MEA "P0009-E0001-M0001" from MEA Dashboard Page
    # Upload a new File Initially for Intrument PS with Iterations "3"
    # Enter Label "STD" in Upload DC Power Supply Results Page
    # For Instrument GC While Remembering Folder upload a new File with Iterations "6" "7"
    # Enter Label "1" in GC Results Page via pressing Tab
    # For Instrument EIS While Remembering Folder upload a new File with Iterations "4"
    # Enter Label "P Stat Configuration" in PStat EIS Data
    # For Instrument LSV While Remembering Folder upload a new File with Iterations "5"
    # Save and Close a Process from MEA Edit Page
    # Navigate to the View Results Functionality for the MEA "P0009-E0001-M0001" from MEA Dashboard Page
    # Verify File Name "PS.csv" being displayed for the Category "DC Power Supply Results"
    # Verify File Name "3-12-002_BoL-02_01_LSV_C01.mpt" being displayed for the Category "Potentiostat Readings"
    # Verify File Name "3-12-002_BoL-02_03_GEIS_C01.mpt" being displayed for the Category "Potentiostat Readings"
    # Verify File Name "TCD_3-3-018_B2_Trial2_Run2.pdf" being displayed for the Category "Gas Chromatography Results"
    # Verify File Name "FID_3-3-018_B2_Trial2_Run1.pdf" being displayed for the Category "Gas Chromatography Results"
    # Verify File Name "PS.csv" being displayed for the Category "Gas Chromatography Results"
    [Teardown]    Close all Tests for Sora Fuel