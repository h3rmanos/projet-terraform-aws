#!/bin/bash
# cree les 3 buckets s3 pour le state terraform (a lancer une seule fois)
set -e
export AWS_PAGER=""

for ENV in dev staging prod; do
  BUCKET="heh-tfstate-dherman-$ENV"
  echo "creation de $BUCKET"
  aws s3api create-bucket --bucket $BUCKET --region us-east-1
  # le state ne doit jamais etre public
  aws s3api put-public-access-block --bucket $BUCKET \
    --public-access-block-configuration BlockPublicAcls=true,IgnorePublicAcls=true,BlockPublicPolicy=true,RestrictPublicBuckets=true
  # garde les anciennes versions du state
  aws s3api put-bucket-versioning --bucket $BUCKET --versioning-configuration Status=Enabled
done

aws s3 ls
