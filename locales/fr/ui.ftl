# Textes des écrans de fenêtre (gdl-ui), mis en forme par i18n.js.

service-unavailable = Le service ne répond pas. Nouvelle tentative…
screen-not-ready = Cet écran est encore en cours de construction.
action-close = Fermer

about-name = gdrive-desktop-linux
about-version = Version { $version }
about-license = Logiciel libre, distribué sous licence GPL-3.0.
about-unofficial = Client Google Drive non officiel : ce projet n'est ni affilié à Google ni approuvé par Google.
about-third-party = Logiciels tiers ({ $count })
about-license-file = fichier de licence dans le paquet
about-project = Page du projet : { $url }
about-update-available = La version { $version } est disponible
about-update-now = Mettre à jour maintenant
about-update-release = Voir les nouveautés
about-update-downloading = Téléchargement de la version { $version }…
about-update-password = Saisissez le mot de passe administrateur pour installer la version { $version }.
about-update-installing = Installation de la version { $version }… L'application redémarre d'elle-même.

action-pause = Pause
action-resume = Reprendre

header-signed-out = Vous n'êtes pas connecté
header-starting = Connexion à votre compte…
header-indexing = Lecture de votre Drive pour la première fois… ({ $indexed } éléments lus)
header-synced = Synchronisation terminée
header-error = Synchronisation incomplète
header-syncing = { $count ->
    [one] Synchronisation de 1 élément
   *[other] Synchronisation de { $count } éléments
}
header-offline = Aucune connexion Internet
header-quota-full = Le stockage est plein
header-needs-sign-in = Reconnectez-vous au compte
header-paused = Synchronisation en pause
header-last-sync-now = Dernière synchronisation il y a moins d'une minute
header-last-sync = Dernière synchronisation { $ago }
header-never-synced = Pas encore synchronisé
header-remaining = Encore environ { $time }
header-error-detail = { $count ->
    [one] 1 élément n'a pas pu être synchronisé
   *[other] { $count } éléments n'ont pas pu être synchronisés
}
header-offline-detail = Les modifications seront téléversées au retour de la connexion
header-quota-detail = Libérez de l'espace de stockage Drive pour continuer la synchronisation

showing = Affichage de { $from }–{ $to } sur { $total }

action-cancel = Annuler
action-retry = Réessayer
sign-in = Se connecter
search-placeholder = Rechercher dans Google Drive
account-menu = Compte
more-options = Plus d'options

view-start = Accueil
view-activity = Activité de synchronisation
view-history = Historique
view-folders = Dossiers connectés
view-offline = Fichiers hors ligne
view-shared = Partagés avec moi
view-notifications = Notifications
view-links = Liens rapides
view-cloud = Navigateur cloud
cloud-title = Navigateur cloud
cloud-new = Nouveau
cloud-recent = Récents
cloud-root = Emplacement
cloud-refresh = Actualiser
cloud-filter = Filtrer ce dossier
cloud-empty = Ce dossier est vide.
cloud-no-match = Aucun fichier ne correspond à « { $query } ».
cloud-folder = Dossier
cloud-shared-by = Partagé par { $owner }
cloud-new-folder = Nouveau dossier
cloud-new-document = Google Docs
cloud-new-spreadsheet = Feuille Google
cloud-new-presentation = Présentation Google
cloud-created = Créé dans Google Drive
cloud-open-folder = Ouvrir le dossier
cloud-delete = Mettre à la corbeille
cloud-delete-title = Mettre à la corbeille de Google Drive ?
cloud-delete-body = « { $name } » sera placé dans la corbeille de Google Drive. Vous pouvez le restaurer depuis Google Drive sur le Web.
cloud-deleted = Mis à la corbeille de Google Drive

sidebar-collapse = Réduire la barre latérale
sidebar-expand = Développer la barre latérale
activity-filter-all = Tous
activity-filter-synced = Synchronisés
activity-filter-deleted = Supprimés

nav-label = Sections
pref-nav-errors = Liste des erreurs
row-folder-unavailable = Le dossier qui contenait ce fichier n'est plus disponible.

home-signed-out = Connectez-vous pour voir vos fichiers et suivre la synchronisation.
home-starting = Connexion à vos comptes. Cela ne prend que quelques secondes.
home-indexing = Lecture de votre Drive pour la première fois… ({ $indexed } éléments lus). Cela peut prendre quelques minutes.

card-attention = Nécessite votre attention
card-attention-none = Rien ne nécessite votre attention pour le moment.
card-attention-errors = { $count ->
    [one] 1 élément n'a pas pu être synchronisé.
   *[other] { $count } éléments n'ont pas pu être synchronisés.
}
card-attention-open = Voir la liste des erreurs
suspicious-title = Activité suspecte dans vos fichiers
suspicious-text = De nombreux fichiers ont été modifiés d'une manière qui évoque un virus en train de les chiffrer. Les téléversements pour ce compte sont en pause ; les versions précédentes restent dans Drive.
suspicious-review = Examiner
suspicious-recognize = Je reconnais cette activité
suspicious-allow = Autoriser la synchronisation
card-offline = Fichiers disponibles hors ligne
card-offline-text = { $count ->
    [0] Aucun élément hors ligne
    [one] 1 élément hors ligne ({ $size })
   *[other] { $count } éléments hors ligne ({ $size })
}
card-offline-open = Voir les fichiers hors ligne
card-folders = Dossiers connectés
card-folders-none = Aucun dossier de cet ordinateur n'est synchronisé.
card-folders-text = { $count ->
    [one] 1 dossier synchronisé.
   *[other] { $count } dossiers synchronisés.
}
card-folders-attention = { $count ->
    [one] 1 dossier nécessite votre attention.
   *[other] { $count } dossiers nécessitent votre attention.
}
card-folders-open = Voir les dossiers
card-drives = Drives partagés
card-drives-none = Vous n'êtes membre d'aucun drive partagé.
card-drives-text = { $count ->
    [one] 1 drive partagé
   *[other] { $count } drives partagés
}
card-drives-off = { $off ->
    [one] { $count } drives partagés (1 désactivé)
   *[other] { $count } drives partagés ({ $off } désactivés)
}
card-drives-open = Voir les drives
view-drives = Drives partagés
drives-empty = Vous n'êtes membre d'aucun drive partagé. Créez-en un ou demandez à y être ajouté.
drives-off = Désactivé
drives-open-folder = Ouvrir dans le dossier
card-shared = Partagés avec moi
card-shared-text = { $count ->
    [0] Personne n'a partagé de fichiers avec vous
    [one] 1 élément partagé avec vous
   *[other] { $count } éléments partagés avec vous
}
card-shared-open = Voir les éléments partagés
card-sync = État de la synchronisation
card-sync-open = Voir l'activité
card-gemini = Gemini
card-gemini-text = Discutez de vos fichiers Drive avec Gemini, sur le Web.
card-gemini-open = Ouvrir Gemini

activity-empty = Aucune activité de synchronisation pour le moment.
activity-upload-paused = En pause
activity-upload-queued = En attente de téléversement
activity-uploading = Téléversement
activity-uploading-percent = Téléversement ({ $percent } %)
activity-uploaded = Téléversé
activity-upload-canceling = Annulation du téléversement
activity-upload-canceled = Téléversement annulé
activity-upload-failed = Échec du téléversement
activity-downloading = Téléchargement
activity-downloaded = Téléchargé
activity-trashing = Déplacement vers la corbeille
activity-trashed = Dans la corbeille
activity-restoring = Restauration
activity-restored = Restauré
history-text = Les 50 derniers fichiers synchronisés et les 50 derniers fichiers supprimés pour ce compte.
history-tab-synced = Synchronisés
history-tab-deleted = Supprimés
history-empty-synced = Aucun fichier synchronisé pour le moment.
history-empty-deleted = Aucun fichier supprimé pour le moment.
history-action-uploaded = Téléversé sur Drive
history-action-downloaded = Téléchargé depuis Drive
history-action-drive-trash = Déplacé dans la corbeille de Drive
history-action-computer-trash = Déplacé dans la corbeille de l'ordinateur
column-name = Nom
column-size = Taille
column-date = Date
column-status = État
page-size = Éléments par page
page-previous = Page précédente
page-next = Page suivante
row-menu = Actions sur l'élément
row-open-folder = Ouvrir dans le gestionnaire de fichiers
row-open-web = Ouvrir sur le Web
row-share = Partager
row-copy-link = Copier le lien
row-cancel-upload = Annuler le téléversement
link-copied = Lien copié
upload-canceled = Téléversement annulé. La version locale se trouve dans « Téléversements annulés ».
upload-finished-first = Le téléversement s'est terminé avant de pouvoir être annulé.
upload-in-use = Le fichier est encore ouvert dans un autre programme. Fermez-le et réessayez.

offline-empty = Aucun fichier n'est disponible hors ligne.
offline-manage = Gérer les fichiers hors ligne

shared-empty = Rien n'a été partagé avec vous.
shared-by = { $owner } · { $date }
shared-add-shortcut = Ajouter un raccourci à Drive
shortcut-title = Ajouter un raccourci à Drive
shortcut-text = Choisissez le dossier du raccourci. L'élément reste où il se trouve ; le raccourci pointe simplement vers lui.
shortcut-places = Emplacements
shortcut-no-subfolders = Ce dossier ne contient aucun sous-dossier.
shortcut-no-places = Aucun dossier dans lequel ce compte peut créer le raccourci.
shortcut-add = Ajouter le raccourci
shortcut-missing = Aucun élément pour lequel créer le raccourci.

notifications-empty = Aucune notification.
notification-mute = Ne plus afficher
notification-muted = Ce type de notification ne s'affichera plus. Vous pouvez le réactiver dans « Préférences de notification ».
notification-dismiss = Fermer

link-drive-web = Google Drive sur le Web
link-faq = Questions fréquentes
link-help = Aide
link-privacy = Politique de confidentialité
link-terms = Conditions d'utilisation

account-usage = Utilisation de { $used } sur { $total }
account-usage-unlimited = Utilisation de { $used }
account-disconnect = Déconnecter le compte
account-add = Ajouter un autre compte
account-sign-in-again = Se reconnecter
account-needs-sign-in = Doit se reconnecter
account-disconnect-all = Déconnecter tous les comptes
disconnect-all-title = Déconnecter tous les comptes ?
disconnect-all-body = Tous les comptes ({ $count }) seront déconnectés de cet ordinateur.
disconnect-all-done = Comptes déconnectés
onboarding-resume-title = Reconnectez-vous au compte
onboarding-resume-text = La connexion pour { $account } a expiré. Reconnectez-vous avec le même compte : les fichiers sur cet ordinateur restent ici, et ce qui était en attente reprend une fois la connexion rétablie.
onboarding-step-add = Ajouter un compte
onboarding-step-resume = Se reconnecter
onboarding-add-title = Ajouter un autre compte Google
onboarding-add-text = Votre navigateur s'ouvrira sur la page de connexion Google. Connectez-vous avec l'autre compte : il dispose de son propre dossier et les deux se synchronisent en même temps. L'ID client du premier compte est réutilisé.
onboarding-login-failed-already-connected = Ce compte est déjà connecté.
onboarding-login-failed-other-account = Vous vous êtes connecté avec un autre compte. Connectez-vous avec le compte qui doit se reconnecter.
onboarding-login-failed-too-many-accounts = La limite de 4 comptes a été atteinte. Déconnectez-en un avant d'en ajouter un autre.
onboarding-login-failed-add-account-disabled = Votre administrateur n'autorise pas l'ajout d'un autre compte.
onboarding-login-failed-blocked-by-organization = L'organisation du compte n'autorise pas son utilisation avec cette application. Contactez l'administrateur ou connectez-vous avec un autre compte.
onboarding-login-failed-account-disabled = Le compte est désactivé. Vérifiez le compte auprès de Google ou connectez-vous avec un autre.
onboarding-login-failed-timeout = La connexion n'a pas été terminée à temps. Réessayez.
onboarding-login-failed-access-denied = L'accès au compte n'a pas été autorisé. Pour utiliser l'application, autorisez l'accès dans le navigateur.
onboarding-login-failed-offline = Aucune connexion Internet. Vérifiez la connexion et réessayez.
onboarding-login-failed-missing-refresh-token = Google n'a pas accordé d'accès continu au compte. Supprimez l'accès de l'application dans les paramètres de votre compte Google et reconnectez-vous.
onboarding-login-failed-failed = La connexion n'a pas fonctionné. Réessayez.
onboarding-slow-title = La connexion prend-elle trop de temps ?
onboarding-slow-text = Si la page Google s'est fermée ou a affiché une erreur, générez un nouveau lien et réessayez.
onboarding-regenerate-link = Générer un nouveau lien
storage-manage = Gérer le stockage
storage-title = Stockage
storage-quota-title = Utilisation du stockage
storage-quota-summary = { $used } utilisés sur { $total }
storage-quota-unlimited = { $used } utilisés · Stockage illimité
storage-quota-bar = Répartition de l'utilisation du stockage
storage-drive = Fichiers Drive
storage-trash = Corbeille
storage-other = Autres services Google
storage-free = Libre
storage-loading = Chargement…
storage-loading-slow = Cela prend plus de temps que d’habitude…
storage-load-failed = Impossible de charger les données de stockage.
storage-trash-count = { $count ->
    [one] 1 élément
   *[other] { $count } éléments
}
storage-trash-empty = La corbeille est vide.
storage-trash-hint = Éléments de la corbeille de Mon Drive. La corbeille des Drives partagés se gère séparément dans Google Drive sur le Web.
storage-empty-trash = Vider la corbeille
storage-emptying = Vidage de la corbeille…
storage-trash-restore = Restaurer
storage-trash-delete = Supprimer définitivement
storage-trash-restored = Restauré dans Drive
storage-trash-deleted = Supprimé définitivement
storage-trash-emptied = Corbeille vidée
storage-delete-title = Supprimer définitivement ?
storage-delete-body = « { $name } » ({ $size }) sera supprimé pour toujours. Cette action est irréversible.
storage-empty-title = Vider la corbeille ?
storage-empty-body = Tout ce qui est dans la corbeille sera supprimé pour toujours. Cette action est irréversible.
storage-confirm-label = Code de confirmation
storage-confirm-hint = Saisissez le code { $code } pour confirmer.
storage-heavy-title = Fichiers les plus volumineux
storage-heavy-text = Les fichiers les plus volumineux de votre Drive. L'aperçu utilise la miniature de Google et ne télécharge pas le fichier entier.
storage-heavy-load = Afficher les fichiers les plus volumineux
storage-heavy-empty = Aucun fichier à afficher.
storage-heavy-open = Ouvrir dans Drive
storage-preview = Aperçu
storage-preview-loading = Chargement de l'aperçu…
storage-preview-unavailable = Aucun aperçu disponible pour ce fichier.

more-errors = { $count ->
    [0] Liste des erreurs
   *[other] Liste des erreurs ({ $count })
}
more-notification-settings = Préférences de notification
more-shared-drives = Gérer les drives partagés
more-reset = Réinitialiser les préférences
more-preferences = Préférences
more-about = À propos
more-quit = Quitter

reset-title = Réinitialiser les préférences ?
reset-body = Tout ce que vous avez modifié dans les préférences revient aux valeurs par défaut. Les paramètres définis par votre administrateur restent appliqués.
reset-confirm = Réinitialiser
reset-done = Préférences réinitialisées
more-feedback = Envoyer un commentaire
more-diagnostics = Générer des informations de diagnostic
more-verbose-on = Activer la journalisation détaillée
more-verbose-off = Désactiver la journalisation détaillée
more-reset-local = Réinitialiser les données locales
diagnostics-done = Paquet de diagnostic enregistré. Son dossier a été ouvert.
verbose-on-done = Journalisation détaillée activée pendant 24 heures
verbose-off-done = Journalisation détaillée désactivée
reset-local-title = Réinitialiser les données locales ?
reset-local-body = L'application supprime ce qu'elle a stocké sur cet ordinateur concernant le compte { $account } et relit Drive. Les fichiers hors ligne seront de nouveau téléchargés. Vos fichiers dans Drive et dans vos dossiers de l'ordinateur ne changent pas.
reset-local-done = Données locales réinitialisées. Drive est en cours de relecture.

quit-title = Quitter Google Drive ?
quit-body = { $count ->
    [one] 1 élément attend encore d'être synchronisé. Il sera synchronisé à la prochaine ouverture de l'application.
   *[other] { $count } éléments attendent encore d'être synchronisés. Ils seront synchronisés à la prochaine ouverture de l'application.
}

disconnect-title = Déconnecter le compte ?
disconnect-body = Le compte { $account } sera déconnecté de cet ordinateur.
disconnect-offline-warning = Les fichiers hors ligne et le cache de ce compte seront supprimés de cet ordinateur.
disconnect-pending = { $count ->
    [one] 1 fichier n'a pas encore été synchronisé. Que doit-il devenir ?
   *[other] { $count } fichiers n'ont pas encore été synchronisés. Que doivent-ils devenir ?
}
disconnect-finish = Terminer la synchronisation, puis déconnecter
disconnect-move = { $count ->
    [one] Déplacer le fichier non synchronisé vers un dossier
   *[other] Déplacer les { $count } fichiers non synchronisés vers un dossier
}
disconnect-discard = { $count ->
    [one] Supprimer le fichier non synchronisé
   *[other] Supprimer les { $count } fichiers non synchronisés
}
disconnect-discard-sure = Je comprends que ces fichiers seront perdus
lost-found-pick-folder = Choisissez le dossier de destination de Lost and Found
lost-found-moved = { $count ->
    [one] 1 élément déplacé.
   *[other] { $count } éléments déplacés.
}
disconnect-pick-folder = Choisissez le dossier pour les fichiers non synchronisés
disconnect-progress = Déconnexion…
disconnect-finishing = Fin de la synchronisation. Le compte sera déconnecté après le dernier téléversement.
disconnect-done = Compte déconnecté

# Première utilisation
onboarding-steps = Étapes
onboarding-step-setup = Créer l'ID client
onboarding-setup-title = Créez votre ID client dans Google Cloud
onboarding-setup-text = Dans cette version, l'application n'a pas de connexion Google intégrée : vous créez la vôtre, gratuitement. Cela prend environ 10 minutes et ne doit être fait qu'une fois. Suivez les étapes dans l'ordre ; chaque bouton ouvre la bonne page dans votre navigateur. Vous avez déjà un ID client ? Cliquez sur Continuer.
onboarding-setup-open = Ouvrir dans Google Cloud
onboarding-setup-copy = Copier
onboarding-setup-copied = Copié
onboarding-setup-project-title = Créer un projet
onboarding-setup-project-text = Connectez-vous avec le compte Google que vous utiliserez dans l'application. Nommez le projet (par exemple, Drive sous Linux) et cliquez sur Créer. Dans les étapes suivantes, vérifiez en haut de la page que ce projet est bien sélectionné.
onboarding-setup-drive-api-title = Activer l'API Google Drive
onboarding-setup-drive-api-text = Sur la page de l'API Google Drive, cliquez sur Activer. Sans cela, l'application ne peut pas voir vos fichiers.
onboarding-setup-branding-title = Configurer l'écran de consentement
onboarding-setup-branding-text = Cliquez sur Commencer et indiquez le nom de l'application (par exemple, Drive sous Linux) et votre adresse e-mail d'assistance. Dans Audience, choisissez Externe ; saisissez l'adresse e-mail de contact, acceptez la politique et cliquez sur Créer. Ensuite, sur la page Branding : ne téléversez pas de logo (avec un logo, Google exige une vérification longue ; si vous en avez déjà téléversé un, cliquez sur Supprimer). Sous Domaine de l'application, collez la page d'accueil, la politique de confidentialité et les conditions ci-dessous ; sous Domaines autorisés, cliquez sur Ajouter un domaine et collez le domaine. Cliquez sur Enregistrer en bas de la page. Sans ces champs, Google ne vous laissera pas publier l'application (étape 5).
onboarding-setup-field-homepage = Page d'accueil
onboarding-setup-field-privacy = Politique de confidentialité
onboarding-setup-field-terms = Conditions d'utilisation
onboarding-setup-field-domain = Domaine autorisé
onboarding-setup-scopes-title = Choisir les autorisations
onboarding-setup-scopes-text = Dans Accès aux données, cliquez sur Ajouter ou supprimer des champs d'application. En bas du panneau, dans la zone Ajouter manuellement des champs d'application, collez les trois ci-dessous (séparés par des virgules), cliquez sur Ajouter au tableau et vérifiez que les trois sont sélectionnés. Cliquez sur Mettre à jour et, de retour sur la page, sur Enregistrer en bas ; sans Enregistrer, rien n'est conservé. À la fin, email et openid apparaissent sous Champs d'application non sensibles et drive sous Vos champs d'application restreints.
onboarding-setup-audience-title = Publier l'application
onboarding-setup-audience-text = Dans Audience, cliquez sur Publier l'application puis sur Confirmer. Si vous voyez « Pour publier l'application, complétez la configuration sur la page de marque », revenez à l'étape 3 et remplissez les champs Domaine de l'application. Après la publication, Google affiche « Votre application doit être vérifiée » : vous pouvez l'ignorer, l'application fonctionne sans vérification (jusqu'à 100 comptes). Ne la laissez pas « en mode test » : dans ce mode, Google vous déconnecte tous les 7 jours, et seuls les comptes ajoutés sous Utilisateurs de test peuvent se connecter.
onboarding-setup-client-title = Créer les identifiants
onboarding-setup-client-text = Sous Type d'application, choisissez Application de bureau, donnez-lui un nom et cliquez sur Créer. Copiez l'ID client et le secret client et collez-les à l'étape suivante. Conservez-les uniquement dans l'application : ne les envoyez à personne.
onboarding-trouble-title = Problèmes courants
onboarding-trouble-publish-blocked = « Pour publier l'application, complétez la configuration sur la page de marque »
onboarding-trouble-publish-blocked-fix = La page d'accueil, la politique de confidentialité ou le domaine autorisé manque, ou un logo a été téléversé. Renseignez-les et supprimez le logo à l'étape 3, cliquez sur Enregistrer et réessayez de publier.
onboarding-trouble-access-denied = « access_denied »
onboarding-trouble-access-denied-fix = Vous avez cliqué sur Annuler, ou l'application est encore « en mode test » et votre compte ne figure pas dans Utilisateurs de test. Publiez l'application (étape 5) ou ajoutez votre compte dans Audience → Utilisateurs de test et réessayez.
onboarding-trouble-redirect-mismatch = « redirect_uri_mismatch »
onboarding-trouble-redirect-mismatch-fix = Les identifiants ne correspondent pas à une Application de bureau. Créez-en de nouveaux (étape 6).
onboarding-trouble-weekly-logout = La connexion cesse de fonctionner au bout d'une semaine
onboarding-trouble-weekly-logout-fix = L'application est restée « en mode test ». Publiez l'application (étape 5) et reconnectez-vous.
onboarding-trouble-api-disabled = « Google Drive API has not been used in project… »
onboarding-trouble-api-disabled-fix = L'API Drive n'est pas activée dans le projet (étape 2).
onboarding-waiting-unverified = Si vous voyez « Google n'a pas vérifié cette application », cliquez sur Paramètres avancés puis sur Accéder à l'application : l'avertissement apparaît parce que l'application est la vôtre et n'a pas été vérifiée par Google. Vos données circulent uniquement entre cet ordinateur et Google.
onboarding-step-sign-in = Se connecter
onboarding-step-waiting = Connexion dans le navigateur
onboarding-step-intro = Découvrir l'application
onboarding-step-files = Vos fichiers
onboarding-step-offline = Travailler hors ligne
onboarding-step-folders = Dossiers de l'ordinateur
onboarding-folders-title = Synchroniser des dossiers de cet ordinateur
onboarding-folders-text = Les dossiers que vous cochez vont dans « Ordinateurs » dans Google Drive, et les modifications se synchronisent dans les deux sens.
onboarding-folders-none = Aucun des dossiers habituels (Bureau, Documents, Images, Vidéos) n'a été trouvé.
onboarding-folders-later = Vous pourrez choisir d'autres dossiers plus tard, dans Préférences > Mon ordinateur.
onboarding-excluded-title = Sous-dossiers exclus de la synchronisation
onboarding-excluded-text = Si vous ne voulez pas qu'un sous-dossier soit envoyé sur Google Drive, choisissez-le avant de continuer. Il reste intact sur cet ordinateur et n'est pas téléversé.
onboarding-excluded-empty = Aucun sous-dossier exclu.
onboarding-excluded-add = Ajouter un dossier exclu
onboarding-skip = Passer
onboarding-back = Retour
onboarding-continue = Continuer
onboarding-finish = Terminé
onboarding-sign-in-title = Connectez-vous avec votre compte Google
onboarding-sign-in-text = Collez l'ID client et le secret client que vous avez créés à l'étape précédente. Vous ne les avez pas encore ? Cliquez sur Retour et suivez le guide.
onboarding-client-guide = Ouvrir le guide complet sur le site du projet
onboarding-client-id = ID client
onboarding-client-secret = Secret client
onboarding-client-note = Les deux sont conservés dans le trousseau système, avec vos informations de connexion.
onboarding-create-account = Créer un compte Google
onboarding-missing-client = Renseignez l'ID client et le secret client pour continuer.
onboarding-login-failed = La connexion n'a pas fonctionné : { $error }
onboarding-waiting-title = Terminez la connexion dans votre navigateur
onboarding-waiting-text = Votre navigateur a ouvert la page de connexion Google. Connectez-vous et autorisez l'accès ; cette fenêtre passe à la suite d'elle-même. La demande est valable pendant 5 minutes.
onboarding-indexing-title = Lecture de votre Drive pour la première fois
onboarding-indexing-text = La connexion a réussi. L'application lit les fichiers de votre Drive ; s'ils sont nombreux, cela peut prendre quelques minutes. ({ $count } éléments lus jusqu'à présent)
onboarding-waiting-other = Le navigateur ne s'est pas ouvert ou vous voulez en utiliser un autre ? Générez le lien et collez-le où vous voulez.
onboarding-generate-link = Générer le lien
onboarding-link-copied = Lien copié
onboarding-intro-title = Votre Drive, directement sur votre ordinateur
onboarding-intro-stream-title = Les fichiers quand vous en avez besoin
onboarding-intro-stream-text = Tout apparaît dans un dossier, mais seuls les fichiers que vous ouvrez occupent de l'espace.
onboarding-intro-sync-title = Toujours à jour
onboarding-intro-sync-text = Ce que vous modifiez ici arrive dans Drive, et ce qui change dans Drive apparaît ici.
onboarding-intro-offline-title = Hors ligne aussi
onboarding-intro-offline-text = Conservez sur votre ordinateur les fichiers que vous voulez toujours avoir à portée de main.
onboarding-files-title = Voir vos fichiers dans Dolphin
onboarding-files-text = Google Drive est un dossier situé dans { $path }. Ouvrez-le dans Dolphin et utilisez-le comme n'importe quel autre dossier.
onboarding-open-folder = Ouvrir le dossier
onboarding-offline-title = Fichiers disponibles hors ligne
onboarding-offline-text = Pour utiliser un fichier ou un dossier sans Internet, exécutez dans un terminal :
onboarding-offline-command = gdrive-desktop-linux pin <chemin>
onboarding-offline-list = Les éléments hors ligne sont répertoriés sous « Fichiers hors ligne » dans la fenêtre principale.

# Préférences
pref-tab-computer = Mon ordinateur
pref-tab-drive = Google Drive
pref-tab-settings = Paramètres
pref-computer-empty = Aucun dossier de cet ordinateur n'est sauvegardé sur Google Drive.
pref-suggested-folders = Suggestions : vos dossiers qui ne sont pas encore synchronisés
pref-suggested-add = Ajouter
pref-add-folder = Ajouter un dossier
pref-computer-text = Les dossiers que vous choisissez ici vont dans « Ordinateurs » dans Google Drive, et les modifications se synchronisent dans les deux sens.
pref-excluded-folders = Dossiers exclus
pref-excluded-folders-text = Choisissez des sous-dossiers de vos dossiers synchronisés qui ne doivent pas être téléversés sur Google Drive. Si un dossier exclu se trouve déjà dans Drive, il sera déplacé dans la corbeille de Drive.
pref-add-excluded-folder = Ajouter un dossier exclu
pref-excluded-empty = Aucun dossier exclu.
pref-excluded-remove = Retirer
pref-excluded-added = « { $name } » ajouté aux dossiers exclus
pref-excluded-removed = « { $name } » retiré des dossiers exclus
pref-ignore-rules = Règles d'exclusion
pref-ignore-rules-text = Des motifs comme dans .gitignore, un par ligne, pour empêcher la synchronisation de fichiers et dossiers sans rien supprimer d'aucun côté. Les éléments ignorés ne sont jamais envoyés, téléchargés ni supprimés.
pref-ignore-rules-hint = `*` et `?` correspondent à l'intérieur d'un nom ; `**` traverse les dossiers ; un `/` final s'applique aux dossiers ; `!` réinclut ; `#` commence un commentaire.
pref-ignore-preset = Ajouter les dossiers générés courants
pref-devices = Appareils USB et cartes mémoire
pref-ask-devices = Demander s'il faut sauvegarder les appareils lorsqu'ils sont connectés
pref-devices-empty = Aucun appareil connecté.
pref-device-always = Sauvegardé à chaque connexion
pref-device-ignored = Ignoré
pref-device-busy = Sauvegarde…
pref-device-backup = Sauvegarder
pref-device-ignore = Ignorer cet appareil
pref-device-forget = Retirer
device-backup-title = Sauvegarder « { $name } » ?
device-backup-text = Les fichiers de l'appareil vont dans « Ordinateurs » dans Google Drive. Rien n'est supprimé de l'appareil.
device-backup-remember = Sauvegarder à chaque connexion de cet appareil
device-backup-started = Sauvegarde de « { $name } »
folder-open = Ouvrir le dossier
folder-relocate = Choisir un nouvel emplacement
folder-stop = Arrêter la synchronisation
folder-stop-title = Arrêter la synchronisation de « { $name } » ?
folder-stop-body = Les fichiers restent sur cet ordinateur et dans Google Drive ; seules les modifications cessent d'être synchronisées.
folder-stopped = Le dossier « { $name } » n'est plus synchronisé.
folder-state-stopped-missing = Arrêté : le dossier est introuvable.
folder-state-stopped-no-permission = Arrêté : aucune autorisation pour lire le dossier.
folder-state-stopped-moved = Arrêté : le dossier a été déplacé.
folder-state-paused = En pause : ne se synchronise plus jusqu'à la reprise.
folder-state-confirm-deletes = { $count ->
    [one] En attente de votre confirmation pour déplacer 1 élément dans la corbeille.
   *[other] En attente de votre confirmation pour déplacer { $count } éléments dans la corbeille.
}
folder-confirm-deletes = Déplacer dans la corbeille
folder-confirm-keep = Conserver dans Drive
folder-confirm-pause = Mettre en pause
folder-config-title = Ajouter un dossier
folder-config-account = Compte
folder-config-summary = { $files ->
    [one] 1 fichier, { $size }
   *[other] { $files } fichiers, { $size }
}
folder-config-sync = Synchroniser avec Google Drive
folder-config-merge = Fusionner avec le dossier du même nom déjà dans « Ordinateurs »
folder-config-destination = Dossier Drive
folder-config-computers = Ordinateurs (sauvegarde)
folder-config-pick-destination = Choisir un autre dossier dans Drive
folder-config-destination-none = Aucun dossier choisi
folder-config-network = Dossier réseau (NAS) : comparé toutes les 6 heures, sans surveillance des modifications en temps réel.
folder-config-selected = Dossier choisi : { $path }
folder-config-use-destination = Utiliser ce dossier
folder-config-direction = Sens de la synchronisation
direction-two-way = Dans les deux sens
direction-upload-only = Téléverser uniquement (sauvegarde)
direction-download-only = Télécharger uniquement
folder-direction-changed = « { $name } » : sens modifié en { $direction }
folder-delete-policy = Lors d'une suppression sur l'ordinateur
delete-policy-trash = Déplacer vers la corbeille Drive
delete-policy-keep = Conserver dans Drive
folder-delete-policy-changed = « { $name } » : { $policy }
folder-pause = Mettre la synchronisation en pause
folder-resume = Reprendre la synchronisation
folder-paused = Le dossier « { $name } » est en pause.
folder-resumed = Le dossier « { $name } » se synchronise de nouveau.
folder-config-done = Terminé
folder-added = Le dossier « { $name } » est en cours de synchronisation.
folder-refused-missing = Le dossier n'existe pas.
folder-refused-unreadable = Le dossier n'a pas pu être lu.
folder-refused-nested = Ce dossier se trouve déjà dans un dossier synchronisé ou dans le dossier Google Drive.
folder-refused-contains = Ce dossier contient un dossier synchronisé ou le dossier Google Drive.
folder-refused-network = Les dossiers réseau ne peuvent pas être synchronisés.
folder-refused-folders-disabled = Votre administrateur a désactivé la synchronisation des dossiers de cet ordinateur.
folder-refused-devices-disabled = Votre administrateur a désactivé la sauvegarde des appareils.
folder-refused-mirror-disabled = Votre administrateur a désactivé la mise en miroir de Mon Drive.
folder-refused-mirror-pending = Des fichiers du miroir sont encore en cours de téléversement. Réessayez lorsqu'ils seront terminés.
folder-refused-moving = Ce dossier est encore en cours de déplacement. Réessayez dans un instant.
folder-refused-remote-missing = Le dossier Drive est introuvable.
folder-refused-remote-not-folder = L'élément choisi dans Drive n'est pas un dossier.
folder-refused-remote-root = Choisissez un dossier dans Mon Drive, pas Mon Drive lui-même.
folder-refused-remote-read-only = Ce dossier Drive est en lecture seule ; choisissez Télécharger uniquement.
folder-refused-remote-paired = Ce dossier Drive est déjà synchronisé avec un autre dossier sur cet ordinateur.
pref-mirror-name = Mon Drive
mirror-config-title = Miroir des fichiers
mirror-config-text = Une copie de tout Mon Drive reste dans ce dossier sur votre ordinateur, disponible même sans Internet. Les drives partagés restent dans le dossier Google Drive.
mirror-config-folder = Dossier Mon Drive
mirror-config-pick = Choisir un dossier
mirror-config-summary = { $size } seront téléchargés ; { $free } libres sur le disque.
mirror-no-space = Il n'y a pas assez d'espace.
mirror-config-pending = { $count ->
    [one] 1 élément n'a pas encore été téléversé et continue son téléversement.
   *[other] { $count } éléments n'ont pas encore été téléversés et continuent leur téléversement.
}
mirror-config-done = Miroir
mirror-on = Mon Drive est en cours de mise en miroir sur cet ordinateur.
stream-config-title = Diffusion des fichiers
stream-config-text = Les fichiers retournent dans le cloud et le dossier { $path } cesse d'être synchronisé.
stream-config-remove = Déplacer l'ancien dossier dans la corbeille
stream-config-done = Diffusion
stream-on = Les fichiers de Mon Drive sont de retour dans le cloud.
pref-drive-mode = Comment Mon Drive est présent sur cet ordinateur
pref-stream = Diffuser les fichiers
pref-stream-text = Les fichiers restent dans le cloud et sont téléchargés lorsque vous les ouvrez. Utilise peu d'espace disque.
pref-mirror = Miroir des fichiers
pref-mirror-text = Une copie de tout reste sur cet ordinateur et une autre dans le cloud.
pref-drive-folder = Dossier Google Drive
pref-open-folder = Ouvrir le dossier
pref-shared-drives = Gérer les drives partagés
pref-section-location = Emplacement de vos fichiers
pref-mount = Emplacement de la diffusion
pref-sidebar = Afficher dans les Emplacements du gestionnaire de fichiers
pref-section-cache = Cache
pref-cache-path = Dossier du cache
pref-change = Modifier
pref-reset = Réinitialiser
pref-pick-folder = Choisir le dossier
pref-default = Par défaut
pref-cache-limit = Limite du cache (Go)
pref-cache-limit-hint = Vide : l'application décide. De 1 à { $max } Go.
pref-cache-storage = Voir le stockage du cache
pref-section-docs = Google Docs
pref-docs-conversion = Conversion des Google Docs
pref-docs-off = Désactivée (ouvrir les Google Docs dans le navigateur)
pref-docs-office = Microsoft Office (.docx, .xlsx, .pptx)
pref-docs-opendocument = OpenDocument (.odt, .ods, .odp)
pref-docs-hint = Dans les dossiers synchronisés, les Google Docs, Sheets et Slides sont enregistrés comme fichiers modifiables ; les modifications locales sont reconverties aux formats Google. Changer de format envoie les copies intactes à la corbeille locale et transforme les copies modifiées en fichiers séparés.
pref-section-system = Système
pref-autostart = Démarrer l'application à l'ouverture de session
pref-metered = Mettre la synchronisation en pause sur les connexions limitées
pref-theme = Thème
pref-theme-system = Système
pref-theme-light = Clair
pref-language = Langue
pref-language-auto = Automatique (langue du système)
pref-section-network = Réseau
pref-proxy = Proxy
pref-proxy-auto = Détecter automatiquement (à partir du système)
pref-proxy-direct = Connexion directe
pref-proxy-manual = Manuel
pref-proxy-server = Adresse du proxy
pref-bandwidth-rx = Limiter le téléchargement (Ko/s)
pref-bandwidth-tx = Limiter le téléversement (Ko/s)
pref-section-lan = Réseau local
pref-lan-download = Télécharger des fichiers depuis d'autres ordinateurs de ce réseau local
pref-lan-sharing = Partager mes fichiers en cache avec d'autres ordinateurs de ce réseau local
pref-lan-text = Seuls les ordinateurs connectés au même compte sur ce réseau peuvent se connecter ; les transferts sont authentifiés et chiffrés.
lan-peers = { $count ->
    [one] 1 ordinateur connecté
   *[other] { $count } ordinateurs connectés
}
lan-peers-none = Aucun ordinateur connecté pour le moment.
lan-downloaded = Téléchargé depuis d'autres ordinateurs : { $size }
lan-served = Partagé avec d'autres ordinateurs : { $size }
lan-refresh = Actualiser
lan-regenerate = Régénérer la clé
lan-regenerate-title = Régénérer la clé du réseau local ?
lan-regenerate-text = Une nouvelle clé sera créée pour les comptes connectés. Les autres ordinateurs la recevront automatiquement dans moins d'une minute ; d'ici là, ils ne pourront pas télécharger de fichiers entre eux.
lan-regenerated = Clé du réseau local régénérée
pref-section-other = Autres
pref-hotkey = Raccourci de recherche
pref-hotkey-hint = Cliquez sur le champ et appuyez sur la combinaison de touches.
pref-error-reports = Envoyer automatiquement les rapports d'erreur
pref-error-reports-hint = Après un plantage, l'application propose d'ouvrir le rapport, déjà rempli, dans votre navigateur, sans jetons ni adresses e-mail ; vous l'envoyez vous-même.
pref-account = Compte
pref-managed = Géré par votre administrateur
pref-pending = Modifications en attente
pref-save = Enregistrer
pref-restart-needed = Certaines modifications ne prennent effet qu'après le redémarrage de l'application.
pref-restart-now = Redémarrer maintenant
pref-saved = Préférences enregistrées
pref-invalid-cache = Utilisez un nombre entier compris entre 1 et { $max }.
pref-invalid-bandwidth = Utilisez un nombre entier supérieur à zéro.
pref-invalid-proxy = Utilisez une adresse comme http://server:port (http, https, socks5 ou socks5h).

# Préférences de notification
notification-settings-title = Préférences de notification
notification-settings-text = Choisissez les avis que l'application affiche. Les erreurs graves et les avis liés au compte s'affichent toujours.
notification-settings-empty = Aucun avis ne peut être désactivé.

# Recherche rapide
search-recent = Récents
search-none = Aucun élément ne correspond à « { $query } ».
search-failed = La recherche n'a pas fonctionné : { $error }

# Liste des erreurs
errors-title = Erreurs de synchronisation
errors-empty = Aucune erreur de synchronisation.
errors-other-account = { $count ->
    [one] Il y a 1 erreur dans { $email }
   *[other] Il y a { $count } erreurs dans { $email }
}
errors-switch-account = Changer de compte
errors-done = Terminé
errors-count = { $count ->
    [one] 1 élément
   *[other] { $count } éléments
}
error-category-held = Fichiers retenus en raison d'une activité suspecte
error-category-held-text = Ils seront téléversés lorsque vous reprendrez la synchronisation ou reconnaîtrez l'activité.
error-category-quota = Stockage plein
error-category-quota-text = Libérez de l'espace dans Google Drive ou obtenez plus de stockage : les téléversements reprendront ensuite.
error-category-upload-limit = Limite quotidienne de téléversement atteinte
error-category-upload-limit-text = Google Drive accepte jusqu'à 750 Go de téléversements par jour. Les téléversements reprendront demain.
error-category-download-limit = Limite de téléchargement atteinte
error-category-download-limit-text = Le fichier a été téléchargé trop de fois en peu de temps. Google Drive l'autorise de nouveau sous 24 heures ; demandez une copie au propriétaire si vous en avez besoin plus tôt.
error-category-folder-too-deep = Dossier trop imbriqué
error-category-folder-too-deep-text = Google Drive autorise jusqu'à 100 niveaux de dossiers. Déplacez l'élément vers un dossier moins imbriqué.
error-category-shared-drive-full = Dossier ou drive partagé plein
error-category-shared-drive-full-text = Un dossier Google Drive peut contenir jusqu'à 500 000 éléments. Déplacez ou supprimez des éléments de ce dossier, ou utilisez un autre dossier.
error-category-no-permission = Aucune autorisation de modification
error-category-no-permission-text = Votre version a été conservée dans Lost and Found.
error-category-local-no-permission = Aucune autorisation de lecture sur cet ordinateur
error-category-local-no-permission-text = L'application n'a pas pu lire ces fichiers ; ils restent dans le dossier. Autorisez la lecture et réessayez.
error-category-too-large = Fichier trop volumineux
error-category-too-large-text = Le fichier dépasse la taille acceptée par Google Drive.
error-category-cloud-missing = L'élément n'existe plus dans Google Drive
error-category-cloud-missing-text = Il a été supprimé ou n'est plus partagé avec vous.
error-category-local-missing = Le fichier n'existe plus sur cet ordinateur
error-category-local-missing-text = Il a été supprimé ou déplacé avant d'être téléversé.
error-category-lost-and-found = Conservé dans Lost and Found
error-category-lost-and-found-text = Versions locales qui n'ont pas pu être téléversées, conservées pour que vous puissiez les examiner.
error-category-unknown = Autres erreurs
error-category-unknown-text = Réessayez ; si le problème persiste, consultez l'erreur technique de chaque élément.

# Fichiers hors ligne
offline-title = Fichiers hors ligne
offline-usage = Utilisation du disque
offline-usage-offline = Hors ligne
offline-usage-cache = Cache
offline-usage-free = Libre
offline-state-on = Disponible hors ligne
offline-state-mixed = Contenu partiellement hors ligne
offline-remove = Retirer l'accès hors ligne
offline-removed = Accès hors ligne retiré
offline-folder-empty = Rien dans ce dossier n'est disponible hors ligne.
offline-clear-cache = Vider le cache
offline-cache-cleared = { $size } libérés
offline-clear-offline = Effacer les fichiers hors ligne
offline-clear-title = Effacer les fichiers hors ligne ?
offline-clear-body = Ils ne seront plus disponibles sans Internet et seront retirés de cet ordinateur. Rien n'est supprimé de Google Drive.
offline-clear-confirm = Effacer
offline-cleared = Fichiers hors ligne retirés de cet ordinateur
offline-cache-settings = Paramètres du cache
offline-refresh = Actualiser

uninstall-open = Désinstaller…
uninstall-title = Désinstaller Google Drive ?
uninstall-body = Les programmes sont supprimés de cet ordinateur et le dossier Drive n'apparaît plus. Vos fichiers dans Google Drive, dans le cloud, ne sont pas touchés.
uninstall-purge = Supprimer aussi les données sur cet ordinateur
uninstall-purge-hint = Le compte connecté, le cache, les fichiers hors ligne, les miniatures et les préférences. Les copies conservées dans Lost and Found restent.
uninstall-confirm = Désinstaller
uninstall-progress = Désinstallation… Si l'application provient d'un paquet, le système demande le mot de passe administrateur.
uninstall-waiting = Fin des téléversements en attente avant la déconnexion…
uninstall-done = Google Drive désinstallé
uninstall-done-body = Les programmes ont été supprimés de cet ordinateur.

share-missing = Ouvrez cette fenêtre depuis le menu Google Drive de votre gestionnaire de fichiers.
share-title = Partager « { $name } »
share-cannot = Vous pouvez uniquement voir qui a accès : modifier le partage nécessite l'autorisation de modification.
share-add = Ajouter des personnes
share-add-placeholder = Ajouter des personnes par e-mail
share-role = Rôle
share-role-of = Rôle de { $name }
share-role-reader = Lecteur
share-role-commenter = Commentateur
share-role-writer = Éditeur
share-role-owner = Propriétaire
share-role-remove = Retirer l'accès
share-notify = Prévenir les personnes par e-mail
share-message = Message (facultatif)
share-send = Envoyer
share-invalid = Vérifiez ces adresses e-mail : { $emails }
share-added = { $count ->
    [one] Accès accordé à 1 personne
   *[other] Accès accordé à { $count } personnes
}
share-removed = Accès retiré
share-people = Personnes ayant accès
share-general = Accès général
share-general-role = Rôle de toute personne disposant du lien
share-general-restricted = Restreint
share-general-restricted-text = Seules les personnes ayant accès peuvent ouvrir le lien.
share-general-domain = { $domain }
share-general-domain-text = Toute personne chez { $domain } disposant du lien peut l'ouvrir.
share-general-anyone = Toute personne disposant du lien
share-general-anyone-text = Toute personne sur Internet disposant du lien peut l'ouvrir.
share-copy-link = Copier le lien
share-done = Terminé

versions-missing = Ouvrez cette fenêtre depuis le menu Google Drive de votre gestionnaire de fichiers.
versions-title = Versions de « { $name } »
versions-text = Les versions plus anciennes peuvent être supprimées après 30 jours ou 100 versions, sauf celles conservées pour toujours.
versions-none = Ce fichier n'a aucune version antérieure.
versions-failed = Impossible d'obtenir les versions.
versions-retry = Réessayer
versions-current = Actuelle
versions-kept = Conservée pour toujours
versions-actions = Actions sur la version
versions-download = Télécharger
versions-downloaded = Enregistré dans { $path }
versions-restore = Restaurer
versions-restore-title = Restaurer cette version ?
versions-restore-body = Le fichier revient au contenu qu'il avait le { $date }. La version actuelle reste dans la liste.
versions-restored = Version restaurée ; elle sera téléversée en tant que nouvelle version
versions-keep = Conserver pour toujours
versions-unkeep = Ne plus conserver pour toujours
versions-kept-done = Cette version sera conservée pour toujours
versions-unkept-done = Cette version pourra être supprimée au fil du temps

shared-drives-title = Drives partagés
shared-drives-text = Choisissez les drives partagés qui apparaissent dans le dossier « Drives partagés » sur cet ordinateur. Ceux que vous désactivez disparaissent du dossier et cessent d'être synchronisés.
shared-drives-account = Compte
shared-drives-empty = Ce compte n'a aucun drive partagé.
shared-drives-new = Nouveau drive partagé
shared-drives-name = Nom du drive partagé
shared-drives-create = Créer
shared-drives-created = Drive partagé « { $name } » créé
shared-drives-saved = Modifications enregistrées

feedback-title = Envoyer un commentaire
feedback-intro = Dites-nous ce qui s'est passé ou ce qui pourrait être amélioré. Le texte s'ouvre dans le navigateur sous forme de ticket GitHub du projet, afin que vous puissiez le relire avant de l'envoyer.
feedback-kind = Type
feedback-kind-problem = Problème
feedback-kind-idea = Suggestion
feedback-text = Description
feedback-placeholder = Décrivez le problème ou la suggestion
feedback-include-diagnostics = Inclure les informations de diagnostic
feedback-public = Les tickets GitHub sont publics : n'écrivez pas de mots de passe ni de données personnelles.
feedback-send = Envoyer
feedback-attach = Veuillez joindre le fichier { $file } à ce ticket. Il vient d'être enregistré et son dossier a été ouvert ; vous pouvez l'ouvrir pour vérifier son contenu avant de le joindre.
feedback-cut = Le texte était trop long et a été tronqué. Terminez la description dans le navigateur.
onboarding-step-summary = Récapitulatif
onboarding-summary-title = Tout est prêt pour la synchronisation
onboarding-summary-text = Vérifiez vos choix. Pour modifier les dossiers, utilisez Retour ; tout le reste se trouve dans les Préférences.
onboarding-summary-account = Compte
onboarding-summary-mode = Mon Drive
onboarding-summary-stream = Diffusion (les fichiers restent dans le cloud)
onboarding-summary-mirror = Miroir (une copie reste sur cet ordinateur)
onboarding-summary-mount = Dossier Google Drive
onboarding-summary-folders = Dossiers de l'ordinateur
onboarding-summary-no-folders = Aucun
onboarding-summary-excluded = Sous-dossiers exclus
onboarding-summary-no-excluded = Aucun
onboarding-take-tour = Faire la visite guidée
tour-status-title = État de la synchronisation
tour-status-text = Voyez si tout est synchronisé et ce qu'il reste à téléverser, et mettez la synchronisation en pause ou reprenez-la.
tour-search-title = Recherche
tour-search-text = Trouvez des fichiers Drive par nom ou par contenu.
tour-nav-title = Activité et dossiers
tour-nav-text = L'activité, les dossiers connectés, les fichiers hors ligne, les éléments partagés et les notifications se trouvent ici.
tour-account-title = Votre compte
tour-account-text = Consultez votre stockage, changez de compte ou ajoutez-en un autre.
tour-more-title = Plus d'options
tour-more-text = Les préférences, les commentaires et tout le reste de ce que propose l'application.
tour-next = Suivant
tour-done = Terminé
pref-take-tour = Faire la visite guidée de la fenêtre principale
