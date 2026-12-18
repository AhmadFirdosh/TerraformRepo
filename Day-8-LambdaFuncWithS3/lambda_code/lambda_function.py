import boto3
import os
import json
from datetime import datetime, timezone

s3 = boto3.client("s3")

def lambda_handler(event, context):

    bucket = os.environ["BUCKET_NAME"]

    file_name = event.get("file", "scheduled-file.txt")

    content = {
        "message": event.get("message", "Scheduled upload"),
        "upload_time": datetime.now(timezone.utc).isoformat()
    }

    s3.put_object(
        Bucket=bucket,
        Key=file_name,
        Body=json.dumps(content),
        ContentType="application/json"
    )

    return {
        "statusCode": 200,
        "message": "File uploaded successfully",
        "bucket": bucket,
        "file": file_name
    }