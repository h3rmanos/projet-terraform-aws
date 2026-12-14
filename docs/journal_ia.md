# Journal d'usage de l'IA

Usages significatifs de l'IA pendant le projet (voir consignes transversales, section 5.4).

| Date et étape | Outil IA et objectif du prompt | Ce que j'ai retenu | Ce que j'ai vérifié, modifié ou rejeté |
|---|---|---|---|
| 14/12/2026 – Fiche 1 (IA libre) | Claude : pourquoi stocker l'état Terraform dans un bucket S3 | Le state distant est partagé avec les pipelines GitHub Actions, isolé par environnement (un bucket par env), chiffré et versionné. Les buckets doivent exister avant `terraform init`, donc ils ne peuvent pas être créés par Terraform. | Explication relue et reformulée pour le jalon. |
| 14/12/2026 – Fiche 1 | Claude : contenu du `.gitignore` | Le template Terraform de GitHub ignore `*.tfvars`, alors que le projet a besoin des tfvars de dev/staging/prod (aucun secret dedans). | J'ai gardé le template GitHub, remplacé `*.tfvars` par `*.secret.tfvars` et ajouté les fichiers d'identifiants. |
| 14/12/2026 – Fiche 1 | Claude : script d'amorçage `scripts/create_bucket.sh` | Boucle sur dev/staging/prod : `create-bucket`, blocage de l'accès public, versioning. Le chiffrement SSE-S3 est déjà actif par défaut ; `encrypt = true` se met dans le backend (fiche 2). | J'ai demandé une version plus simple, lancé le script et vérifié avec `aws s3 ls`, `get-bucket-versioning` et `get-public-access-block`. |
| 14/12/2026 – Fiche 1 | Claude : erreurs rencontrées | `aws: command not found` : `bash` dans PowerShell lance WSL, il faut Git Bash. `AccessDenied` (`voc-cancel-cred`) : session Learner Lab terminée, il faut redémarrer le lab et recopier les clés. `BucketAlreadyExists` : noms S3 uniques au niveau mondial. | J'ai relancé le script dans Git Bash, renouvelé les clés et renommé les buckets en `heh-tfstate-dherman-<env>`. |
| 14/12/2026 – Fiche 1 | Remarque | J'ai collé par erreur des sorties de commande contenant mon numéro de compte AWS (compte Learner Lab temporaire). | À partir de maintenant, je masque le numéro de compte avant de partager une sortie. |
