# Architecture
Clients → ALB HTTP → groupe cible → ASG (2 à 4 EC2 Amazon Linux 2023) sur deux zones. Seul le SG de l’ALB atteint nginx. Chaque environnement possède son VPC, son préfixe S3 et son SecureString. Les subnets publics assurent les sorties HTTPS sans NAT. Le profil LabInstanceProfile sert à lire SSM. Module commun figé à v1.0.0. Extension proposée : contrôle de nginx via SSM.
