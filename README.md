# Restricted Sync for Windows

Restricted Sync is the portable Windows companion for RestrictedInnkeeper. It reads the addon save for the World of Warcraft Forever account you select. Uploading requires a device that the Restricted owner has paired and authorized.

## Requirements

- Windows 10 or Windows 11 with .NET Framework 4.8 or later
- World of Warcraft Forever with RestrictedInnkeeper installed for the account you want to use
- A writable program folder and internet access for update checks

## Install and configure

1. Download the Windows ZIP, its signed manifest, and its detached signature from [Restricted Sync releases](https://github.com/fourtempers-code/RestrictedSync/releases). Follow the publisher-verification guide and check the publisher fingerprint through a trusted Restricted channel.
2. If Restricted Sync is running, right-click its notification-area icon and select **Exit**. Closing its status window hides it to the notification area.
3. Extract the ZIP into a program folder you own, separate from `%LOCALAPPDATA%\Restricted Sync`. When replacing a previous copy, keep its executable as a backup and use the same program folder and Windows user.
4. Run **Restricted Sync.exe**. In **Settings**, confirm the game folder, choose the WoW account, and save. Restricted Sync picks up the next addon save. The configured owner can issue a one-time code from [Addon & Sync](https://restrictedforever.top/admin/addon-sync). Existing authorized devices can keep their pairing.

## Check for and install updates

Restricted Sync checks GitHub after startup and every six hours. Use **Check for Updates** in the status window or tray menu to check immediately. Choose **Stable** for final versions or **Beta / RC** to include prereleases. RC users may see no updates on Stable while releases are still in testing.

When an update is offered, select **View Release Notes** and then **Install Update** if you want it. The app verifies the release, finishes shutting down, replaces the executable, and restarts. If startup fails, the installer attempts to restore and restart the previous executable. Existing settings, authorized pairing, and pending or held uploads remain in the Windows user's profile. An RC8 installation can update to RC9 using Beta / RC and its existing pairing.

## Troubleshooting and support

- **The app window closed.** Open the Restricted Sync tray icon. Use **Exit** there to stop the app completely.
- **The addon save is missing or old.** Confirm the game folder and account in **Settings**, then wait for WoW to save the addon's data after logging out or reloading. Select **Sync Now**.
- **GitHub is unavailable.** Synchronization can continue independently. Retry **Check for Updates** later.
- **The update cannot replace the executable.** Confirm the app is in a folder you can write to. For manual rollback, exit Restricted Sync and restore the previous executable in its program folder. Keep the local data folder and its queues.

For support, contact the Restricted guild owner privately. Keep pairing codes, addon saves, and player records out of public GitHub issues.

## Privacy, security, and distribution terms

GitHub update checks include standard connection information and the app version. They do not send your pairing credentials, addon saves, or observations. Device pairing and protected queues stay under the Windows user's profile. Installing the app does not grant upload or collection permissions.

[Privacy notice](https://github.com/fourtempers-code/RestrictedSync/blob/main/PRIVACY.md) · [Publisher verification](https://github.com/fourtempers-code/RestrictedSync/blob/main/PUBLISHER-VERIFICATION.md) · [Distribution terms and attribution](https://github.com/fourtempers-code/RestrictedSync/blob/main/LICENSE.md)
