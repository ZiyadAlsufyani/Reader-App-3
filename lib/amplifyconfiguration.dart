const amplifyconfig = '''{
    "UserAgent": "aws-amplify-cli/2.0",
    "Version": "1.0",
    "analytics": {
        "plugins": {
            "awsPinpointAnalyticsPlugin": {
                "pinpointAnalytics": {
                    "appId": "8c16c0f77aad45debdbe5d4a29843daa",
                    "region": "ap-south-1"
                },
                "pinpointTargeting": {
                    "region": "ap-south-1"
                }
            }
        }
    },
    "api": {
        "plugins": {
            "awsAPIPlugin": {
                "readerapp": {
                    "endpointType": "GraphQL",
                    "endpoint": "https://v5j73piufzaojld5pfzrmn4utm.appsync-api.me-south-1.amazonaws.com/graphql",
                    "region": "me-south-1",
                    "authorizationType": "AMAZON_COGNITO_USER_POOLS",
                    "apiKey": "da2-c5lp3qcmwncengjlf7um3ucdjy"
                }
            }
        }
    },
    "auth": {
        "plugins": {
            "awsCognitoAuthPlugin": {
                "UserAgent": "aws-amplify-cli/0.1.0",
                "Version": "0.1.0",
                "IdentityManager": {
                    "Default": {}
                },
                "CredentialsProvider": {
                    "CognitoIdentity": {
                        "Default": {
                            "PoolId": "me-south-1:40c81b9c-1adf-40e4-a217-4dfbf45e03b9",
                            "Region": "me-south-1"
                        }
                    }
                },
                "CognitoUserPool": {
                    "Default": {
                        "PoolId": "me-south-1_W4Zqy4JDu",
                        "AppClientId": "1ktkoa7plvpnmvbhk0ma30ffl8",
                        "Region": "me-south-1"
                    }
                },
                "Auth": {
                    "Default": {
                        "authenticationFlowType": "USER_SRP_AUTH",
                        "socialProviders": [],
                        "usernameAttributes": [
                            "EMAIL"
                        ],
                        "signupAttributes": [
                            "EMAIL",
                            "GIVEN_NAME",
                            "PREFERRED_USERNAME"
                        ],
                        "passwordProtectionSettings": {
                            "passwordPolicyMinLength": 8,
                            "passwordPolicyCharacters": [
                                "REQUIRES_LOWERCASE",
                                "REQUIRES_NUMBERS",
                                "REQUIRES_SYMBOLS",
                                "REQUIRES_UPPERCASE"
                            ]
                        },
                        "mfaConfiguration": "OFF",
                        "mfaTypes": [
                            "SMS"
                        ],
                        "verificationMechanisms": [
                            "EMAIL"
                        ]
                    }
                },
                "AppSync": {
                    "Default": {
                        "ApiUrl": "https://v5j73piufzaojld5pfzrmn4utm.appsync-api.me-south-1.amazonaws.com/graphql",
                        "Region": "me-south-1",
                        "AuthMode": "AMAZON_COGNITO_USER_POOLS",
                        "ClientDatabasePrefix": "readerapp_AMAZON_COGNITO_USER_POOLS"
                    },
                    "readerapp_API_KEY": {
                        "ApiUrl": "https://v5j73piufzaojld5pfzrmn4utm.appsync-api.me-south-1.amazonaws.com/graphql",
                        "Region": "me-south-1",
                        "AuthMode": "API_KEY",
                        "ApiKey": "da2-c5lp3qcmwncengjlf7um3ucdjy",
                        "ClientDatabasePrefix": "readerapp_API_KEY"
                    },
                    "readerapp_AWS_IAM": {
                        "ApiUrl": "https://v5j73piufzaojld5pfzrmn4utm.appsync-api.me-south-1.amazonaws.com/graphql",
                        "Region": "me-south-1",
                        "AuthMode": "AWS_IAM",
                        "ClientDatabasePrefix": "readerapp_AWS_IAM"
                    }
                },
                "S3TransferUtility": {
                    "Default": {
                        "Bucket": "reader-app-bucket8b655-staging",
                        "Region": "me-south-1"
                    }
                },
                "PinpointAnalytics": {
                    "Default": {
                        "AppId": "8c16c0f77aad45debdbe5d4a29843daa",
                        "Region": "ap-south-1"
                    }
                },
                "PinpointTargeting": {
                    "Default": {
                        "Region": "ap-south-1"
                    }
                }
            }
        }
    },
    "storage": {
        "plugins": {
            "awsS3StoragePlugin": {
                "bucket": "reader-app-bucket8b655-staging",
                "region": "me-south-1",
                "defaultAccessLevel": "guest"
            }
        }
    }
}''';
