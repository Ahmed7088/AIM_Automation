*** Settings ***
Resource          ../resources/low_level_keywords.resource
Resource          ../resources/medium_level_keywords.resource
Resource          ../resources/high_level_keywords.resource
Library    SeleniumLibrary    screenshot_root_directory=results/

*** Test Cases ***
US26 General Testing till the completion of the Project for US27
    Login to Sora Fuel
    Create a New Project from Dashboard
    Enter all the following credentials in New Project Page "Testing FID and TCD Edit", "Edit Functionality for GC Files", "Ahmed"
    Enter a New Project ID "9876" from New Project Page and Save Changes
    Navigate to the MEA Page for "P9876"
    Initiate MEA
    
    Create New Experiment "1" from Select Experiment Page
    Start New Experiment "1" from Select Experiment Page
    Create a New MEA UserInput ID "1" from Initiation Page
    Set Fabricated by to "Ahmed" from MEA Details on Initiation Page
    Select the following Value "-1032ur09wu" for the "Catalyst Layer Anode ID" from Experiment Initiation page
    Select the following Value "456" for the "Catalyst Layer Cathode ID" from Experiment Initiation page
    Save Changes from Initiation Page
    Add Test Details "Test Station" from Testing Details Page with Value "DSV1"
    Navigate to Upload DC Power Supply Results Page from Testing Details Page
    Skip a Step
    Select Import type for Upload DC Power Supply to "Google Drive"
    Select Import type for Upload DC Power Supply to "Local"
    Select Import type for Upload DC Power Supply to "Google Drive"
    Enter Label "GC Configuration" in GC Results Page via pressing Tab
    Navigate to Upload GC Files tab
    Browse Drive for the Run: "FID Run : 1"
    Navigate to "Recent Files" from Google Drive other than SoraFuel Folder
    Select File with "3" iterations from Google Drive
    Browse Drive for the Run: "TCD Run :1"
    Select File with "1" iterations from Google Drive
    Set Time as "20" from GC File Upload
    If error select file with "3" and "1" iterations again for DC Power Supply with Time "20"
    Save Changes from GC File Upload

    Navigate to Upload GC Files tab
    Browse Drive for the Run: "FID Run : 2"
    Select File with "2" iterations from Google Drive
    Browse Drive for the Run: "TCD Run :2"
    Select File with "4" iterations from Google Drive
    Set Time as "20" from GC File Upload
    If error select file with "2" and "4" iterations again for DC Power Supply with Time "20"
    Save Changes from GC File Upload
    Navigate to PStat EIS Page from GC Files Page
    Skip a Step
    Skip a Step
    
    [Teardown]    Close the Browser