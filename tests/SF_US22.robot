*** Settings ***
Resource          ../resources/low_level_keywords.resource
Resource          ../resources/medium_level_keywords.resource
Resource          ../resources/high_level_keywords.resource

*** Test Cases ***
US22 Testing MEA Edit Functionality, Editing Testing Details and MEA Configurations 
    Login to Sora Fuel
    Navigate to MEA Dashboard Page
    Navigate to the Edit Functionality for the MEA "P0019-E0001-M0001" from MEA Dashboard Page
    Set Fabricated by to "Ammad" from MEA Details on Initiation Page
    Select the following Value "Std Ni Foam" for the "Catalyst Layer Anode ID" from Experiment Initiation page
    Select the following Value "2-2-100" for the "Catalyst Layer Cathode ID" from Experiment Initiation page
    Add Test Details "Test Station" from Testing Details Page with Value "TS2 V2"
    Add Test Details "Tested By" from Testing Details Page with Value "Ammad"
    [Teardown]    Close all Tests for Sora Fuel