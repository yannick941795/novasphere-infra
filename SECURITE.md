# Sécurité
Secret de chaque environnement fourni par GitHub et variable éphémère, écrit avec value_wo. Fichier instance accessible uniquement à root. IMDSv2 requis. En compte classique limiter ssm:GetParameter à l’ARN du paramètre de l’environnement et kms:Decrypt à la clé dédiée si utilisée. Le profil précréé du lab est plus large. OIDC est fourni en exemple pour un compte classique. HTTP public réservé à la démonstration. Scan à exécuter sur les deux dépôts : checkov -d . --framework terraform ; joindre la sortie et justifier chaque exception avant gel.


## Audit final du module v1.0.1 et des deux environnements
Checkov 3.4.12 : 32 contrôles réussis, zéro échec, 14 exceptions, zéro erreur de lecture.

- CKV_TF_1 · web : Voir annotation dans le code.
- CKV_TF_1 · vpc : Voir annotation dans le code.
- CKV_AWS_337 · aws_ssm_parameter.db_password : Voir annotation dans le code.
- CKV_TF_1 · web : Voir annotation dans le code.
- CKV_TF_1 · vpc : Voir annotation dans le code.
- CKV_AWS_337 · aws_ssm_parameter.db_password : Voir annotation dans le code.
- CKV_AWS_260 · aws_security_group.alb : Voir annotation dans le code.
- CKV_AWS_150 · aws_lb.web : Voir annotation dans le code.
- CKV_AWS_91 · aws_lb.web : Voir annotation dans le code.
- CKV_AWS_2 · aws_lb_listener.http : Voir annotation dans le code.
- CKV2_AWS_20 · aws_lb.web : Voir annotation dans le code.
- CKV_AWS_378 · aws_lb_target_group.web : Voir annotation dans le code.
- CKV2_AWS_28 · aws_lb.web : Voir annotation dans le code.
- CKV_AWS_103 · aws_lb_listener.http : Voir annotation dans le code.
