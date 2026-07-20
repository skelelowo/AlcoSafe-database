
db.createCollection("users", {
    "capped": false,
    "validator": {
        "$jsonSchema": {
            "bsonType": "object",
            "title": "users",
            "properties": {
                "_id": {
                    "bsonType": "objectId"
                },
                "email": {
                    "bsonType": "string"
                },
                "password": {
                    "bsonType": "string"
                },
                "profile": {
                    "bsonType": "object",
                    "properties": {
                        "name": {
                            "bsonType": "string"
                        },
                        "last_name": {
                            "bsonType": "string"
                        },
                        "brith_date": {
                            "bsonType": "date"
                        },
                        "weight": {
                            "bsonType": "number"
                        },
                        "height": {
                            "bsonType": "number"
                        },
                        "gender": {
                            "bsonType": "string"
                        }
                    },
                    "additionalProperties": false
                },
                "consumption_goals": {
                    "bsonType": "object",
                    "properties": {
                        "description": {
                            "bsonType": "string"
                        },
                        "start_date": {
                            "bsonType": "date"
                        },
                        "end_date": {
                            "bsonType": "date"
                        },
                        "status": {
                            "bsonType": "bool"
                        }
                    },
                    "additionalProperties": false
                },
                "recommendations": {
                    "bsonType": "object",
                    "properties": {
                        "message": {
                            "bsonType": "string"
                        },
                        "date": {
                            "bsonType": "string"
                        }
                    },
                    "additionalProperties": false
                }
            },
            "additionalProperties": false
        }
    },
    "validationLevel": "off",
    "validationAction": "warn"
});




db.createCollection("drinks", {
    "capped": false,
    "validator": {
        "$jsonSchema": {
            "bsonType": "object",
            "title": "drinks",
            "properties": {
                "_id": {
                    "bsonType": "objectId"
                },
                "name": {
                    "bsonType": "string"
                },
                "alcohol_level": {
                    "bsonType": "number"
                },
                "drink_type": {
                    "bsonType": "object",
                    "properties": {
                        "name": {
                            "bsonType": "string"
                        },
                        "description": {
                            "bsonType": "string"
                        }
                    },
                    "additionalProperties": false
                }
            },
            "additionalProperties": false
        }
    },
    "validationLevel": "off",
    "validationAction": "warn"
});




db.createCollection("consumption_sessions", {
    "capped": false,
    "validator": {
        "$jsonSchema": {
            "bsonType": "object",
            "title": "consumption_sessions",
            "properties": {
                "_id": {
                    "bsonType": "objectId"
                },
                "user_id": {
                    "bsonType": "objectId"
                },
                "start_time": {
                    "bsonType": "date"
                },
                "end_time": {
                    "bsonType": "date"
                },
                "emotional_states": {
                    "bsonType": "object",
                    "properties": {
                        "name": {
                            "bsonType": "string"
                        },
                        "description": {
                            "bsonType": "string"
                        },
                        "moment": {
                            "bsonType": "string"
                        }
                    },
                    "additionalProperties": false
                },
                "consumption_records": {
                    "bsonType": "object",
                    "properties": {
                        "quantity": {
                            "bsonType": "number"
                        },
                        "date_time": {
                            "bsonType": "date"
                        },
                        "estimated_bac": {
                            "bsonType": "number"
                        },
                        "drink": {
                            "bsonType": "object",
                            "properties": {
                                "name": {
                                    "bsonType": "string"
                                },
                                "alcohol_level": {
                                    "bsonType": "string"
                                }
                            },
                            "additionalProperties": false
                        },
                        "alerts": {
                            "bsonType": "object",
                            "properties": {
                                "message": {
                                    "bsonType": "string"
                                }
                            },
                            "additionalProperties": false
                        }
                    },
                    "additionalProperties": false
                }
            },
            "additionalProperties": false
        }
    },
    "validationLevel": "off",
    "validationAction": "warn"
});




db.createCollection("consumption_logs", {
    "capped": false, 
    "validator": {
        "$jsonSchema": {
            "bsonType": "object",
            "title": "consumption_logs",
            "properties": {
                "_id": {
                    "bsonType": "objectId"
                },
                "user_id": {
                    "bsonType": "string"
                },
                "date": {
                    "bsonType": "date"
                },
                "observation": {
                    "bsonType": "string"
                },
                "consumption_details": {
                    "bsonType": "object",
                    "properties": {
                        "quantity": {
                            "bsonType": "string"
                        },
                        "consumption_time": {
                            "bsonType": "date"
                        }
                    },
                    "additionalProperties": false
                }
            },
            "additionalProperties": false
        }
    },
    "validationLevel": "off",
    "validationAction": "warn"
});
