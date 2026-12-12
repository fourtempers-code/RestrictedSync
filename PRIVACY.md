# Restricted Sync privacy

Update checks contact GitHub for public Restricted Sync release information. GitHub receives standard connection information and the app's version in the request user agent. Requests do not include a GitHub token, a Restricted pairing credential, a WoW account, addon records, logs, or DPAPI files.

The Windows app reads the selected account's local addon save. Uploading requires an existing owner-authorized device and the appropriate server settings. Installing or updating the app does not grant upload access or enable guild observation collection. Local pairing and observation queues stay under the Windows user profile and are protected by Windows DPAPI. The updater replaces the executable in its program folder and leaves this data in place.

Starting with RC9, synchronization requests report the companion version to the Restricted website. The status window shows the local computer name on that computer. That name is not added to synchronization requests.

Contact the Restricted guild owner privately for help with a paired device. Keep account saves, credentials, and private observations out of GitHub issues.
