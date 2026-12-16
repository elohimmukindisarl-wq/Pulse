# Pulse Social

Application web Pulse Social (interface française), publiée comme site statique.

## Démarrage local

Ouvrir `index.html` via un serveur HTTP local. L'application charge Supabase JS et ses dépendances front-end depuis des CDN.

## Configuration Supabase

L'application utilise le projet Supabase configuré dans son écran de connexion. Les valeurs intégrées au fichier sont une URL de projet et une clé **publique** publishable, destinées au navigateur. Vérifier les règles RLS et les permissions Storage avant toute mise en production.

**Ne jamais placer** de clé `service_role`, `sb_secret_...`, certificat Agora, secret Gemini ou secret de paiement dans le HTML, dans Git ou dans une variable exposée au navigateur. Les opérations privilégiées doivent rester dans des Edge Functions avec vérification d'identité et d'autorisations.

## Installation mobile et notifications

Le projet inclut un manifeste PWA (`manifest.webmanifest`), une icône (`icon.svg`) et un service worker (`sw.js`). Le service worker met en cache l'interface pour un rechargement hors ligne et affiche les notifications push reçues.

Pour activer l'abonnement push :
1. Générer une paire de clés VAPID.
2. Saisir uniquement la clé publique dans Paramètres → Notifications.
3. Conserver la clé privée dans les secrets du serveur Supabase, jamais dans le navigateur.
4. Déployer/configurer un expéditeur push côté serveur. Le service worker affiche les notifications reçues, mais l'expédition n'est pas encore automatisée par les événements sociaux.

## Confidentialité

La migration `supabase/migrations/20261216150000_enforce_private_profile_visibility.sql` applique la visibilité des profils privés et des publications au niveau RLS. Les utilisateurs voient leurs propres profils, les profils publics et ceux des membres qu'ils suivent. Le réglage Compte privé est relié à `profiles.is_private`.

## Déploiement Netlify

- Build command : laisser vide.
- Publish directory : `.`.
- Le fichier `netlify.toml` contient la configuration statique et quelques en-têtes de sécurité.
- Activer HTTPS et vérifier les variables et fonctions côté serveur avant d'ouvrir le service au public.

## Contrôles effectués sur le projet

- Le manifeste PWA, l'icône et le service worker sont présents.
- Les politiques RLS de confidentialité ont été appliquées et vérifiées sur Supabase.
- Les fonctions de déclencheur ne sont plus directement exécutables par les rôles clients ; les RPC qui exigent une session ont été retirées du rôle anonyme et les search_path signalés ont été fixés.
- Le réglage Compte privé est relié au champ `profiles.is_private`.
- Les notifications push nécessitent encore les clés VAPID et un expéditeur serveur.

## Contrôles effectués sur le fichier source

- Analyse HTML effectuée.
- Vérification syntaxique des scripts JavaScript intégrés avec Node.js.
- Aucune clé service-role ni clé secrète Gemini détectée dans le fichier examiné. La clé publique Supabase et l'App ID Agora sont visibles côté client, ce qui est attendu pour ces identifiants publics.

## Vérifications de sécurité restantes

Le dernier contrôle Supabase signale encore 32 fonctions `SECURITY DEFINER` exécutables par des utilisateurs connectés : elles doivent être auditées individuellement avant de modifier leurs droits, car plusieurs sont utilisées par les fonctions sociales et d'administration. La fonction publique `username_available(text)` reste volontairement accessible pour le formulaire d'inscription. La protection des mots de passe compromis est désactivée dans Auth et doit être activée dans le tableau de bord Supabase.

## Important

Ce dépôt contient l'application front-end. Il ne remplace pas les migrations SQL, les Edge Functions, les secrets du projet Supabase, ni la configuration des fournisseurs externes. Tester les parcours d'inscription, publication, médias, StoreApp, publicités, paiement, notifications et Live sur le projet connecté avant la mise en production.
