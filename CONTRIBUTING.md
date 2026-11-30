# RÃ¨gles d'Ã©quipe novasphere-infra

- Une branche par changement, nommÃ©e `feat/â€¦` ou `fix/â€¦`.
- Pull request relue par un autre membre avant merge sur `main`.
- Un tag par sÃ©ance : `v5.<sÃ©ance>.0`.
- Jamais commitÃ© : `*.tfstate*`, `*.tfvars`, `*.pem`, `.env`, `ansible/inventory*.ini`.
- `terraform plan` lu intÃ©gralement avant tout `apply`.
- `force-unlock` seulement aprÃ¨s avoir vÃ©rifiÃ© que personne n'a d'opÃ©ration en cours.
- Avant de quitter : `terraform destroy`, ou `scripts/stop-evening.sh prod` si l'infra sert demain.
- Lecture S1 : la documentation du backend S3 indique que `dynamodb_table` est dÃ©prÃ©ciÃ© au profit de `use_lockfile`.
