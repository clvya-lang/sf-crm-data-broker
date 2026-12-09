# Data Broker CRM

[![Deploy to Salesforce](https://raw.githubusercontent.com/afawcett/githubsfdeploy/master/src/main/webapp/resources/img/deploy.png)](https://githubsfdeploy.herokuapp.com?owner=clvya-lang&repo=sf-crm-data-broker)

**Category:** Industry Vertical  
**Salesforce API Version:** 68.0 (Winter '27)

## Overview
End-to-end data brokerage CRM managing upstream data vendors, licensable datasets, buyer licensing contracts, PII/CCPA consent compliance, and dataset readiness audits.

## Architecture & Included Components
- **Custom Objects & Fields:**
- **`Data_Vendor__c`** (Data Vendor): 4 custom fields
- **`Data_Asset__c`** (Data Asset): 5 custom fields
- **`Licensing_Contract__c`** (Licensing Contract): 5 custom fields
- **`Consent_Audit_Log__c`** (Consent Audit Log): 4 custom fields
- **Lightning App & Tabs:** Custom Lightning App (`Data Broker CRM`) with dedicated tabs and a Lightning Record Page (`FlexiPage`)
- **Apex Automation & Tests:** `LicensingContractTrigger`, `LicensingContractTriggerHandler`, and `LicensingContractTriggerTest` (Blocks activating a Licensing Contract if Broker Fee Disclosed is unchecked or Annual License Fee is <= 0.)
- **Record-Triggered Flow:** Automated after-save Flow on `Data_Asset__c` (Auto-flags Data Assets with Readiness Score >= 80 and logs review task metadata when Contains PII is checked.)
- **Synthetic Sample Data:** Relational JSON data tree in `data/sample-data-plan.json`

## Data Model (Entity-Relationship Diagram)
```mermaid
erDiagram
    Data_Vendor {
        string Name
        picklist Vendor_Tier
        picklist Compliance_Status
        percent Rev_Share_Percent
        text Primary_Domain
    }
    Data_Asset {
        string Name
        lookup Data_Vendor
        number Record_Count
        checkbox Contains_PII
        picklist Refresh_Cadence
        number Readiness_Score
    }
    Licensing_Contract {
        string Name
        lookup Data_Asset
        currency Annual_License_Fee
        picklist Contract_Status
        date Expiration_Date
        checkbox Fee_Disclosed
    }
    Consent_Audit_Log {
        string Name
        lookup Data_Asset
        picklist Regulation
        picklist Audit_Result
        date Audit_Date
    }
    Data_Vendor ||--o{ Data_Asset : "Data Vendor"
    Data_Asset ||--o{ Licensing_Contract : "Data Asset"
    Data_Asset ||--o{ Consent_Audit_Log : "Data Asset"
```

## Quick Deploy, Seed & Test in a Scratch Org
```bash
git clone https://github.com/clvya-lang/sf-crm-data-broker.git
cd sf-crm-data-broker
sf org create scratch -f config/project-scratch-def.json -a sf-crm-data-broker -d 14
sf project deploy start -o sf-crm-data-broker
sf org assign permset -n sf_crm_data_broker_Admin -o sf-crm-data-broker
sf data import tree -p data/sample-data-plan.json -o sf-crm-data-broker
sf apex run test -n LicensingContractTriggerTest -r human -o sf-crm-data-broker
sf org open -o sf-crm-data-broker
```
