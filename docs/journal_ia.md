# Journal d'usage de l'IA

| Date et étape | Outil IA et objectif | Ce que j'ai retenu | Vérifié / modifié |
|---|---|---|---|
| 14/12 – Fiche 1 | Claude : rôle du state dans S3 | State partagé avec le pipeline, un bucket par env, versionné | Reformulé pour le jalon |
| 14/12 – Fiche 1 | Claude : `.gitignore` et script `create_bucket.sh` | Ne pas ignorer les `.tfvars` d'environnement | Script lancé, buckets vérifiés (`aws s3 ls`) |
| 14/12 – Fiche 1 | Claude : erreurs (WSL, session Learner Lab expirée, nom de bucket pris) | Utiliser Git Bash, renouveler les clés, noms S3 uniques | Buckets renommés `heh-tfstate-dherman-<env>` |
| 14/12 – Fiche 2 | Claude : concepts + composant network complet (backend, main, variables, tfvars, outputs), faute de temps | Module VPC, variables par env, outputs lus par application | Code relu ligne par ligne ; je refais le composant seul pour m'exercer |
| 14/12 – Fiche 2 | Claude : module application (SG + EC2 + user data) et composant application dev, faute de temps | terraform_remote_state, templatefile, SG HTTP sans SSH | À relire ligne par ligne et refaire seul avant le jalon |
| 14/12 – Fiche 3 | Claude : workflow CI complet (.github/workflows/ci.yml) à ma demande, faute de temps | matrice + max-parallel 1, id/outcome, continue-on-error + statut final, github-script, alls-green | À relire étape par étape ; je dois savoir expliquer chaque action au jalon |
| 14/12 – Fiche 3 | Claude : traitement des 11 règles Checkov (6 corrigées, 5 justifiées par checkov:skip) | corriger quand c'est possible, justifier quand c'est imposé par les consignes ou impossible dans le Learner Lab | Décisions relues, à savoir justifier au jalon |
| 15/12 – Fiche 4 | Claude : structure du workflow CD (cd.yml : plan fichier, résumé, artefact, apply du plan, outputs) | partie encadrée seulement | Permissions, durée de conservation et approbation de prod laissées à compléter par moi (partie restreinte, sans IA) |
| 15/12 – Fiche 4 (partie restreinte) | Claude : explication des options (droits, conservation, approbateurs, nombre, délai) puis mise en forme YAML de MES choix | choix faits par moi : moindre privilège (contents read + issues write), plan gardé 30 jours, approbateur = moi (idéalement le prof), 1 approbation, délai 30 min | Valeurs décidées par moi, Claude n'a fait que les écrire en YAML |
| 15/12 – Fiche 4 | Claude : ajout de staging (copie des composants dev, tfvars et bucket de staging) + extension des matrices CI/CD + condition d'approbation forcée sur dev pour le test | staging = même code, seuls tfvars et bucket changent ; workflows statiques = matrices à modifier à la main | Condition d'approbation à remettre sur /prod/ après le test |
| 15/12 – Fiche 4 | Claude : remise de la condition d'approbation sur /prod/ apres le test | le test sur dev a montre la pause + issue + approve | - |
| 15/12 – Simplification | Claude : relecture de tout le code et simplification (commentaire de PR plus court, checkov en texte au lieu de JSON, verification finale en une condition, outputs inutiles retires, script des buckets plus court) | meme fonctionnement, moins de lignes | A verifier sur une PR (CI verte + commentaire) |
