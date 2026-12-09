"""
CloudPilot centralized AWS account configuration.
Only approved AWS accounts are monitored.
"""

ACCOUNTS = {
    "407125827522": {
        "name": "INFO NON PROD",
        "profile": "shubham-karale@infononprod-407125827522",
    },
    "615167489437": {
        "name": "INFO CLIENT ENVIRONMENT",
        "profile": "shubham.karale@infoclientenv-615167489437",
    },
    "381491913668": {
        "name": "AE NON PROD",
        "profile": "aws_read_only_access_ae_non_prod-381491913668",
    },
    "654654524404": {
        "name": "AE PROD",
        "profile": "aws_read_only_access_ae_prod-654654524404",
    },
}

ACCOUNT_IDS = list(ACCOUNTS)

ACCOUNT_PROFILES = {
    account_id: config["profile"]
    for account_id, config in ACCOUNTS.items()
}

ACCOUNT_TUPLES = {
    account_id: (config["name"], config["profile"])
    for account_id, config in ACCOUNTS.items()
}
