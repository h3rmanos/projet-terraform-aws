#!/bin/bash
# Script d'amorçage : crée les 3 buckets S3 qui stockent l'état Terraform.
# À lancer UNE seule fois, avant le premier terraform init.

set -e   # arrête le script dès qu'une commande échoue
export AWS_PAGER=""   # désactive le pager de l'AWS CLI (sinon le script se bloque)
REGION="us-east-1"

for ENV in dev staging prod
do
  BUCKET="heh-tfstate-dherman-$ENV"
  echo "Création de $BUCKET"

  # 1. Créer le bucket
  aws s3api create-bucket --bucket $BUCKET --region $REGION

  # 2. Bloquer tout accès public (le state ne doit jamais être public)
  aws s3api put-public-access-block --bucket $BUCKET \
    --public-access-block-configuration BlockPublicAcls=true,IgnorePublicAcls=true,BlockPublicPolicy=true,RestrictPublicBuckets=true

  # 3. Activer le versioning (garde les anciennes versions du state)
  aws s3api put-bucket-versioning --bucket $BUCKET \
    --versioning-configuration Status=Enabled
done

# 4. Vérifier que les buckets existent
aws s3 ls