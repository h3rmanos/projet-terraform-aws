#!/bin/bash
# met a jour les secrets aws du depot a partir de ~/.aws/credentials
# a lancer apres chaque nouvelle session learner lab
set -e

gh secret set AWS_ACCESS_KEY_ID --body "$(aws configure get aws_access_key_id)"
gh secret set AWS_SECRET_ACCESS_KEY --body "$(aws configure get aws_secret_access_key)"
gh secret set AWS_SESSION_TOKEN --body "$(aws configure get aws_session_token)"

gh secret list
