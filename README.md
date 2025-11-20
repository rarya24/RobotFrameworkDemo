# Robot Framework Selenium Example

This project demonstrates how to run simple UI tests using Robot Framework + SeleniumLibrary.

## Installation

1. Create a virtual environment:
   python -m venv venv

2. Activate it:
   Windows:   .\venv\Scripts\activate
   Mac/Linux: source venv/bin/activate

3. Install dependencies:
   pip install -r requirements.txt

## Running Tests

Run all tests:
   robot tests/

Run a specific test:
   robot tests/google_test.robot

## Test Reports

After execution, Robot Framework generates:
- log.html
- report.html
- output.xml


