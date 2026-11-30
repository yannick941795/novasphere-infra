# Sécurité
Secret de chaque environnement fourni par GitHub et variable éphémère, écrit avec value_wo. Fichier instance accessible uniquement à root. IMDSv2 requis. En compte classique limiter ssm:GetParameter à l’ARN du paramètre de l’environnement et kms:Decrypt à la clé dédiée si utilisée. Le profil précréé du lab est plus large. OIDC est fourni en exemple pour un compte classique. HTTP public réservé à la démonstration. Scan à exécuter sur les deux dépôts : checkov -d . --framework terraform ; joindre la sortie et justifier chaque exception avant gel.

## Audit exécuté sur Ubuntu
Checkov 3.4.12 : 27 réussites, 18 alertes, 1 exception, 0 erreur de lecture. Analyse statique du code local, modules externes non développés.

| Contrôle | Ressource | Alerte ouverte |
|---|---|---|
| CKV_TF_1 | web | Ensure Terraform module sources use a commit hash |
| CKV_TF_1 | vpc | Ensure Terraform module sources use a commit hash |
| CKV_AWS_337 | aws_ssm_parameter.db_password | Ensure SSM parameters are using KMS CMK |
| CKV_TF_1 | web | Ensure Terraform module sources use a commit hash |
| CKV_TF_1 | vpc | Ensure Terraform module sources use a commit hash |
| CKV_AWS_337 | aws_ssm_parameter.db_password | Ensure SSM parameters are using KMS CMK |
| CKV_AWS_23 | aws_security_group.alb | Ensure every security group and rule has a description |
| CKV_AWS_382 | aws_security_group.alb | Ensure no security groups allow egress from 0.0.0.0:0 to port -1 |
| CKV_AWS_260 | aws_security_group.alb | Ensure no security groups allow ingress from 0.0.0.0:0 to port 80 |
| CKV_AWS_23 | aws_security_group.web | Ensure every security group and rule has a description |
| CKV_AWS_382 | aws_security_group.web | Ensure no security groups allow egress from 0.0.0.0:0 to port -1 |
| CKV_AWS_131 | aws_lb.web | Ensure that ALB drops HTTP headers |
| CKV_AWS_150 | aws_lb.web | Ensure that Load Balancer has deletion protection enabled |
| CKV_AWS_2 | aws_lb_listener.http | Ensure ALB protocol is HTTPS |
| CKV2_AWS_20 | aws_lb.web | Ensure that ALB redirects HTTP requests into HTTPS ones |
| CKV_AWS_378 | aws_lb_target_group.web | Ensure AWS Load Balancer doesn't use HTTP protocol |
| CKV2_AWS_28 | aws_lb.web | Ensure public facing ALB are protected by WAF |
| CKV_AWS_103 | aws_lb_listener.http | Ensure that load balancer is using at least TLS 1.2 |
