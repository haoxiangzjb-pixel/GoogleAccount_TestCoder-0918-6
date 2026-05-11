import json

def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message.
    
    Args:
        event: The event data passed to the Lambda function.
        context: The context in which the Lambda function is running.
    
    Returns:
        dict: A dictionary containing the status code and response body.
    """
    response = {
        "statusCode": 200,
        "body": json.dumps({
            "message": "Success! The Lambda function executed successfully.",
            "status": "ok"
        })
    }
    return response
