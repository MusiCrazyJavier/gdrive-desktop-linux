# Dossiers virtuels du point de montage
folder-my-drive = Mon Drive
folder-shared-drives = Drives partagés
folder-trash = .Corbeille Drive
folder-lost-found = .Lost and Found
folder-canceled-uploads = .Téléversements annulés
folder-shortcut-targets = .shortcut-targets-by-id

# Point de montage
conflict-word = conflit
computers-folder = Ordinateurs
mount-moved = Le dossier Drive a été ouvert dans { $path }

# Page affichée dans le navigateur à la fin de la connexion
login-page-title = Google Drive pour Linux
login-success = Tout est prêt ! Vous pouvez fermer cette fenêtre et revenir à l'application.
login-failure = La connexion a échoué. Fermez cette fenêtre et réessayez dans l'application.

# Notifications
notify-title = Google Drive
notify-account = Compte : { $email }
notify-lost-found-title = Modification enregistrée dans Lost and Found
notify-lost-found-body = Votre version de { $name } n'a pas été téléversée car { $reason }. Elle a été enregistrée dans Lost and Found.
notify-lost-found-move = Tout déplacer vers…
notify-lost-found-action = Voir les fichiers
notify-folder-action = Voir les dossiers
notify-folder-missing-title = Un dossier synchronisé est introuvable
notify-folder-missing-body = Le dossier « { $name } » est introuvable et a cessé d'être synchronisé. S'il a été déplacé, choisissez son nouvel emplacement dans les Préférences.
notify-folder-no-permission-title = Aucune autorisation pour lire un dossier
notify-folder-no-permission-body = Le dossier « { $name } » a cessé d'être synchronisé car l'application ne peut pas le lire.
notify-folder-moved-title = Un dossier synchronisé a été déplacé
notify-folder-moved-body = Le dossier « { $name } » a été déplacé et a cessé d'être synchronisé. Choisissez son nouvel emplacement dans les Préférences.
notify-folder-mass-delete-title = Beaucoup de fichiers supprimés d'un coup
notify-folder-mass-delete-body = { $count } éléments de « { $name } » iraient à la corbeille. Rien n'a été supprimé : confirmez dans les Préférences s'il s'agissait d'une action intentionnelle.
notify-device-ask-title = Sauvegarder cet appareil ?
notify-device-ask-body = « { $name } » a été connecté. Voulez-vous sauvegarder ses fichiers sur Google Drive ?
notify-device-always = Toujours sauvegarder
notify-device-ignore = Ignorer cet appareil
notify-device-ask-action = Sauvegarder
notify-device-done-title = Sauvegarde terminée
notify-device-done-body = La sauvegarde de « { $name } » est terminée. Vous pouvez retirer l'appareil en toute sécurité.
notify-crash-title = L'application s'est fermée de manière inattendue
notify-crash-body = Envoyer le rapport aide à corriger le problème. Il ne contient ni vos fichiers ni vos identifiants de connexion, et vous pouvez relire le texte avant de l'envoyer.
notify-crash-action = Envoyer le rapport
notify-device-error-title = Échec de la sauvegarde
notify-device-error-body = La sauvegarde de « { $name } » n'a pas abouti : { $error }
notify-device-unreadable = l'appareil n'a pas pu être lu
reason-remote-changed = le fichier a été modifié dans le cloud
reason-remote-deleted = le fichier a été supprimé dans le cloud
reason-no-permission = vous n'avez plus l'autorisation de le modifier
notify-offline-title = Aucune connexion
notify-offline-body = Google Drive se synchronisera de nouveau une fois la connexion rétablie. Les fichiers disponibles hors ligne s'ouvrent toujours.
notify-signed-out-title = Reconnectez-vous au compte
notify-signed-out-body = Google n'accepte plus l'accès pour ce compte. Les fichiers déjà présents sur cet ordinateur s'ouvrent toujours, et tout ce que vous enregistrez sera téléversé après votre reconnexion.
notify-signed-out-action = Se connecter
notify-disk-low-title = Disque presque plein
notify-disk-low-body = Il reste { $free } Mo. Google Drive a libéré ce qu'il a pu du cache.
notify-quota-title = Le stockage Google est plein
notify-quota-body = Les nouveaux fichiers et modifications ne seront pas téléversés tant que vous n'aurez pas libéré d'espace sur votre compte.
notify-upload-failed-title = Échec du téléversement
notify-upload-failed-body = { $name } : { $error }
notify-shortcut-title = Raccourci créé
notify-shortcut-body = Les Google Docs ne peuvent pas être copiés ; le raccourci { $name } a donc été créé à la place.
notify-paused-title = La synchronisation est en pause
notify-paused-body = { $name } a été enregistré sur cet ordinateur et sera téléversé lorsque vous reprendrez la synchronisation.
notify-mute = Ne plus afficher
notify-paused-action = Reprendre
notify-canceled-title = Téléversement annulé
notify-canceled-body = Votre version de { $name } est conservée dans Téléversements annulés.
notify-canceled-action = Voir les fichiers
notify-moved-shared-title = Fichier déplacé vers un drive partagé
notify-moved-shared-body = { $name } appartient désormais au drive partagé : les personnes qui peuvent voir le fichier sont désormais celles qui ont accès à ce drive.
notify-moved-out-title = Fichier déplacé hors d'un drive partagé
notify-moved-out-body = { $name } a quitté le drive partagé : les personnes qui y avaient accès uniquement par le biais du drive ne peuvent plus le voir.
notify-folder-move-title = Impossible de déplacer le dossier
notify-folder-move-body = Google n'autorise pas le déplacement du dossier { $name } entre Mon Drive et un drive partagé depuis ici. Faites-le dans Google Drive sur le Web.
notify-move-failed-title = Le déplacement n'a pas été accepté
notify-move-failed-body = Google Drive n'a pas accepté le déplacement ou le renommage de « { $name } ». L'élément est revenu à son emplacement d'origine.
notify-moved-folder-title = Fichier déplacé vers le dossier de quelqu'un d'autre
notify-moved-folder-body = { $name } se trouve désormais dans « { $folder } », qui appartient à quelqu'un d'autre : toute personne ayant accès à ce dossier peut maintenant voir le fichier.
notify-busy-drive-title = Beaucoup d'activité dans un drive partagé
notify-busy-drive-body = Le drive partagé « { $name } » a connu de nombreux changements en même temps. Sa synchronisation peut prendre un certain temps.
notify-kind-moved-out-of-shared-drive = Fichiers déplacés hors d'un drive partagé
notify-kind-moved-to-shared-folder = Fichiers déplacés vers les dossiers d'autres personnes
notify-kind-busy-shared-drive = Beaucoup d'activité dans un drive partagé
notify-kind-moved-to-shared-drive = Fichiers déplacés vers un drive partagé
notify-kind-copied-as-shortcut = Google Docs copiés sous forme de raccourcis
notify-kind-mount-moved = Dossier Drive ouvert ailleurs
notify-kind-resume-syncing = Fichiers enregistrés pendant la pause de la synchronisation
notify-kind-offline = Aucune connexion Internet
notify-no-permission-title = Action refusée dans Drive
notify-no-permission-body = Vous n'avez pas l'autorisation de { $action } « { $name } ».
no-permission-create = créer
no-permission-move = déplacer
no-permission-rename = renommer
no-permission-delete = supprimer
notify-quota-almost-title = Stockage presque plein
notify-quota-almost-body = Le compte utilise { $percent } % de son stockage. Lorsqu'il sera plein, les nouveaux fichiers et modifications ne seront plus téléversés.
notify-uploads-stuck-title = Téléversements bloqués
notify-uploads-stuck-body = { $count ->
    [1] Un fichier attend d'être téléversé depuis plus de 3 jours. Consultez l'activité pour plus de détails.
   *[other] { $count } fichiers attendent d'être téléversés depuis plus de 3 jours. Consultez l'activité pour plus de détails.
}
notify-local-disk-full-title = Disque de l'ordinateur plein
notify-local-disk-full-body = Il n'y a plus de place sur le disque pour enregistrer les fichiers Drive. Libérez de l'espace pour continuer à enregistrer.
notify-account-disabled-title = Compte bloqué pour Drive
notify-account-disabled-body = La personne qui gère ce compte a bloqué l'accès à Drive. Rien ne sera synchronisé tant que l'accès ne sera pas rétabli ; contactez votre administrateur.
notify-items-trashed-title = Éléments déplacés dans la corbeille
notify-items-trashed-body = { $count ->
    [1] Un élément a quitté Drive et est allé dans la corbeille de l'ordinateur.
   *[other] { $count } éléments ont quitté Drive et sont allés dans la corbeille de l'ordinateur.
}
notify-kind-quota-almost-full = Stockage presque plein
notify-kind-uploads-stuck = Téléversements bloqués depuis des jours
notify-kind-items-trashed = Éléments de dossiers de l'ordinateur déplacés dans la corbeille
notify-kind-no-permission = Actions refusées faute d'autorisation
notify-new-version-title = Nouvelle version disponible
notify-new-version-body = La version { $version } de l'application est disponible.
notify-new-version-action = Voir les nouveautés
notify-update-now = Mettre à jour maintenant
notify-update-later = Plus tard
notify-update-progress-title = Mise à jour vers la version { $version }
notify-update-downloading = Téléchargement et vérification de la nouvelle version…
notify-update-password = Saisissez le mot de passe de l'ordinateur pour installer.
notify-update-installing = Installation…
notify-update-failed-title = Impossible de mettre à jour
notify-update-failed-network = Impossible de télécharger la nouvelle version. Vérifiez la connexion Internet ; l'application la proposera de nouveau plus tard.
notify-update-failed-verify = La version téléchargée n'a pas réussi la vérification de sécurité et n'a pas été installée.
notify-update-failed-install = L'installation n'a pas abouti. Rien n'a changé ; vous pouvez réessayer ou installer depuis la page de publication.
notify-updated-title = Mis à jour vers la version { $version }
notify-updated-body = Découvrez ce qui a changé dans cette version.
notify-items-recovered-title = Éléments récupérés
notify-items-recovered-body = { $count ->
    [1] Les données de l'application pour ce compte étaient endommagées. Une modification qui n'avait pas encore été téléversée a été enregistrée dans Lost and Found ; déplacez-la à nouveau si vous la voulez.
   *[other] Les données de l'application pour ce compte étaient endommagées. { $count } modifications qui n'avaient pas encore été téléversées ont été enregistrées dans Lost and Found ; déplacez-les à nouveau si vous les voulez.
}
notify-suspicious-title = Activité suspecte dans vos fichiers
notify-suspicious-body = De nombreux fichiers ont été modifiés d'une manière qui évoque un virus en train de les chiffrer. Les téléversements pour ce compte sont en pause ; les versions précédentes restent dans Drive.
notify-suspicious-action = Examiner
notify-suspicious-recognize = Je reconnais cette activité
notify-suspicious-allow = Autoriser la synchronisation

# Connexion et déconnexion
login-rejected = Le compte { $email } n'est pas autorisé sur cet ordinateur.
shared-drives-pending = Un drive que vous avez désactivé contient des fichiers qui n'ont pas encore été téléversés. Attendez la fin des téléversements (ou laissez le drive activé) et enregistrez de nouveau.
logout-pending = Il y a { $count } éléments qui ne sont pas encore dans Drive (téléversements en attente ou copies dans Lost and Found). Choisissez de terminer les téléversements, de déplacer les fichiers vers un dossier ou de les abandonner ; Lost and Found n'est jamais supprimé.
reset-local-offline = Aucune connexion à Google Drive. Les données locales ne peuvent être réinitialisées que lorsque l'ordinateur est en ligne.
lost-found-moved-partly = { $count ->
    [1] Un élément a été déplacé ; le reste se trouve toujours dans Lost and Found.
   *[other] { $count } éléments ont été déplacés ; le reste se trouve toujours dans Lost and Found.
}
not-logged-in = Aucun compte n'est connecté.
uninstall-signed-in = Déconnectez le compte avant de supprimer les données sur cet ordinateur : la déconnexion détermine ce qu'il advient des téléversements en attente.
path-not-in-drive = { $path } ne se trouve pas dans Mon Drive ni dans un drive partagé.

# CLI provisoire
cli-client-id = ID client :
cli-client-secret = Secret client :
cli-client-guide = Pour créer votre propre ID client, suivez docs/guia-client-id.md.
cli-open-url = Ouvrez cette adresse dans votre navigateur pour vous connecter :
cli-login-ok = Compte connecté : { $email }
cli-login-failed = Impossible de se connecter : { $error }
cli-service-gone = Le service a fermé la connexion.
cli-uninstall-confirm = Désinstaller Google Drive de cet ordinateur ? [o/N]
cli-uninstall-unknown = Impossible de déterminer comment l'application a été installée (ni par un paquet ni par install.sh) : lancez la désinstallation depuis le programme installé.
cli-uninstall-cancelled = Désinstallation annulée : le mot de passe administrateur n'a pas été confirmé.
cli-uninstall-failed = La suppression du paquet a échoué ({ $error }).
cli-uninstall-no-service = Avertissement : le service n'a pas répondu, le dossier, l'entrée de démarrage automatique et les données ont donc peut-être été laissés. { $error }
cli-uninstall-done = Google Drive a été désinstallé.
cli-no-service = Le service Google Drive n'est pas en cours d'exécution ({ $error }).
cli-status-account = Compte : { $account }
cli-status-mount = Dossier : { $path }
cli-status-pending = Téléversements en attente : { $count }
cli-status-paused = Synchronisation en pause
cli-status-offline = Aucune connexion
cli-status-last-sync = Dernière synchronisation : { $when }
cli-status-errors = Échecs : { $count }
cli-status-indexing = Lecture de votre Drive pour la première fois… ({ $count } éléments lus)
cli-not-pointer = { $path } n'est pas un pointeur Google Docs.
cli-menu-link = Lien de l'élément (copiez-le d'ici : aucun programme de presse-papiers n'est disponible)
cli-menu-failed = Impossible de faire cela
notify-cache-moving-title = Déplacement du cache
notify-cache-moving-body = Les fichiers téléchargés sont en cours de déplacement vers { $path } ({ $percent } %). Drive s'ouvrira une fois l'opération terminée.
notify-cache-moved-title = Cache déplacé
notify-cache-moved-body = Les fichiers téléchargés se trouvent maintenant dans { $path }.
notify-link-copied-title = Lien copié
notify-link-restricted = Seules les personnes ayant accès peuvent ouvrir ce lien.
notify-link-anyone = Toute personne disposant du lien peut { $role }.
notify-link-domain = Toute personne chez { $domain } disposant du lien peut { $role }.
link-role-reader = consulter
link-role-commenter = commenter
link-role-writer = modifier
tray-synced = Tout est à jour
tray-syncing = { $count ->
    [1] Synchronisation de 1 fichier
   *[other] Synchronisation de { $count } fichiers
}
tray-offline = { $count ->
    [0] Aucune connexion Internet
   *[other] Aucune connexion Internet ({ $count } à synchroniser)
}
tray-paused = { $count ->
    [0] En pause
   *[other] En pause ({ $count } à synchroniser)
}
tray-quota-full = Le stockage est plein
tray-needs-sign-in = Reconnectez-vous au compte
tray-error = { $count ->
    [1] 1 fichier n'a pas pu être synchronisé
   *[other] { $count } fichiers n'ont pas pu être synchronisés
}
tray-signed-out = Vous n'êtes pas connecté
tray-starting = Connexion à votre compte…
tray-indexing = { $count ->
    [0] Lecture de votre Drive pour la première fois…
    [one] Lecture de votre Drive pour la première fois (1 élément lu)…
   *[other] Lecture de votre Drive pour la première fois ({ $count } éléments lus)…
}
tray-accounts = Connecté avec { $count } comptes
tray-no-service = Le service Google Drive n'est pas en cours d'exécution
tray-open-folder = Ouvrir le dossier Google Drive
tray-open-web = Ouvrir Google Drive dans le navigateur
tray-search = Rechercher
tray-pause = Mettre la synchronisation en pause
tray-resume = Reprendre la synchronisation
tray-offline-files = Fichiers hors ligne
tray-errors = { $count ->
    [0] Liste des erreurs
   *[other] Liste des erreurs ({ $count })
}
tray-preferences = Préférences
tray-about = À propos
tray-feedback = Envoyer un commentaire
tray-diagnostics = Générer des informations de diagnostic
tray-shared-drives = Gérer les drives partagés
tray-verbose-on = Activer la journalisation détaillée
tray-verbose-off = Désactiver la journalisation détaillée
tray-reset = Réinitialiser les préférences
tray-disconnect-all = Déconnecter tous les comptes
tray-quit = Quitter
tray-sign-in = Se connecter
tray-start-service = Démarrer le service
tray-hotkey-search = Ouvrir la recherche Google Drive
tray-update = Mettre à jour vers la version { $version }
tray-update-see = Voir la version { $version }
tray-update-downloading = Téléchargement de la version { $version }…
tray-update-password = En attente du mot de passe pour installer…
tray-update-installing = Installation de la version { $version }…

# Titres des fenêtres (gdl-ui)
window-home = Google Drive
window-onboarding = Se connecter
window-preferences = Préférences
window-search = Rechercher
window-errors = Liste des erreurs
window-offline = Fichiers hors ligne
window-about = À propos
window-feedback = Envoyer un commentaire
window-notification-settings = Préférences de notification
window-uninstall = Désinstaller Google Drive
window-share = Partager
window-versions = Gérer les versions
window-shared-drives = Drives partagés
window-shortcut = Ajouter un raccourci à Drive

## Menu contextuel « Google Drive » dans les gestionnaires de fichiers.
menu-open-web = Ouvrir dans le navigateur
menu-copy-link = Copier le lien
menu-add-shortcut = Ajouter un raccourci à Drive
menu-open-docs = Ouvrir avec Google Docs
menu-open-sheets = Ouvrir avec Google Sheets
menu-open-slides = Ouvrir avec Google Slides
menu-share = Partager
menu-versions = Gérer les versions
menu-offline-mixed = Disponible hors ligne (partiellement)
menu-offline = Disponible hors ligne
menu-online-only = En ligne uniquement
menu-new-document = Nouveau document Google
menu-new-spreadsheet = Nouvelle feuille Google
menu-new-presentation = Nouvelle présentation Google
menu-refresh = Actualiser le dossier
menu-trash = Voir les éléments dans la corbeille
menu-new-shared-drive = Nouveau drive partagé
menu-manage-shared-drives = Gérer les drives partagés
menu-sync-folder = Ajouter aux dossiers synchronisés
menu-exclude-folder = Ajouter le dossier aux exclusions
new-document-name = Document sans titre
new-spreadsheet-name = Feuille de calcul sans titre
new-presentation-name = Présentation sans titre
cloud-shared-root = Partagés avec moi
cloud-new-folder-name = Nouveau dossier

# Erreurs du moteur et de Drive
err-drive-offline = aucune connexion à Google Drive
err-drive-not-found = l'élément n'existe plus dans Drive
err-drive-permission = aucune autorisation pour cette action dans Drive
err-drive-account-disabled = votre organisation a bloqué ce compte pour Google Drive
err-drive-quota = le stockage du compte est plein
err-drive-upload-limit = limite quotidienne de téléversement de Google Drive atteinte
err-drive-too-large = le fichier dépasse la taille acceptée par Google Drive
err-drive-download-limit = limite de téléchargement atteinte pour ce fichier ; réessayez plus tard
err-drive-folder-deep = le dossier dépasserait la limite d'imbrication de Google Drive
err-drive-drive-full = le dossier ou le drive partagé a atteint la limite d'éléments de Google Drive
err-drive-rate-limit = Google a demandé de ralentir
err-drive-already-exists = un élément avec cet ID existe déjà dans Drive
err-drive-unauthorized = Google n'a pas accepté l'accès au compte
err-drive-http = Google Drive a répondu { $detail }
err-drive-protocol = Réponse inattendue de Google Drive : { $detail }
err-drive-refused-link = Lien d'image refusé : { $detail }
err-drive-local-io = Erreur lors de la lecture du fichier local : { $detail }
err-auth-revoked = l'accès au compte a été révoqué ; reconnectez-vous
err-auth-network = Échec du réseau lors de la communication avec Google : { $detail }
err-auth-server = Le serveur de connexion a répondu { $detail }
err-auth-timeout = la connexion n'a pas abouti à temps
err-auth-denied = l'accès au compte a été refusé
err-auth-org-blocked = votre organisation n'autorise pas ce compte à utiliser cette application
err-auth-disabled = le compte est désactivé
err-auth-callback = Impossible d'ouvrir le rappel de connexion sur cet ordinateur : { $detail }
err-cache-offline = hors ligne et cette partie n'a pas encore été téléchargée
err-cache-disk-full = espace disque libre insuffisant pour le cache
err-item-missing = l'élément n'existe pas
err-cache-file = Erreur de fichier de cache : { $detail }
err-engine-local-io = Erreur de fichier local : { $detail }
err-engine-not-indexed = le compte n'a pas encore été indexé
err-engine-local-edits = le fichier a des modifications locales qui n'ont pas encore été téléversées
err-engine-not-uploaded = le fichier n'a pas encore été téléversé sur Google Drive
err-engine-drive-pending = le drive partagé contient des fichiers qui n'ont pas encore été téléversés
err-engine-empty-name = le nom du drive partagé est vide
err-engine-cross-drive = l'API ne déplace pas les dossiers entre Mon Drive et les drives partagés
err-folder-parent-missing = le dossier parent n'existe pas encore dans Drive
err-folder-symlink = le chemin passe par un lien symbolique
err-folder-held = téléversement retenu : activité suspecte dans les fichiers
err-keyring = Erreur du trousseau système : { $detail }
err-keyring-creds = Identifiants stockés illisibles : { $detail }
err-thumb-invalid = Image non valide : { $detail }
err-thumb-write = Impossible d'écrire le PNG : { $detail }
err-store-db = Erreur de base de données : { $detail }
err-store-value = Valeur non valide dans la base de données : { $detail }
err-locale-download = Impossible de télécharger la langue { $locale } depuis le dépôt du projet
