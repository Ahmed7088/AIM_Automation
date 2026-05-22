*** Settings ***
Resource          ../resources/low_level_keywords.resource
Resource          ../resources/medium_level_keywords.resource
Resource          ../resources/high_level_keywords.resource

*** Test Cases ***
US20 Testing the New MEA Edit Functionality via Deleting and Uploading all Files 
    Login to Sora Fuel
    # Navigate to MEA Dashboard Page
    # Navigate to the Edit Functionality for the MEA "P0019-E0001-M0001" from MEA Dashboard Page
    # Delete the Initial File/Files for GC from the MEA Edit Page
    # Delete the File/Files for "PS" from the MEA Edit Page
    # Delete the File/Files for "EIS" from the MEA Edit Page
    # Delete the File/Files for "LSV" from the MEA Edit Page
    # Navigate to MEA Dashboard Page
    # Navigate to the Edit Functionality for the MEA "P0019-E0001-M0001" from MEA Dashboard Page
    # Upload a new File for Intrument PS with Iterations "3"
    # For Instrument GC While Remembering Folder upload a new File with Iterations "6" "7"
    # For Instrument EIS While Remembering Folder upload a new File with Iterations "4"
    # For Instrument LSV While Remembering Folder upload a new File with Iterations "5"
    # Save and Close a Process from MEA Edit Page

    [Teardown]    Close the Browser