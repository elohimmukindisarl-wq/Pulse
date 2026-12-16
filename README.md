# Pulse Social

Application web Pulse Social (interface française), publiée comme site statique.

## Démarrage local

Ouvrir `index.html` via un serveur HTTP local. L'application charge Supabase JS et ses dépendances front-end depuis des CDN.

## Configuration Supabase

L'application utilise le projet Supabase configuré dans son écran de connexion. Les valeurs intégrées au fichier sont une URL de projet et une clé **publique** publishable, destinées au navigateur. Vérifier les règles RLS et les permissions Storage avant toute mise en production.

**Ne jamais placer** de clé `service_role`, `sb_secret_...`, certificat Agora, secret Gemini ou secret de paiement dans le HTML, dans Git ou dans une variable exposée au navigateur. Les opérations privilégiées doivent rester dans des Edge Functions avec vérification d'identité et d'autorisations.

## Déploiement Netlify

- Build command : laisser vide.
- Publish directory : `.`.
- Le fichier `netlify.toml` contient la configuration statique et quelques en-têtes de sécurité.
- Activer HTTPS et vérifier les variables et fonctions côté serveur avant d'ouvrir le service au public.

## Contrôles effectués sur le fichier source

- Analyse HTML effectuée.
- Vérification syntaxique des scripts JavaScript intégrés avec Node.js.
- Aucune clé service-role ni clé secrète Gemini détectée dans le fichier examiné. La clé publique Supabase et l'App ID Agora sont visibles côté client, ce qui est attendu pour ces identifiants publics.

## Important

Ce dépôt contient l'application front-end. Il ne remplace pas les migrations SQL, les Edge Functions, les secrets du projet Supabase, ni la configuration des fournisseurs externes. Tester les parcours d'inscription, publication, médias, StoreApp, publicités, paiement, notifications et Live sur le projet connecté avant la mise en production.
