import boto3
import random
import time
import os

bucket = os.getenv("S3_BUCKET")
s3 = boto3.client("s3")

num = random.randint(1, 1000000)

filename = f"number-{int(time.time())}.txt"
with open(filename, "w") as f:
    f.write(str(num))

s3.upload_file(filename, bucket, filename)

print(f"Uploaded {filename} with number {num}")
