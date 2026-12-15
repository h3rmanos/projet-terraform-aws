# projet-terraform-aws

Projet individuel – Infrastructures programmables (HEH) : automatisation du déploiement d'une infrastructure AWS avec Terraform et GitHub Actions.

## Buckets d'état Terraform

L'état Terraform est stocké à distance dans un bucket S3 par environnement (région `us-east-1`), créés une seule fois par le script d'amorçage `scripts/create_bucket.sh` (blocage de l'accès public + versioning).

| Environnement | Bucket |
|---|---|
| dev | `heh-tfstate-dherman-dev` |
| staging | `heh-tfstate-dherman-staging` |
| prod | `heh-tfstate-dherman-prod` |

> Les noms prévus par l'énoncé (`heh-tfstate-<env>`) étaient déjà pris : les noms de buckets S3 sont uniques au niveau mondial. J'ai donc ajouté mon nom (`heh-tfstate-dherman-<env>`). Ce nom est utilisé partout dans le projet (script, backend, variable `state_bucket`).

## Documentation

- `docs/journal_ia.md` : journal d'usage de l'IA
- `docs/temps.md` : temps passé par fiche

## Sources

- Pipeline dynamique (fiche 5) inspiré de l'article « The only Terraform pipeline you will ever need » (Zencore, Medium) : https://medium.com/zencore/the-only-terraform-pipeline-you-will-ever-need-github-actions-for-multi-environment-deployments-a2cb25d72473 . L'article est écrit pour Google Cloud : seule l'idée (job de détection des dossiers modifiés + matrice dynamique) a été reprise et adaptée à ce projet (AWS, secrets du Learner Lab, ordre network puis application, approbation pour prod uniquement).
