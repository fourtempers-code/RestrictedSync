# Publisher verification

The updater pins a Restricted Sync RSA public key in its executable. The matching private key is held in the maintainer's Windows key store. The public key and its SHA-256 fingerprint are also included in this distribution repository for independent review.

Each release attaches the official Windows ZIP, a signed manifest naming the exact repository, version and ZIP, and its detached RSA-3072 SHA-256 signature. The manifest includes SHA-256 digests for the ZIP and the executable inside it. The updater verifies the manifest against the pinned key before offering a release. It checks both signed digests and the executable version before replacing any file. An unsigned checksum verifies bytes only when obtained from a trusted source.

First-time installers should obtain the publisher fingerprint through an independently trusted Restricted channel. Keep the initial ZIP checksum as part of that review. GitHub immutable release assets and release attestations provide additional provenance when enabled. The updater uses its embedded publisher key for installation authorization.

Save the ZIP and its two signing files in one folder. From the reviewed distribution repository, run the verification script with the independently confirmed fingerprint. This reads and validates the package without starting the application.

    .\Verify-Signature.ps1 -Package '.\RestrictedSync-Windows-1.1.0-rc.8.zip' -PublisherFingerprint '<trusted SHA-256 fingerprint>'

If Restricted announces a publisher-key change, follow the independently verified recovery or upgrade instructions. A new key uploaded to GitHub cannot authorize updates for an installation that still trusts the previous key.
