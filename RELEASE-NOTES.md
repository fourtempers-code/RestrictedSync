# Restricted Sync 1.1.0-rc.9

Restricted Sync 1.1.0-rc.9 is a Windows prerelease for users of the **Beta / RC** update channel.

## What's Changed

- Settings opens **Addon & Sync** for one-time device pairing. Existing authorized computers can keep their pairing.
- The status window shows the local computer name, the companion version, and separate **Player Activity** and **Guild Activity** rows.
- The companion reports its version with synchronization requests. Crafting, roster, and Player Activity synchronization continue using their current endpoints.
- For separately authorized Guild Activity profiles, the app checks allowed categories before acquiring and sending a batch. Fully stale or out-of-policy pending batches stay protected for review. Server-acknowledged expiration counts are retained with the protected queue.

## Update from RC8

Open Restricted Sync, select **Beta / RC**, and click **Check for Updates**. Review the offered version and select **Install Update**. The updater verifies the signed package before replacing the executable and keeps a rollback copy.

Use the same Windows user and keep the local Restricted Sync data folder. Settings, pairing, pending or held queues, and acknowledgments carry forward. If you install the ZIP manually, exit the existing app from its tray menu first.

Distributed Guild Activity requires separate owner authorization and server activation. Installing or updating RC9 leaves an unconfigured profile inactive. **Stable** excludes this release.

For sync or pairing help, contact the Restricted guild owner privately. Keep pairing codes, account saves, and player records out of public issues.

[Installation guide](https://github.com/fourtempers-code/RestrictedSync#install-and-configure) · [Publisher verification](https://github.com/fourtempers-code/RestrictedSync/blob/main/PUBLISHER-VERIFICATION.md) · [Privacy notice](https://github.com/fourtempers-code/RestrictedSync/blob/main/PRIVACY.md)

## Restricted Sync 1.1.0-rc.8

This Windows prerelease is prepared as the first public Restricted Sync download. It includes a new installation guide, Stable and Beta / RC update channels, tray notifications, and an in-app installer. The installer checks the publisher signature and keeps a copy of the previous executable for rollback.

New users and RC6 users should install the verified RC8 ZIP manually. Private RC7 users can use **Beta / RC → Check for Updates** after RC8 is published. For a manual install, exit the tray app before replacing its executable. Keep the same Windows profile to retain settings, pairing, and protected queues.
