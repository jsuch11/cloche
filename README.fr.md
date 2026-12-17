<p align="center"><img src="branding/icon-1024.png" width="112" alt="Icône Cloche"></p>

# Cloche — guide en français

**Votre boîte mail, sous cloche.** Cloche permet à Claude Desktop de **chercher et lire vos e-mails** (jusqu'à 5 boîtes : Gmail, Google Workspace, Infomaniak, iCloud…) **sans jamais pouvoir envoyer, répondre, déplacer ni supprimer** un message.

- Rien à installer à part Claude Desktop (Mac uniquement).
- Vos mots de passe sont gardés dans le trousseau du Mac par Claude Desktop, jamais écrits dans un fichier.
- Le serveur de chaque adresse est trouvé automatiquement, même pour une adresse sur votre propre domaine.

Site : [usecloche.app](https://usecloche.app) · [English README](README.md)

---

## 1. Créer un mot de passe d'application (une fois par adresse)

Claude ne se connecte pas avec votre mot de passe habituel, mais avec un **mot de passe d'application** : un code spécial que vous pouvez supprimer à tout moment sans toucher à votre compte.

**Gmail ou Google Workspace**
1. La validation en deux étapes doit être activée sur le compte Google.
2. Ouvrez <https://myaccount.google.com/apppasswords> (connecté au bon compte).
3. Nom de l'application : `Claude`, puis **Créer**.
4. Copiez le code de 16 lettres (les espaces n'ont pas d'importance).

Compte Google Workspace d'entreprise : si la page n'existe pas, l'administrateur a peut-être désactivé les mots de passe d'application ou l'IMAP.

**Infomaniak**
- Si la double authentification est activée sur votre compte : créez un mot de passe d'application dans le Manager Infomaniak, rubrique sécurité de votre profil (*Mots de passe d'application*).
- Sinon, le mot de passe de l'adresse e-mail fonctionne aussi, mais un mot de passe d'application est plus sûr.

**iCloud** (@icloud.com, @me.com)
1. Ouvrez <https://account.apple.com>, section **Connexion et sécurité** → **Mots de passe pour app**.
2. Créez-en un nommé `Claude` et copiez-le.

**Non pris en charge** : Outlook, Hotmail, Microsoft 365 (Microsoft n'accepte plus ce type de connexion) et Proton Mail.

## 2. Installer Cloche

1. Téléchargez **[cloche.mcpb](https://github.com/jsuch11/cloche/releases/latest/download/cloche.mcpb)**.
2. Double-cliquez dessus : Claude Desktop s'ouvre et propose de l'installer.
   (Sinon : Claude Desktop → **Réglages** → **Extensions** → glissez le fichier dans la fenêtre.)
3. Cliquez **Installer**, puis remplissez le formulaire (il est en anglais) :
   - **Account 1: email address** → votre adresse
   - **Account 1: app password** → le mot de passe d'application
   - Comptes 2 à 5 si vous en avez d'autres (sinon, laissez vide).
4. Enregistrez et vérifiez que l'extension est **activée**.

Claude Desktop indique que l'extension n'est pas vérifiée : c'est normal, elle n'est pas encore signée. Tout le code est public sur GitHub.

## 3. Vérifier que ça marche

Dans une nouvelle conversation, demandez à Claude :

> Vérifie la connexion à mes comptes mail.

Chaque compte doit apparaître comme connecté. Ensuite, par exemple :

> Cherche les factures reçues ce mois-ci sur tous mes comptes.

## 4. Recommandé : couper les outils non liés au mail

La lecture seule empêche toute modification de vos boîtes mail. Le moteur mail propose toutefois quelques petits outils qui agissent ailleurs sur le Mac : ajouter un événement au Calendrier ou un rappel, copier un code dans le presse-papiers, afficher une notification.

Si vous n'en voulez pas : **Réglages** → **Extensions** → **Cloche**, et désactivez :
`add_to_calendar`, `create_reminder`, `get_verification_code`, `check_clipboard_setup`, `configure_alerts`, `configure_verification`, `test_notification`.

## Bon à savoir

- **Le mot de passe d'application n'est pas limité.** Les fournisseurs ne proposent pas de mot de passe « lecture seule » pour ce type de connexion : celui que vous donnez à Cloche ouvre toute la boîte, envoi et suppression compris. Cloche est en lecture seule parce qu'il ne donne jamais à Claude les outils pour envoyer, déplacer ou supprimer, pas parce que le mot de passe serait restreint. Créez un mot de passe d'application réservé à Cloche, ne le réutilisez pas ailleurs, et supprimez-le chez votre fournisseur si vous arrêtez d'utiliser Cloche ou s'il a pu fuiter.
- **Pièces jointes** : Claude peut ouvrir une pièce jointe jusqu'à 5 Mo dans la conversation. Cette version ne l'enregistre pas dans un dossier du Mac.
- **Gmail** : par défaut, la recherche porte sur la boîte de réception. Pour chercher partout, précisez « dans Tous les messages ».
- **Confidentialité** : la connexion se fait directement entre votre Mac et votre fournisseur mail. Une copie locale (cache) est gardée dans `~/Library/Application Support/Cloche`. Les e-mails que Claude lit pour vous répondre font partie de la conversation, comme tout ce que vous lui montrez.
- **Ajouter ou changer un compte** : **Réglages** → **Extensions** → **Cloche** → modifiez les champs.

## En cas de problème

**« Échec d'authentification » / « authentication failed »**
Le mot de passe d'application est faux ou a été supprimé. Créez-en un nouveau (étape 1) et remplacez-le dans les réglages de l'extension.

**L'extension apparaît comme déconnectée ou en erreur**
Ouvrez le Finder, faites **⇧⌘G** et collez :
`~/Library/Application Support/Cloche/status.txt`
Ce fichier (en anglais) indique, compte par compte, ce qui a été reconnu ou pourquoi un compte a été ignoré : *not a valid email address* (adresse invalide), *unknown provider* (fournisseur inconnu), *no app password* (mot de passe manquant)…

**« Unknown provider » (fournisseur inconnu)**
Votre adresse utilise un hébergeur que Cloche ne reconnaît pas. Demandez à votre hébergeur l'adresse de son serveur IMAP et indiquez-la dans le champ **Advanced: custom servers**, par exemple `mondomaine.ch=imap.mondomaine.ch`.

## Désinstaller

**Réglages** → **Extensions** → **Cloche** → **Désinstaller**. Puis supprimez le dossier `~/Library/Application Support/Cloche` et, chez votre fournisseur, les mots de passe d'application créés pour Claude.
