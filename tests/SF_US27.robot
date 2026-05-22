*** Settings ***
Resource          ../resources/low_level_keywords.resource
Resource          ../resources/medium_level_keywords.resource
Resource          ../resources/high_level_keywords.resource

*** Test Cases ***
US27 Testing Edit Functionality of FID and TCD Files 
    Login to Sora Fuel

    # Navigate to the View Results Functionality for the MEA "P9876-E0001-M0001" from MEA Dashboard Page
    # Verify the tabular values for GC Results for Run "1": "20" "0.67" "0.36" "53.94" "54.30"
    # Verify the tabular values for GC Results for Run "2": "20" "0.60" "0.53" "87.92" "88.45"
    
    # Navigate to MEA Dashboard Page
    # Navigate to the Edit Functionality for the MEA "P9876-E0001-M0001" from MEA Dashboard Page
    # Browse to the Edit Button of GC File for Index "1" from the MEA Edit Page
    # Browse to Recent Files from Google Drive and Select File with Iterations "1"
    # Verify Incorrect file upload and reupload the file with Iterations "2"
    # Save Changes from GC File Upload from MEA Edit Page
    # Save and Close a Process from MEA Edit Page and View Results for "P9876-E0001-M0001"
    # Verify the tabular values for GC Results for Run "1": "20" "0.96" "0.52" "53.94" "54.47"

    # Navigate to MEA Dashboard Page
    # Navigate to the Edit Functionality for the MEA "P9876-E0001-M0001" from MEA Dashboard Page
    # Browse to the Edit Button of GC File for Index "1" from the MEA Edit Page
    # Browse to Recent Files from Google Drive and Select File with Iterations "1"
    # Verify Incorrect file upload and reupload the file with Iterations "3"
    # Save Changes from GC File Upload from MEA Edit Page
    # Save and Close a Process from MEA Edit Page and View Results for "P9876-E0001-M0001"
    # Verify the tabular values for GC Results for Run "1": "20" "0.67" "0.36" "53.94" "54.30"

    # Navigate to MEA Dashboard Page
    # Navigate to the Edit Functionality for the MEA "P9876-E0001-M0001" from MEA Dashboard Page
    # Browse to the Edit Button of GC File for Index "2" from the MEA Edit Page
    # Browse to Recent Files from Google Drive and Select File with Iterations "2"
    # Verify Incorrect file upload and reupload the file with Iterations "4"
    # Save Changes from GC File Upload from MEA Edit Page
    # Save and Close a Process from MEA Edit Page and View Results for "P9876-E0001-M0001"
    # Verify the tabular values for GC Results for Run "1": "20" "0.41" "0.37" "87.91" "88.28"

    # Navigate to MEA Dashboard Page
    # Navigate to the Edit Functionality for the MEA "P9876-E0001-M0001" from MEA Dashboard Page
    # Browse to the Edit Button of GC File for Index "2" from the MEA Edit Page
    # Browse to Recent Files from Google Drive and Select File with Iterations "2"
    # Verify Incorrect file upload and reupload the file with Iterations "1"
    # Save Changes from GC File Upload from MEA Edit Page
    # Save and Close a Process from MEA Edit Page and View Results for "P9876-E0001-M0001"
    # Verify the tabular values for GC Results for Run "1": "20" "0.67" "0.36" "53.94" "54.30"

    # Navigate to MEA Dashboard Page
    # Navigate to the Edit Functionality for the MEA "P9876-E0001-M0001" from MEA Dashboard Page
    # Browse to the Edit Button of GC File for Index "3" from the MEA Edit Page
    # Browse to Recent Files from Google Drive and Select File with Iterations "1"
    # Verify Incorrect file upload and reupload the file with Iterations "3"
    # Save Changes from GC File Upload from MEA Edit Page
    # Save and Close a Process from MEA Edit Page and View Results for "P9876-E0001-M0001"
    # Verify the tabular values for GC Results for Run "2": "20" "0.41" "0.37" "87.91" "88.28"

    # Navigate to MEA Dashboard Page
    # Navigate to the Edit Functionality for the MEA "P9876-E0001-M0001" from MEA Dashboard Page
    # Browse to the Edit Button of GC File for Index "3" from the MEA Edit Page
    # Browse to Recent Files from Google Drive and Select File with Iterations "1"
    # Verify Incorrect file upload and reupload the file with Iterations "2"
    # Save Changes from GC File Upload from MEA Edit Page
    # Save and Close a Process from MEA Edit Page and View Results for "P9876-E0001-M0001"
    # Verify the tabular values for GC Results for Run "2": "20" "0.60" "0.53" "87.92" "88.45"

    # Navigate to MEA Dashboard Page
    # Navigate to the Edit Functionality for the MEA "P9876-E0001-M0001" from MEA Dashboard Page
    # Browse to the Edit Button of GC File for Index "4" from the MEA Edit Page
    # Browse to Recent Files from Google Drive and Select File with Iterations "2"
    # Verify Incorrect file upload and reupload the file with Iterations "1"
    # Save Changes from GC File Upload from MEA Edit Page
    # Save and Close a Process from MEA Edit Page and View Results for "P9876-E0001-M0001"
    # Verify the tabular values for GC Results for Run "2": "20" "0.96" "0.52" "53.94" "54.47"

    # Navigate to MEA Dashboard Page
    # Navigate to the Edit Functionality for the MEA "P9876-E0001-M0001" from MEA Dashboard Page
    # Browse to the Edit Button of GC File for Index "4" from the MEA Edit Page
    # Browse to Recent Files from Google Drive and Select File with Iterations "2"
    # Verify Incorrect file upload and reupload the file with Iterations "4"
    # Save Changes from GC File Upload from MEA Edit Page
    # Save and Close a Process from MEA Edit Page and View Results for "P9876-E0001-M0001"
    # Verify the tabular values for GC Results for Run "2": "20" "0.60" "0.53" "87.92" "88.45"


    [Teardown]    Close all Tests for Sora Fuel