#!/bin/bash

BUCKET_NAME="tfstatebckend14jan"

# List all object versions
VERSIONS=$(aws s3api list-object-versions --bucket $BUCKET_NAME --query 'Versions')

# Delete each version
for row in $(echo "${VERSIONS}" | jq -r '.[] | @base64'); do
    _jq() {
        echo ${row} | base64 --decode | jq -r ${1}
    }

    KEY=$(_jq '.Key')
    VERSION_ID=$(_jq '.VersionId')

    aws s3api delete-object --bucket $BUCKET_NAME --key $KEY --version-id $VERSION_ID
done

# List all delete markers
DELETE_MARKERS=$(aws s3api list-object-versions --bucket $BUCKET_NAME --query 'DeleteMarkers')

# Delete each delete marker
for row in $(echo "${DELETE_MARKERS}" | jq -r '.[] | @base64'); do
    _jq() {
        echo ${row} | base64 --decode | jq -r ${1}
    }

    KEY=$(_jq '.Key')
    VERSION_ID=$(_jq '.VersionId')

    aws s3api delete-object --bucket $BUCKET_NAME --key $KEY --version-id $VERSION_ID
done

echo "All versions and delete markers deleted from bucket $BUCKET_NAME"
