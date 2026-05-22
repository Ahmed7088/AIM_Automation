# Sora Fuel GitLab Integration Test Automation

## Overview
This repository contains automated test cases for Sora Fuel's GitLab integration, focusing on project management, experiment tracking, and data management systems. The test automation framework is built using Robot Framework with Selenium for browser automation.

## Project Structure
```
GitLab_Integration/
├── .git/                 # Git version control
├── .gitlab-ci.yml        # CI/CD configuration
├── Dockerfile           # Docker configuration
├── README.md            # Project documentation
├── interactive_console_output.xml  # Console output
├── log.html             # Detailed test log
├── output.xml           # Test execution results
├── report.html          # Test report
├── resources/           # Test resources
│   ├── __pycache__/    # Python cache
│   ├── attrdict/       # Attribute dictionary module
│   ├── db_keywords.resource  # Database operation keywords
│   ├── high_level_keywords.resource  # High-level business process keywords
│   ├── locators.resource        # Page element locators
│   ├── low_level_keywords.resource   # Basic browser operations
│   ├── medium_level_keywords.resource # Page-specific interactions
│   └── variables.py        # Global variables
├── sync.sh              # Synchronization script
├── tests/              # Test cases
│   ├── SF_US1.robot    # General testing till project completion
│   ├── SF_US2.robot    # Project creation and basic operations
│   ├── SF_US3.robot    # MEA configuration
│   ├── SF_US4.robot    # Experiment setup
│   ├── SF_US5.robot    # Data collection
│   ├── SF_US6.robot    # File management
│   ├── SF_US7.robot    # PStat configuration
│   ├── SF_US8.robot    # EIS data handling
│   ├── SF_US9.robot    # LSV data handling
│   ├── SF_US10.robot   # Test station management
│   ├── SF_US11.robot   # Data validation
│   ├── SF_US12.robot   # Error handling
│   ├── SF_US13.robot   # Performance testing
│   ├── SF_US14.robot   # Integration testing
│   ├── SF_US15.robot   # Security testing
│   ├── SF_US16.robot   # Backup testing
│   ├── SF_US17.robot   # Recovery testing
│   ├── SF_US18.robot   # UI testing
│   ├── SF_US19.robot   # Accessibility testing
│   ├── SF_US20.robot   # Network testing
│   ├── SF_US21.robot   # Database testing
│   ├── SF_US22.robot   # File system testing
│   ├── SF_US23.robot   # Session management
│   └── SF_US24.robot   # Audit logging
├── testsDatabase/      # Test database files
│   ├── schema.sql      # Database schema
│   ├── test_data.sql   # Test data initialization
│   └── cleanup.sql     # Data cleanup scripts
└── results/            # Test execution outputs
```

## Test Framework Architecture

### Resource Organization
1. **Low-level Keywords**
   - Basic browser operations
   - Element interactions
   - Wait conditions
   - Browser navigation
   - Form handling
   - File operations
   - Network operations

2. **Medium-level Keywords**
   - Page-specific interactions
   - Form validation
   - Navigation flows
   - Data entry
   - Table operations
   - Dialog handling
   - File uploads

3. **High-level Keywords**
   - Business process workflows
   - End-to-end scenarios
   - System integration
   - Data validation
   - Error handling
   - Performance testing
   - Security testing

### Database Integration
- Uses dedicated database keywords
- Supports test data management
- Includes audit logging
- Handles data cleanup
- Supports transaction management
- Implements data validation
- Provides backup utilities

## Test Cases Overview

### Project Management Tests
- Project creation and setup
- Project configuration
- Project status management
- Project deletion
- Project archiving
- Project sharing
- Project templates

### Experiment Management Tests
- Experiment creation
- MEA (Membrane Electrode Assembly) configuration
- Experiment execution
- Data collection
- Result analysis
- Experiment reporting
- Experiment archiving

### Data Management Tests
- File uploads (Google Drive)
- PStat EIS data handling
- PStat LSV data handling
- GC file management
- Data validation
- Data export
- Data backup

### System Integration Tests
- Google Drive integration
- Database integration
- Network integration
- Session management
- Error handling
- Recovery scenarios

### Performance Tests
- Load testing
- Stress testing
- Response time testing
- Memory usage testing
- Resource utilization
- Concurrent operations

### Security Tests
- Access control
- Authentication
- Authorization
- Data encryption
- Audit logging
- Security monitoring

## CI/CD Configuration

### GitLab CI/CD Setup
```yaml
stages:
  - test

variables:
  DISPLAY: ":99"
  SCREEN_RES: "1920x1080x24"
  HEADLESS: "True"
  GIT_STRATEGY: fetch

# Uses custom Docker image with specific Chrome version
# Runs tests in headless mode
# Generates JUnit-style reports
# Artifacts expire after 1 week
```

## Docker Configuration

### Dockerfile Details
- Uses Python 3.8 slim base image
- Installs Chrome browser and ChromeDriver
- Configures Xvfb for headless display
- Sets up virtual display environment
- Includes necessary system dependencies

## Test Execution Process

### Test Case Structure
```robot
*** Settings ***
Resource          ../resources/low_level_keywords.resource
Resource          ../resources/medium_level_keywords.resource
Resource          ../resources/high_level_keywords.resource
Library    SeleniumLibrary    screenshot_root_directory=results/

*** Test Cases ***
Test Case Name
    Step 1: Setup
    Step 2: Action
    Step 3: Validation
    Step 4: Cleanup
    [Teardown] Cleanup resources
```

### Test Data Management
- Uses environment variables for configuration
- Supports test data initialization
- Implements data cleanup
- Handles test data variations
- Supports data validation

## Reporting and Results

### Output Files
- `output.xml`: Test execution results in XML format
- `report.html`: Detailed test report
- `log.html`: Complete test execution log
- `interactive_console_output.xml`: Console output

### Artifacts
- Test screenshots
- Test logs
- Test reports
- Performance metrics
- Error logs

## Requirements

### System Requirements
- Python 3.8+
- Chrome browser
- ChromeDriver
- Xvfb
- GitLab CI/CD
- Docker

### Software Dependencies
- Robot Framework
- SeleniumLibrary
- Database drivers
- Google Drive API
- Performance testing tools
- Security testing tools

## Getting Started

### Prerequisites
1. Install Python 3.8+
2. Install required dependencies
3. Configure environment variables
4. Set up database connection
5. Configure Google Drive credentials

### Running Tests
1. Clone the repository
2. Install dependencies
3. Configure environment
4. Run tests using:
   ```bash
   robot tests/SF_US1.robot
   ```

### CI/CD Integration
1. Push code to GitLab
2. GitLab CI/CD pipeline triggers automatically
3. Tests run in Docker container
4. Results are published to GitLab

## Contributing

### Adding New Test Cases
1. Create new test file in `tests/` directory
2. Follow existing naming convention (SF_USX.robot)
3. Use appropriate resource files
4. Add necessary keywords
5. Include proper test data
6. Add cleanup steps

### Updating Resources
1. Modify relevant resource file
2. Update keyword documentation
3. Update test cases
4. Update test data
5. Update documentation

## License
This project is proprietary and confidential. All rights reserved.

## Support
For support, please contact the project maintainers.

## Version History
- Initial version with basic test cases
- Added CI/CD integration
- Enhanced test coverage
- Improved error handling
- Added performance testing
- Added security testing
- Added accessibility testing
- Added backup testing
- Added recovery testing