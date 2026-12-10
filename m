Received: from a27-29.smtp-out.us-west-2.amazonses.com (a27-29.smtp-out.us-west-2.amazonses.com [54.240.27.29])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14962.1796881991294812137
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 21:53:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=MEwwdt3e;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=T9u9P6MB;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.29, mailfrom: 010101a25e834279-85ff5396-7cf2-44d7-b511-0b35b1640174-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796881990;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=EEb4XWA8/mw21QiDeJEUziiP2IXxeLX6ZRWIo6MteWM=;
	b=MEwwdt3ebfoFcHLpqm2jXBfrWSWx/zQUfcveioDdrdAV+gdWOWlQfbo7JZ0+jXUl
	VktNVo4KGWKb5reD0+uOB14O8DFLxLEmAe5nftipFx9LdRLQ4dlk8UjEKmE+t04VXzW
	DEe2UOrlHn1A3Elfh4QY1JCMOcsYCOOPlprwSYjs=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796881990;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=EEb4XWA8/mw21QiDeJEUziiP2IXxeLX6ZRWIo6MteWM=;
	b=T9u9P6MBaUtMut3tXE7D9FPSaAE10SmTNnZcSyuTzMgWdlOxnnBvNsZN9jSLkzqP
	fYraI3KFbflnfzfc6Uv4ubBbym20Wd+AuK95UqowTgPHABMhUbU+qeGQg4LC18LsJ0H
	39BsSuzYxEyb2CGdIm3YsFrV25Sq+98rfDAWRLZI=
Content-Type: multipart/mixed; boundary="===============2247575986918603948=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Harish Kore <harish.kore@windriver.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] gnupg: upgrading to 2.5.25 SUCCEEDED
Message-ID: <010101a25e834279-85ff5396-7cf2-44d7-b511-0b35b1640174-000000@us-west-2.amazonses.com>
Date: Thu, 10 Dec 2026 05:53:10 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.10-54.240.27.29
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 05:53:16 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252490

--===============2247575986918603948==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *gnupg* to *2.5.25* has Succeeded.

Next steps:
    - apply the patch: git am 0001-gnupg-upgrade-2.5.24-2.5.25.patch
    - check the changes to upstream patches and summarize them in the commit message,
    - compile an image that contains the package
    - perform some basic sanity tests
    - amend the patch and sign it off: git commit -s --reset-author --amend
    - send it to the appropriate mailing list

Alternatively, if you believe the recipe should not be upgraded at this time,
you can fill RECIPE_NO_UPDATE_REASON in respective recipe file so that
automatic upgrades would no longer be attempted.

Please review the attached files for further information and build/update failures.
Any problem please file a bug at https://bugzilla.yoctoproject.org/enter_bug.cgi?product=Automated%20Update%20Handler

Regards,
The Upgrade Helper

-- >8 --
From e32336f0d9182de1cad303c61b8626a5524d0386 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Thu, 10 Dec 2026 05:53:03 +0000
Subject: [PATCH] gnupg: upgrade 2.5.24 -> 2.5.25

Release 2.5.25.
gpgsm: Add fix for missing constants in Libgcrypt < 1.12.3.
Require KSBA 1.8.0.
gpg: Switch default 'pqc' algo from kyber768_bp256 to kyber768_bp384.
gpg-proctect-tool: Improve detection of the advanced format.
gpg: Enable protection for the second part of a composite key.
agent: Fix last commit.
agent: Make protection of the Kyber part work again.
scd:piv: Show the holder and the key in the PIN prompt.
gpg: Allow kyber key generation using a transient-key.
common: Use the SSH names of NIST curves in SSH key blobs.
common:iobuf: Fix a memory leak on an error.
gpgsm: Restrict the cases with weaker hash for ECC even more.
dirmngr: Use internal validate_chain for OCSP.
po: Update Czech translation.
gpg,gpgsm: Enable --pinentry-mode=loopback if --passphrase is used.
agent: New option --ignore-passphrase-constraints.
gpgsm: Use AES256 and hmacWithSHA256 for pkcs#12 cert encryption.
gpgsm: Use AES256 and hmacWithSHA256 for pkcs#12 privkey encryption.
gpgsm:  Modernize the build_key_bag and build_cert_bag code.
gpg: Remove useless item in --list-packets.
gpgsm: Use a table to get the MLKEM algorithm OID.
gpgsm: Support import and export of ML-KEM composite keys.
gpgsm: New debug flag "der" to be used for pkcs#12.
scd:piv: Support X25519 keys.
scd:piv: Support Ed25519 keys.
scd:piv: Compare keygrips when writing a certificate.
scd:piv: Pad ECC private keys to the curve size on import.
scd:piv: Allow key import on all cards.
Fix the previous commit.
gpgsm: Handle the cases with weaker hash for ECC.
dirmngr: Fix a possible hang on parsing a malicious DNS name.
gpgsm: New option --passphrase.
agent: Use CONFIRM --focus=ok for SSH, card and other confirmation.
scd:piv: Support the administration key of the Nitrokey 3.
gpgsm: Make -K work for composite keys.
gpgsm: Change default cipher mode to AES256-GCM.
gpgsm: Fix a debug output.
gpgsm: Avoid padding for GCM.
gpgsm: Implement composite PQC encryption.
scd:piv: Support 4096 bit RSA keys.
scd:piv: Support AES administration keys.
scd:piv: Let the card decide whether signing needs a PIN.
gpgsm: Use a separate source file also for KEM based encryption.
gpg:gpgv: Fix partial file handling.
gpgsm: Implement composite PQC decryption.
gpgsm: Add SKI search mode and allow for composite keygrips.
common: Factor KEM related defs out to a new header.
gpgsm: Use a separate source file for KEM functions.
gpgsm: Allow a certificate using ECDSA P-521 and SHA-384.
common: Allow the use of the newer ksba_parser_t functions.
scd: Add askpin_inquiry for app-openpgp, not enabled for now.
gpg: Fix colon listing for ietf25 and ietf27 curves.
scd: Factor out pinpad_prompt, clean-up for app-openpgp.
agent: Implement ASKPIN/NEXTPIN/FINISHPIN inquiry in the agent side.
Silence the compiler and add OIDs to gpgsm.
gpg: Fill the curve field also for the RFC9980 algos.
gpg:tdbio: Release the lock on error path.
gpgsm: Support creation of verification of ML-DSA signatures.
gpgsm: Basic support for ML-DSA certificates.
gpgsm: Change signing fallback hash from SHA1 to SHA256.
gpgconf: Make gpg option --throw-keyids available.
Simplify the call-chain to scd_getpin.
agent: Expose scd_getpin and remove getpin_cb callback.
scd: Simplify not to use internal PIN_CB callback.
scd:piv: Check PIN Policy to decide about the verification.
Cleanup some minor compiler warnings.
gpgconf: Avoid warnings on macOS with --show-configs.
tpm2d:intel: Fix use of Esys_TRSess_SetAttributes.
tpm2d: Add GETINFO command to support concurrent requests.
gpg,sm: Do not use the partial fileguard for /dev/null.
agent,dirmngr,g13,kbx,scd,gpgsm,tools: Fix help/usage strings.
tests: Add a test for T8469.
gpg: Use the canoncial name in imported unprotected private keys.
gpg: Fix import of unprotected ECDH keys.
scd: Fix pinpad handling for macOS.
---
 ...verride-init-is-not-needed-with-gcc-9.patch |  2 +-
 ...e-a-custom-value-for-the-location-of-.patch |  4 ++--
 ...-use-pkgconfig-instead-of-npth-config.patch |  2 +-
 .../recipes-support/gnupg/gnupg/relocate.patch | 18 +++++++++---------
 .../gnupg/{gnupg_2.5.24.bb => gnupg_2.5.25.bb} |  2 +-
 5 files changed, 14 insertions(+), 14 deletions(-)
 rename meta/recipes-support/gnupg/{gnupg_2.5.24.bb => gnupg_2.5.25.bb} (97%)

diff --git a/meta/recipes-support/gnupg/gnupg/0001-Woverride-init-is-not-needed-with-gcc-9.patch b/meta/recipes-support/gnupg/gnupg/0001-Woverride-init-is-not-needed-with-gcc-9.patch
index 4d6e364a65..198d68cafb 100644
--- a/meta/recipes-support/gnupg/gnupg/0001-Woverride-init-is-not-needed-with-gcc-9.patch
+++ b/meta/recipes-support/gnupg/gnupg/0001-Woverride-init-is-not-needed-with-gcc-9.patch
@@ -1,4 +1,4 @@
-From abe388c8f38df7cd2f0641f17c6f872dd847c330 Mon Sep 17 00:00:00 2001
+From 721e1eb75c89ad2267fb70f5f619edfde6a4a822 Mon Sep 17 00:00:00 2001
 From: Khem Raj <raj.khem@gmail.com>
 Date: Thu, 20 Dec 2018 17:37:48 -0800
 Subject: [PATCH] Woverride-init is not needed with gcc 9
diff --git a/meta/recipes-support/gnupg/gnupg/0001-configure.ac-use-a-custom-value-for-the-location-of-.patch b/meta/recipes-support/gnupg/gnupg/0001-configure.ac-use-a-custom-value-for-the-location-of-.patch
index 95f62ff26d..f933b4d438 100644
--- a/meta/recipes-support/gnupg/gnupg/0001-configure.ac-use-a-custom-value-for-the-location-of-.patch
+++ b/meta/recipes-support/gnupg/gnupg/0001-configure.ac-use-a-custom-value-for-the-location-of-.patch
@@ -1,4 +1,4 @@
-From f8d096e62c06085e93a339bc2d7421a65c437e6f Mon Sep 17 00:00:00 2001
+From ffe23e9b4f367e06f0df4c550389c645e7a9a2e9 Mon Sep 17 00:00:00 2001
 From: Alexander Kanavin <alex.kanavin@gmail.com>
 Date: Mon, 22 Jan 2018 18:00:21 +0200
 Subject: [PATCH] configure.ac: use a custom value for the location of
@@ -13,7 +13,7 @@ Signed-off-by: Alexander Kanavin <alex.kanavin@gmail.com>
  1 file changed, 1 insertion(+), 1 deletion(-)
 
 diff --git a/configure.ac b/configure.ac
-index 51ffbc6..39924db 100644
+index d0caf4d..fe5fb80 100644
 --- a/configure.ac
 +++ b/configure.ac
 @@ -1910,7 +1910,7 @@ AC_DEFINE_UNQUOTED(GPGCONF_DISP_NAME, "GPGConf",
diff --git a/meta/recipes-support/gnupg/gnupg/0002-use-pkgconfig-instead-of-npth-config.patch b/meta/recipes-support/gnupg/gnupg/0002-use-pkgconfig-instead-of-npth-config.patch
index 6b2cfc2503..6b4e6c4a3f 100644
--- a/meta/recipes-support/gnupg/gnupg/0002-use-pkgconfig-instead-of-npth-config.patch
+++ b/meta/recipes-support/gnupg/gnupg/0002-use-pkgconfig-instead-of-npth-config.patch
@@ -1,4 +1,4 @@
-From 7d42cbba53eddce53d1763d7ffe70e728d7b0445 Mon Sep 17 00:00:00 2001
+From 5a821194787c57a319e1dd699540ddaf4e5889cc Mon Sep 17 00:00:00 2001
 From: Saul Wold <sgw@linux.intel.com>
 Date: Wed, 16 Aug 2017 11:16:30 +0800
 Subject: [PATCH] use pkgconfig instead of npth config
diff --git a/meta/recipes-support/gnupg/gnupg/relocate.patch b/meta/recipes-support/gnupg/gnupg/relocate.patch
index 0bffeb0a69..6234d01266 100644
--- a/meta/recipes-support/gnupg/gnupg/relocate.patch
+++ b/meta/recipes-support/gnupg/gnupg/relocate.patch
@@ -1,4 +1,4 @@
-From 4c4068e6f8a180737d1b28c6914387bc0a485df3 Mon Sep 17 00:00:00 2001
+From aed702f599e4e20c14994ff420ba0edb67b1ff74 Mon Sep 17 00:00:00 2001
 From: Ross Burton <ross.burton@intel.com>
 Date: Wed, 19 Sep 2018 14:44:40 +0100
 Subject: [PATCH] Allow the environment to override where gnupg looks for its
@@ -13,10 +13,10 @@ Signed-off-by: Alexander Kanavin <alex@linutronix.de>
  1 file changed, 7 insertions(+), 7 deletions(-)
 
 diff --git a/common/homedir.c b/common/homedir.c
-index 7538642..92e8125 100644
+index 9c1f02b..6d00e93 100644
 --- a/common/homedir.c
 +++ b/common/homedir.c
-@@ -1575,7 +1575,7 @@ gnupg_socketdir (void)
+@@ -1574,7 +1574,7 @@ gnupg_socketdir (void)
    if (!name)
      {
        unsigned int dummy;
@@ -25,7 +25,7 @@ index 7538642..92e8125 100644
        gpgrt_annotate_leaked_object (name);
      }
  
-@@ -1604,7 +1604,7 @@ gnupg_sysconfdir (void)
+@@ -1603,7 +1603,7 @@ gnupg_sysconfdir (void)
    if (dir)
      return dir;
    else
@@ -34,7 +34,7 @@ index 7538642..92e8125 100644
  #endif /*!HAVE_W32_SYSTEM*/
  }
  
-@@ -1640,7 +1640,7 @@ gnupg_bindir (void)
+@@ -1639,7 +1639,7 @@ gnupg_bindir (void)
        return name;
      }
    else
@@ -43,7 +43,7 @@ index 7538642..92e8125 100644
  #endif /*!HAVE_W32_SYSTEM*/
  }
  
-@@ -1667,7 +1667,7 @@ gnupg_libexecdir (void)
+@@ -1666,7 +1666,7 @@ gnupg_libexecdir (void)
        return name;
      }
    else
@@ -52,7 +52,7 @@ index 7538642..92e8125 100644
  #endif /*!HAVE_W32_SYSTEM*/
  }
  
-@@ -1697,7 +1697,7 @@ gnupg_libdir (void)
+@@ -1696,7 +1696,7 @@ gnupg_libdir (void)
        return name;
      }
    else
@@ -61,7 +61,7 @@ index 7538642..92e8125 100644
  #endif /*!HAVE_W32_SYSTEM*/
  }
  
-@@ -1728,7 +1728,7 @@ gnupg_datadir (void)
+@@ -1727,7 +1727,7 @@ gnupg_datadir (void)
        return name;
      }
    else
@@ -70,7 +70,7 @@ index 7538642..92e8125 100644
  #endif /*!HAVE_W32_SYSTEM*/
  }
  
-@@ -1760,7 +1760,7 @@ gnupg_localedir (void)
+@@ -1759,7 +1759,7 @@ gnupg_localedir (void)
        return name;
      }
    else
diff --git a/meta/recipes-support/gnupg/gnupg_2.5.24.bb b/meta/recipes-support/gnupg/gnupg_2.5.25.bb
similarity index 97%
rename from meta/recipes-support/gnupg/gnupg_2.5.24.bb
rename to meta/recipes-support/gnupg/gnupg_2.5.25.bb
index 3e562250d7..ce76cb14be 100644
--- a/meta/recipes-support/gnupg/gnupg_2.5.24.bb
+++ b/meta/recipes-support/gnupg/gnupg_2.5.25.bb
@@ -25,7 +25,7 @@ SRC_URI:append:class-native = " file://0001-configure.ac-use-a-custom-value-for-
                                 file://relocate.patch"
 SRC_URI:append:class-nativesdk = " file://relocate.patch"
 
-SRC_URI[sha256sum] = "bf149d01a2b9fcc0e4589b8ae8697d3d5c557ea48ed95a3fa55dd3b1187e6039"
+SRC_URI[sha256sum] = "cb92f9dd4815d2206682a0eb93e9dec884cf9bcead374ae6a7ca91df9f250091"
 
 EXTRA_OECONF = "--disable-ldap \
 		--disable-ccid-driver \
-- 
2.47.1


--===============2247575986918603948==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="gnupg-changelog.txt"

Release 2.5.25.
gpgsm: Add fix for missing constants in Libgcrypt < 1.12.3.
Require KSBA 1.8.0.
gpg: Switch default 'pqc' algo from kyber768_bp256 to kyber768_bp384.
gpg-proctect-tool: Improve detection of the advanced format.
gpg: Enable protection for the second part of a composite key.
agent: Fix last commit.
agent: Make protection of the Kyber part work again.
scd:piv: Show the holder and the key in the PIN prompt.
gpg: Allow kyber key generation using a transient-key.
common: Use the SSH names of NIST curves in SSH key blobs.
common:iobuf: Fix a memory leak on an error.
gpgsm: Restrict the cases with weaker hash for ECC even more.
dirmngr: Use internal validate_chain for OCSP.
po: Update Czech translation.
gpg,gpgsm: Enable --pinentry-mode=loopback if --passphrase is used.
agent: New option --ignore-passphrase-constraints.
gpgsm: Use AES256 and hmacWithSHA256 for pkcs#12 cert encryption.
gpgsm: Use AES256 and hmacWithSHA256 for pkcs#12 privkey encryption.
gpgsm:  Modernize the build_key_bag and build_cert_bag code.
gpg: Remove useless item in --list-packets.
gpgsm: Use a table to get the MLKEM algorithm OID.
gpgsm: Support import and export of ML-KEM composite keys.
gpgsm: New debug flag "der" to be used for pkcs#12.
scd:piv: Support X25519 keys.
scd:piv: Support Ed25519 keys.
scd:piv: Compare keygrips when writing a certificate.
scd:piv: Pad ECC private keys to the curve size on import.
scd:piv: Allow key import on all cards.
Fix the previous commit.
gpgsm: Handle the cases with weaker hash for ECC.
dirmngr: Fix a possible hang on parsing a malicious DNS name.
gpgsm: New option --passphrase.
agent: Use CONFIRM --focus=ok for SSH, card and other confirmation.
scd:piv: Support the administration key of the Nitrokey 3.
gpgsm: Make -K work for composite keys.
gpgsm: Change default cipher mode to AES256-GCM.
gpgsm: Fix a debug output.
gpgsm: Avoid padding for GCM.
gpgsm: Implement composite PQC encryption.
scd:piv: Support 4096 bit RSA keys.
scd:piv: Support AES administration keys.
scd:piv: Let the card decide whether signing needs a PIN.
gpgsm: Use a separate source file also for KEM based encryption.
gpg:gpgv: Fix partial file handling.
gpgsm: Implement composite PQC decryption.
gpgsm: Add SKI search mode and allow for composite keygrips.
common: Factor KEM related defs out to a new header.
gpgsm: Use a separate source file for KEM functions.
gpgsm: Allow a certificate using ECDSA P-521 and SHA-384.
common: Allow the use of the newer ksba_parser_t functions.
scd: Add askpin_inquiry for app-openpgp, not enabled for now.
gpg: Fix colon listing for ietf25 and ietf27 curves.
scd: Factor out pinpad_prompt, clean-up for app-openpgp.
agent: Implement ASKPIN/NEXTPIN/FINISHPIN inquiry in the agent side.
Silence the compiler and add OIDs to gpgsm.
gpg: Fill the curve field also for the RFC9980 algos.
gpg:tdbio: Release the lock on error path.
gpgsm: Support creation of verification of ML-DSA signatures.
gpgsm: Basic support for ML-DSA certificates.
gpgsm: Change signing fallback hash from SHA1 to SHA256.
gpgconf: Make gpg option --throw-keyids available.
Simplify the call-chain to scd_getpin.
agent: Expose scd_getpin and remove getpin_cb callback.
scd: Simplify not to use internal PIN_CB callback.
scd:piv: Check PIN Policy to decide about the verification.
Cleanup some minor compiler warnings.
gpgconf: Avoid warnings on macOS with --show-configs.
tpm2d:intel: Fix use of Esys_TRSess_SetAttributes.
tpm2d: Add GETINFO command to support concurrent requests.
gpg,sm: Do not use the partial fileguard for /dev/null.
agent,dirmngr,g13,kbx,scd,gpgsm,tools: Fix help/usage strings.
tests: Add a test for T8469.
gpg: Use the canoncial name in imported unprotected private keys.
gpg: Fix import of unprotected ECDH keys.
scd: Fix pinpad handling for macOS.

--===============2247575986918603948==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-gnupg-upgrade-2.5.24-2.5.25.patch"

RnJvbSBlMzIzMzZmMGQ5MTgyZGUxY2FkMzAzYzYxYjg2MjZhNTUyNGQwMzg2IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFRodSwgMTAgRGVjIDIwMjYgMDU6NTM6MDMgKzAwMDAKU3ViamVjdDogW1BBVENIXSBn
bnVwZzogdXBncmFkZSAyLjUuMjQgLT4gMi41LjI1CgpSZWxlYXNlIDIuNS4yNS4KZ3Bnc206IEFk
ZCBmaXggZm9yIG1pc3NpbmcgY29uc3RhbnRzIGluIExpYmdjcnlwdCA8IDEuMTIuMy4KUmVxdWly
ZSBLU0JBIDEuOC4wLgpncGc6IFN3aXRjaCBkZWZhdWx0ICdwcWMnIGFsZ28gZnJvbSBreWJlcjc2
OF9icDI1NiB0byBreWJlcjc2OF9icDM4NC4KZ3BnLXByb2N0ZWN0LXRvb2w6IEltcHJvdmUgZGV0
ZWN0aW9uIG9mIHRoZSBhZHZhbmNlZCBmb3JtYXQuCmdwZzogRW5hYmxlIHByb3RlY3Rpb24gZm9y
IHRoZSBzZWNvbmQgcGFydCBvZiBhIGNvbXBvc2l0ZSBrZXkuCmFnZW50OiBGaXggbGFzdCBjb21t
aXQuCmFnZW50OiBNYWtlIHByb3RlY3Rpb24gb2YgdGhlIEt5YmVyIHBhcnQgd29yayBhZ2Fpbi4K
c2NkOnBpdjogU2hvdyB0aGUgaG9sZGVyIGFuZCB0aGUga2V5IGluIHRoZSBQSU4gcHJvbXB0Lgpn
cGc6IEFsbG93IGt5YmVyIGtleSBnZW5lcmF0aW9uIHVzaW5nIGEgdHJhbnNpZW50LWtleS4KY29t
bW9uOiBVc2UgdGhlIFNTSCBuYW1lcyBvZiBOSVNUIGN1cnZlcyBpbiBTU0gga2V5IGJsb2JzLgpj
b21tb246aW9idWY6IEZpeCBhIG1lbW9yeSBsZWFrIG9uIGFuIGVycm9yLgpncGdzbTogUmVzdHJp
Y3QgdGhlIGNhc2VzIHdpdGggd2Vha2VyIGhhc2ggZm9yIEVDQyBldmVuIG1vcmUuCmRpcm1uZ3I6
IFVzZSBpbnRlcm5hbCB2YWxpZGF0ZV9jaGFpbiBmb3IgT0NTUC4KcG86IFVwZGF0ZSBDemVjaCB0
cmFuc2xhdGlvbi4KZ3BnLGdwZ3NtOiBFbmFibGUgLS1waW5lbnRyeS1tb2RlPWxvb3BiYWNrIGlm
IC0tcGFzc3BocmFzZSBpcyB1c2VkLgphZ2VudDogTmV3IG9wdGlvbiAtLWlnbm9yZS1wYXNzcGhy
YXNlLWNvbnN0cmFpbnRzLgpncGdzbTogVXNlIEFFUzI1NiBhbmQgaG1hY1dpdGhTSEEyNTYgZm9y
IHBrY3MjMTIgY2VydCBlbmNyeXB0aW9uLgpncGdzbTogVXNlIEFFUzI1NiBhbmQgaG1hY1dpdGhT
SEEyNTYgZm9yIHBrY3MjMTIgcHJpdmtleSBlbmNyeXB0aW9uLgpncGdzbTogIE1vZGVybml6ZSB0
aGUgYnVpbGRfa2V5X2JhZyBhbmQgYnVpbGRfY2VydF9iYWcgY29kZS4KZ3BnOiBSZW1vdmUgdXNl
bGVzcyBpdGVtIGluIC0tbGlzdC1wYWNrZXRzLgpncGdzbTogVXNlIGEgdGFibGUgdG8gZ2V0IHRo
ZSBNTEtFTSBhbGdvcml0aG0gT0lELgpncGdzbTogU3VwcG9ydCBpbXBvcnQgYW5kIGV4cG9ydCBv
ZiBNTC1LRU0gY29tcG9zaXRlIGtleXMuCmdwZ3NtOiBOZXcgZGVidWcgZmxhZyAiZGVyIiB0byBi
ZSB1c2VkIGZvciBwa2NzIzEyLgpzY2Q6cGl2OiBTdXBwb3J0IFgyNTUxOSBrZXlzLgpzY2Q6cGl2
OiBTdXBwb3J0IEVkMjU1MTkga2V5cy4Kc2NkOnBpdjogQ29tcGFyZSBrZXlncmlwcyB3aGVuIHdy
aXRpbmcgYSBjZXJ0aWZpY2F0ZS4Kc2NkOnBpdjogUGFkIEVDQyBwcml2YXRlIGtleXMgdG8gdGhl
IGN1cnZlIHNpemUgb24gaW1wb3J0LgpzY2Q6cGl2OiBBbGxvdyBrZXkgaW1wb3J0IG9uIGFsbCBj
YXJkcy4KRml4IHRoZSBwcmV2aW91cyBjb21taXQuCmdwZ3NtOiBIYW5kbGUgdGhlIGNhc2VzIHdp
dGggd2Vha2VyIGhhc2ggZm9yIEVDQy4KZGlybW5ncjogRml4IGEgcG9zc2libGUgaGFuZyBvbiBw
YXJzaW5nIGEgbWFsaWNpb3VzIEROUyBuYW1lLgpncGdzbTogTmV3IG9wdGlvbiAtLXBhc3NwaHJh
c2UuCmFnZW50OiBVc2UgQ09ORklSTSAtLWZvY3VzPW9rIGZvciBTU0gsIGNhcmQgYW5kIG90aGVy
IGNvbmZpcm1hdGlvbi4Kc2NkOnBpdjogU3VwcG9ydCB0aGUgYWRtaW5pc3RyYXRpb24ga2V5IG9m
IHRoZSBOaXRyb2tleSAzLgpncGdzbTogTWFrZSAtSyB3b3JrIGZvciBjb21wb3NpdGUga2V5cy4K
Z3Bnc206IENoYW5nZSBkZWZhdWx0IGNpcGhlciBtb2RlIHRvIEFFUzI1Ni1HQ00uCmdwZ3NtOiBG
aXggYSBkZWJ1ZyBvdXRwdXQuCmdwZ3NtOiBBdm9pZCBwYWRkaW5nIGZvciBHQ00uCmdwZ3NtOiBJ
bXBsZW1lbnQgY29tcG9zaXRlIFBRQyBlbmNyeXB0aW9uLgpzY2Q6cGl2OiBTdXBwb3J0IDQwOTYg
Yml0IFJTQSBrZXlzLgpzY2Q6cGl2OiBTdXBwb3J0IEFFUyBhZG1pbmlzdHJhdGlvbiBrZXlzLgpz
Y2Q6cGl2OiBMZXQgdGhlIGNhcmQgZGVjaWRlIHdoZXRoZXIgc2lnbmluZyBuZWVkcyBhIFBJTi4K
Z3Bnc206IFVzZSBhIHNlcGFyYXRlIHNvdXJjZSBmaWxlIGFsc28gZm9yIEtFTSBiYXNlZCBlbmNy
eXB0aW9uLgpncGc6Z3BndjogRml4IHBhcnRpYWwgZmlsZSBoYW5kbGluZy4KZ3Bnc206IEltcGxl
bWVudCBjb21wb3NpdGUgUFFDIGRlY3J5cHRpb24uCmdwZ3NtOiBBZGQgU0tJIHNlYXJjaCBtb2Rl
IGFuZCBhbGxvdyBmb3IgY29tcG9zaXRlIGtleWdyaXBzLgpjb21tb246IEZhY3RvciBLRU0gcmVs
YXRlZCBkZWZzIG91dCB0byBhIG5ldyBoZWFkZXIuCmdwZ3NtOiBVc2UgYSBzZXBhcmF0ZSBzb3Vy
Y2UgZmlsZSBmb3IgS0VNIGZ1bmN0aW9ucy4KZ3Bnc206IEFsbG93IGEgY2VydGlmaWNhdGUgdXNp
bmcgRUNEU0EgUC01MjEgYW5kIFNIQS0zODQuCmNvbW1vbjogQWxsb3cgdGhlIHVzZSBvZiB0aGUg
bmV3ZXIga3NiYV9wYXJzZXJfdCBmdW5jdGlvbnMuCnNjZDogQWRkIGFza3Bpbl9pbnF1aXJ5IGZv
ciBhcHAtb3BlbnBncCwgbm90IGVuYWJsZWQgZm9yIG5vdy4KZ3BnOiBGaXggY29sb24gbGlzdGlu
ZyBmb3IgaWV0ZjI1IGFuZCBpZXRmMjcgY3VydmVzLgpzY2Q6IEZhY3RvciBvdXQgcGlucGFkX3By
b21wdCwgY2xlYW4tdXAgZm9yIGFwcC1vcGVucGdwLgphZ2VudDogSW1wbGVtZW50IEFTS1BJTi9O
RVhUUElOL0ZJTklTSFBJTiBpbnF1aXJ5IGluIHRoZSBhZ2VudCBzaWRlLgpTaWxlbmNlIHRoZSBj
b21waWxlciBhbmQgYWRkIE9JRHMgdG8gZ3Bnc20uCmdwZzogRmlsbCB0aGUgY3VydmUgZmllbGQg
YWxzbyBmb3IgdGhlIFJGQzk5ODAgYWxnb3MuCmdwZzp0ZGJpbzogUmVsZWFzZSB0aGUgbG9jayBv
biBlcnJvciBwYXRoLgpncGdzbTogU3VwcG9ydCBjcmVhdGlvbiBvZiB2ZXJpZmljYXRpb24gb2Yg
TUwtRFNBIHNpZ25hdHVyZXMuCmdwZ3NtOiBCYXNpYyBzdXBwb3J0IGZvciBNTC1EU0EgY2VydGlm
aWNhdGVzLgpncGdzbTogQ2hhbmdlIHNpZ25pbmcgZmFsbGJhY2sgaGFzaCBmcm9tIFNIQTEgdG8g
U0hBMjU2LgpncGdjb25mOiBNYWtlIGdwZyBvcHRpb24gLS10aHJvdy1rZXlpZHMgYXZhaWxhYmxl
LgpTaW1wbGlmeSB0aGUgY2FsbC1jaGFpbiB0byBzY2RfZ2V0cGluLgphZ2VudDogRXhwb3NlIHNj
ZF9nZXRwaW4gYW5kIHJlbW92ZSBnZXRwaW5fY2IgY2FsbGJhY2suCnNjZDogU2ltcGxpZnkgbm90
IHRvIHVzZSBpbnRlcm5hbCBQSU5fQ0IgY2FsbGJhY2suCnNjZDpwaXY6IENoZWNrIFBJTiBQb2xp
Y3kgdG8gZGVjaWRlIGFib3V0IHRoZSB2ZXJpZmljYXRpb24uCkNsZWFudXAgc29tZSBtaW5vciBj
b21waWxlciB3YXJuaW5ncy4KZ3BnY29uZjogQXZvaWQgd2FybmluZ3Mgb24gbWFjT1Mgd2l0aCAt
LXNob3ctY29uZmlncy4KdHBtMmQ6aW50ZWw6IEZpeCB1c2Ugb2YgRXN5c19UUlNlc3NfU2V0QXR0
cmlidXRlcy4KdHBtMmQ6IEFkZCBHRVRJTkZPIGNvbW1hbmQgdG8gc3VwcG9ydCBjb25jdXJyZW50
IHJlcXVlc3RzLgpncGcsc206IERvIG5vdCB1c2UgdGhlIHBhcnRpYWwgZmlsZWd1YXJkIGZvciAv
ZGV2L251bGwuCmFnZW50LGRpcm1uZ3IsZzEzLGtieCxzY2QsZ3Bnc20sdG9vbHM6IEZpeCBoZWxw
L3VzYWdlIHN0cmluZ3MuCnRlc3RzOiBBZGQgYSB0ZXN0IGZvciBUODQ2OS4KZ3BnOiBVc2UgdGhl
IGNhbm9uY2lhbCBuYW1lIGluIGltcG9ydGVkIHVucHJvdGVjdGVkIHByaXZhdGUga2V5cy4KZ3Bn
OiBGaXggaW1wb3J0IG9mIHVucHJvdGVjdGVkIEVDREgga2V5cy4Kc2NkOiBGaXggcGlucGFkIGhh
bmRsaW5nIGZvciBtYWNPUy4KLS0tCiAuLi52ZXJyaWRlLWluaXQtaXMtbm90LW5lZWRlZC13aXRo
LWdjYy05LnBhdGNoIHwgIDIgKy0KIC4uLmUtYS1jdXN0b20tdmFsdWUtZm9yLXRoZS1sb2NhdGlv
bi1vZi0ucGF0Y2ggfCAgNCArKy0tCiAuLi4tdXNlLXBrZ2NvbmZpZy1pbnN0ZWFkLW9mLW5wdGgt
Y29uZmlnLnBhdGNoIHwgIDIgKy0KIC4uLi9yZWNpcGVzLXN1cHBvcnQvZ251cGcvZ251cGcvcmVs
b2NhdGUucGF0Y2ggfCAxOCArKysrKysrKystLS0tLS0tLS0KIC4uLi9nbnVwZy97Z251cGdfMi41
LjI0LmJiID0+IGdudXBnXzIuNS4yNS5iYn0gfCAgMiArLQogNSBmaWxlcyBjaGFuZ2VkLCAxNCBp
bnNlcnRpb25zKCspLCAxNCBkZWxldGlvbnMoLSkKIHJlbmFtZSBtZXRhL3JlY2lwZXMtc3VwcG9y
dC9nbnVwZy97Z251cGdfMi41LjI0LmJiID0+IGdudXBnXzIuNS4yNS5iYn0gKDk3JSkKCmRpZmYg
LS1naXQgYS9tZXRhL3JlY2lwZXMtc3VwcG9ydC9nbnVwZy9nbnVwZy8wMDAxLVdvdmVycmlkZS1p
bml0LWlzLW5vdC1uZWVkZWQtd2l0aC1nY2MtOS5wYXRjaCBiL21ldGEvcmVjaXBlcy1zdXBwb3J0
L2dudXBnL2dudXBnLzAwMDEtV292ZXJyaWRlLWluaXQtaXMtbm90LW5lZWRlZC13aXRoLWdjYy05
LnBhdGNoCmluZGV4IDRkNmUzNjRhNjUuLjE5OGQ2OGNhZmIgMTAwNjQ0Ci0tLSBhL21ldGEvcmVj
aXBlcy1zdXBwb3J0L2dudXBnL2dudXBnLzAwMDEtV292ZXJyaWRlLWluaXQtaXMtbm90LW5lZWRl
ZC13aXRoLWdjYy05LnBhdGNoCisrKyBiL21ldGEvcmVjaXBlcy1zdXBwb3J0L2dudXBnL2dudXBn
LzAwMDEtV292ZXJyaWRlLWluaXQtaXMtbm90LW5lZWRlZC13aXRoLWdjYy05LnBhdGNoCkBAIC0x
LDQgKzEsNCBAQAotRnJvbSBhYmUzODhjOGYzOGRmN2NkMmYwNjQxZjE3YzZmODcyZGQ4NDdjMzMw
IE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQorRnJvbSA3MjFlMWViNzVjODlhZDIyNjdmYjcwZjVm
NjE5ZWRmZGU2YTRhODIyIE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQogRnJvbTogS2hlbSBSYWog
PHJhai5raGVtQGdtYWlsLmNvbT4KIERhdGU6IFRodSwgMjAgRGVjIDIwMTggMTc6Mzc6NDggLTA4
MDAKIFN1YmplY3Q6IFtQQVRDSF0gV292ZXJyaWRlLWluaXQgaXMgbm90IG5lZWRlZCB3aXRoIGdj
YyA5CmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtc3VwcG9ydC9nbnVwZy9nbnVwZy8wMDAxLWNv
bmZpZ3VyZS5hYy11c2UtYS1jdXN0b20tdmFsdWUtZm9yLXRoZS1sb2NhdGlvbi1vZi0ucGF0Y2gg
Yi9tZXRhL3JlY2lwZXMtc3VwcG9ydC9nbnVwZy9nbnVwZy8wMDAxLWNvbmZpZ3VyZS5hYy11c2Ut
YS1jdXN0b20tdmFsdWUtZm9yLXRoZS1sb2NhdGlvbi1vZi0ucGF0Y2gKaW5kZXggOTVmNjJmZjI2
ZC4uZjkzM2I0ZDQzOCAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLXN1cHBvcnQvZ251cGcvZ251
cGcvMDAwMS1jb25maWd1cmUuYWMtdXNlLWEtY3VzdG9tLXZhbHVlLWZvci10aGUtbG9jYXRpb24t
b2YtLnBhdGNoCisrKyBiL21ldGEvcmVjaXBlcy1zdXBwb3J0L2dudXBnL2dudXBnLzAwMDEtY29u
ZmlndXJlLmFjLXVzZS1hLWN1c3RvbS12YWx1ZS1mb3ItdGhlLWxvY2F0aW9uLW9mLS5wYXRjaApA
QCAtMSw0ICsxLDQgQEAKLUZyb20gZjhkMDk2ZTYyYzA2MDg1ZTkzYTMzOWJjMmQ3NDIxYTY1YzQz
N2U2ZiBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKK0Zyb20gZmZlMjNlOWI0ZjM2N2UwNmYwZGY0
YzU1MDM4OWM2NDVlN2E5YTJlOSBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKIEZyb206IEFsZXhh
bmRlciBLYW5hdmluIDxhbGV4LmthbmF2aW5AZ21haWwuY29tPgogRGF0ZTogTW9uLCAyMiBKYW4g
MjAxOCAxODowMDoyMSArMDIwMAogU3ViamVjdDogW1BBVENIXSBjb25maWd1cmUuYWM6IHVzZSBh
IGN1c3RvbSB2YWx1ZSBmb3IgdGhlIGxvY2F0aW9uIG9mCkBAIC0xMyw3ICsxMyw3IEBAIFNpZ25l
ZC1vZmYtYnk6IEFsZXhhbmRlciBLYW5hdmluIDxhbGV4LmthbmF2aW5AZ21haWwuY29tPgogIDEg
ZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQogCiBkaWZmIC0tZ2l0
IGEvY29uZmlndXJlLmFjIGIvY29uZmlndXJlLmFjCi1pbmRleCA1MWZmYmM2Li4zOTkyNGRiIDEw
MDY0NAoraW5kZXggZDBjYWY0ZC4uZmU1ZmI4MCAxMDA2NDQKIC0tLSBhL2NvbmZpZ3VyZS5hYwog
KysrIGIvY29uZmlndXJlLmFjCiBAQCAtMTkxMCw3ICsxOTEwLDcgQEAgQUNfREVGSU5FX1VOUVVP
VEVEKEdQR0NPTkZfRElTUF9OQU1FLCAiR1BHQ29uZiIsCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lw
ZXMtc3VwcG9ydC9nbnVwZy9nbnVwZy8wMDAyLXVzZS1wa2djb25maWctaW5zdGVhZC1vZi1ucHRo
LWNvbmZpZy5wYXRjaCBiL21ldGEvcmVjaXBlcy1zdXBwb3J0L2dudXBnL2dudXBnLzAwMDItdXNl
LXBrZ2NvbmZpZy1pbnN0ZWFkLW9mLW5wdGgtY29uZmlnLnBhdGNoCmluZGV4IDZiMmNmYzI1MDMu
LjZiNGU2YzRhM2YgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1zdXBwb3J0L2dudXBnL2dudXBn
LzAwMDItdXNlLXBrZ2NvbmZpZy1pbnN0ZWFkLW9mLW5wdGgtY29uZmlnLnBhdGNoCisrKyBiL21l
dGEvcmVjaXBlcy1zdXBwb3J0L2dudXBnL2dudXBnLzAwMDItdXNlLXBrZ2NvbmZpZy1pbnN0ZWFk
LW9mLW5wdGgtY29uZmlnLnBhdGNoCkBAIC0xLDQgKzEsNCBAQAotRnJvbSA3ZDQyY2JiYTUzZWRk
Y2U1M2QxNzYzZDdmZmU3MGU3MjhkN2IwNDQ1IE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQorRnJv
bSA1YTgyMTE5NDc4N2M1N2EzMTllMWRkNjk5NTQwZGRhZjRlNTg4OWNjIE1vbiBTZXAgMTcgMDA6
MDA6MDAgMjAwMQogRnJvbTogU2F1bCBXb2xkIDxzZ3dAbGludXguaW50ZWwuY29tPgogRGF0ZTog
V2VkLCAxNiBBdWcgMjAxNyAxMToxNjozMCArMDgwMAogU3ViamVjdDogW1BBVENIXSB1c2UgcGtn
Y29uZmlnIGluc3RlYWQgb2YgbnB0aCBjb25maWcKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1z
dXBwb3J0L2dudXBnL2dudXBnL3JlbG9jYXRlLnBhdGNoIGIvbWV0YS9yZWNpcGVzLXN1cHBvcnQv
Z251cGcvZ251cGcvcmVsb2NhdGUucGF0Y2gKaW5kZXggMGJmZmViMGE2OS4uNjIzNGQwMTI2NiAx
MDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLXN1cHBvcnQvZ251cGcvZ251cGcvcmVsb2NhdGUucGF0
Y2gKKysrIGIvbWV0YS9yZWNpcGVzLXN1cHBvcnQvZ251cGcvZ251cGcvcmVsb2NhdGUucGF0Y2gK
QEAgLTEsNCArMSw0IEBACi1Gcm9tIDRjNDA2OGU2ZjhhMTgwNzM3ZDFiMjhjNjkxNDM4N2JjMGE0
ODVkZjMgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCitGcm9tIGFlZDcwMmY1OTllNGUyMGMxNDk5
NGZmNDIwYmEwZWRiNjdiMWZmNzQgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCiBGcm9tOiBSb3Nz
IEJ1cnRvbiA8cm9zcy5idXJ0b25AaW50ZWwuY29tPgogRGF0ZTogV2VkLCAxOSBTZXAgMjAxOCAx
NDo0NDo0MCArMDEwMAogU3ViamVjdDogW1BBVENIXSBBbGxvdyB0aGUgZW52aXJvbm1lbnQgdG8g
b3ZlcnJpZGUgd2hlcmUgZ251cGcgbG9va3MgZm9yIGl0cwpAQCAtMTMsMTAgKzEzLDEwIEBAIFNp
Z25lZC1vZmYtYnk6IEFsZXhhbmRlciBLYW5hdmluIDxhbGV4QGxpbnV0cm9uaXguZGU+CiAgMSBm
aWxlIGNoYW5nZWQsIDcgaW5zZXJ0aW9ucygrKSwgNyBkZWxldGlvbnMoLSkKIAogZGlmZiAtLWdp
dCBhL2NvbW1vbi9ob21lZGlyLmMgYi9jb21tb24vaG9tZWRpci5jCi1pbmRleCA3NTM4NjQyLi45
MmU4MTI1IDEwMDY0NAoraW5kZXggOWMxZjAyYi4uNmQwMGU5MyAxMDA2NDQKIC0tLSBhL2NvbW1v
bi9ob21lZGlyLmMKICsrKyBiL2NvbW1vbi9ob21lZGlyLmMKLUBAIC0xNTc1LDcgKzE1NzUsNyBA
QCBnbnVwZ19zb2NrZXRkaXIgKHZvaWQpCitAQCAtMTU3NCw3ICsxNTc0LDcgQEAgZ251cGdfc29j
a2V0ZGlyICh2b2lkKQogICAgaWYgKCFuYW1lKQogICAgICB7CiAgICAgICAgdW5zaWduZWQgaW50
IGR1bW15OwpAQCAtMjUsNyArMjUsNyBAQCBpbmRleCA3NTM4NjQyLi45MmU4MTI1IDEwMDY0NAog
ICAgICAgIGdwZ3J0X2Fubm90YXRlX2xlYWtlZF9vYmplY3QgKG5hbWUpOwogICAgICB9CiAgCi1A
QCAtMTYwNCw3ICsxNjA0LDcgQEAgZ251cGdfc3lzY29uZmRpciAodm9pZCkKK0BAIC0xNjAzLDcg
KzE2MDMsNyBAQCBnbnVwZ19zeXNjb25mZGlyICh2b2lkKQogICAgaWYgKGRpcikKICAgICAgcmV0
dXJuIGRpcjsKICAgIGVsc2UKQEAgLTM0LDcgKzM0LDcgQEAgaW5kZXggNzUzODY0Mi4uOTJlODEy
NSAxMDA2NDQKICAjZW5kaWYgLyohSEFWRV9XMzJfU1lTVEVNKi8KICB9CiAgCi1AQCAtMTY0MCw3
ICsxNjQwLDcgQEAgZ251cGdfYmluZGlyICh2b2lkKQorQEAgLTE2MzksNyArMTYzOSw3IEBAIGdu
dXBnX2JpbmRpciAodm9pZCkKICAgICAgICByZXR1cm4gbmFtZTsKICAgICAgfQogICAgZWxzZQpA
QCAtNDMsNyArNDMsNyBAQCBpbmRleCA3NTM4NjQyLi45MmU4MTI1IDEwMDY0NAogICNlbmRpZiAv
KiFIQVZFX1czMl9TWVNURU0qLwogIH0KICAKLUBAIC0xNjY3LDcgKzE2NjcsNyBAQCBnbnVwZ19s
aWJleGVjZGlyICh2b2lkKQorQEAgLTE2NjYsNyArMTY2Niw3IEBAIGdudXBnX2xpYmV4ZWNkaXIg
KHZvaWQpCiAgICAgICAgcmV0dXJuIG5hbWU7CiAgICAgIH0KICAgIGVsc2UKQEAgLTUyLDcgKzUy
LDcgQEAgaW5kZXggNzUzODY0Mi4uOTJlODEyNSAxMDA2NDQKICAjZW5kaWYgLyohSEFWRV9XMzJf
U1lTVEVNKi8KICB9CiAgCi1AQCAtMTY5Nyw3ICsxNjk3LDcgQEAgZ251cGdfbGliZGlyICh2b2lk
KQorQEAgLTE2OTYsNyArMTY5Niw3IEBAIGdudXBnX2xpYmRpciAodm9pZCkKICAgICAgICByZXR1
cm4gbmFtZTsKICAgICAgfQogICAgZWxzZQpAQCAtNjEsNyArNjEsNyBAQCBpbmRleCA3NTM4NjQy
Li45MmU4MTI1IDEwMDY0NAogICNlbmRpZiAvKiFIQVZFX1czMl9TWVNURU0qLwogIH0KICAKLUBA
IC0xNzI4LDcgKzE3MjgsNyBAQCBnbnVwZ19kYXRhZGlyICh2b2lkKQorQEAgLTE3MjcsNyArMTcy
Nyw3IEBAIGdudXBnX2RhdGFkaXIgKHZvaWQpCiAgICAgICAgcmV0dXJuIG5hbWU7CiAgICAgIH0K
ICAgIGVsc2UKQEAgLTcwLDcgKzcwLDcgQEAgaW5kZXggNzUzODY0Mi4uOTJlODEyNSAxMDA2NDQK
ICAjZW5kaWYgLyohSEFWRV9XMzJfU1lTVEVNKi8KICB9CiAgCi1AQCAtMTc2MCw3ICsxNzYwLDcg
QEAgZ251cGdfbG9jYWxlZGlyICh2b2lkKQorQEAgLTE3NTksNyArMTc1OSw3IEBAIGdudXBnX2xv
Y2FsZWRpciAodm9pZCkKICAgICAgICByZXR1cm4gbmFtZTsKICAgICAgfQogICAgZWxzZQpkaWZm
IC0tZ2l0IGEvbWV0YS9yZWNpcGVzLXN1cHBvcnQvZ251cGcvZ251cGdfMi41LjI0LmJiIGIvbWV0
YS9yZWNpcGVzLXN1cHBvcnQvZ251cGcvZ251cGdfMi41LjI1LmJiCnNpbWlsYXJpdHkgaW5kZXgg
OTclCnJlbmFtZSBmcm9tIG1ldGEvcmVjaXBlcy1zdXBwb3J0L2dudXBnL2dudXBnXzIuNS4yNC5i
YgpyZW5hbWUgdG8gbWV0YS9yZWNpcGVzLXN1cHBvcnQvZ251cGcvZ251cGdfMi41LjI1LmJiCmlu
ZGV4IDNlNTYyMjUwZDcuLmNlNzZjYjE0YmUgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1zdXBw
b3J0L2dudXBnL2dudXBnXzIuNS4yNC5iYgorKysgYi9tZXRhL3JlY2lwZXMtc3VwcG9ydC9nbnVw
Zy9nbnVwZ18yLjUuMjUuYmIKQEAgLTI1LDcgKzI1LDcgQEAgU1JDX1VSSTphcHBlbmQ6Y2xhc3Mt
bmF0aXZlID0gIiBmaWxlOi8vMDAwMS1jb25maWd1cmUuYWMtdXNlLWEtY3VzdG9tLXZhbHVlLWZv
ci0KICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgZmlsZTovL3JlbG9jYXRlLnBhdGNo
IgogU1JDX1VSSTphcHBlbmQ6Y2xhc3MtbmF0aXZlc2RrID0gIiBmaWxlOi8vcmVsb2NhdGUucGF0
Y2giCiAKLVNSQ19VUklbc2hhMjU2c3VtXSA9ICJiZjE0OWQwMWEyYjlmY2MwZTQ1ODliOGFlODY5
N2QzZDVjNTU3ZWE0OGVkOTVhM2ZhNTVkZDNiMTE4N2U2MDM5IgorU1JDX1VSSVtzaGEyNTZzdW1d
ID0gImNiOTJmOWRkNDgxNWQyMjA2NjgyYTBlYjkzZTlkZWM4ODRjZjliY2VhZDM3NGFlNmE3Y2E5
MWRmOWYyNTAwOTEiCiAKIEVYVFJBX09FQ09ORiA9ICItLWRpc2FibGUtbGRhcCBcCiAJCS0tZGlz
YWJsZS1jY2lkLWRyaXZlciBcCi0tIAoyLjQ3LjEKCg==

--===============2247575986918603948==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/gnupg/gnupg-dbg: PKGV changed from 2.5.24 [default] to 2.5.25 [default]
packages/x86-64-v3-poky-linux/gnupg/gnupg-dbg: PKGSIZE changed from 22589520 to 22694144 (+0%)
packages/x86-64-v3-poky-linux/gnupg/gnupg-dbg: PV changed from "2.5.24" to "2.5.25"
packages/x86-64-v3-poky-linux/gnupg/gnupg-dev: PKGV changed from 2.5.24 [default] to 2.5.25 [default]
packages/x86-64-v3-poky-linux/gnupg/gnupg-dev: PV changed from "2.5.24" to "2.5.25"
packages/x86-64-v3-poky-linux/gnupg/gnupg-doc: PKGV changed from 2.5.24 [default] to 2.5.25 [default]
packages/x86-64-v3-poky-linux/gnupg/gnupg-doc: PV changed from "2.5.24" to "2.5.25"
packages/x86-64-v3-poky-linux/gnupg/gnupg-gpg: PKGV changed from 2.5.24 [default] to 2.5.25 [default]
packages/x86-64-v3-poky-linux/gnupg/gnupg-gpg: PKGSIZE changed from 1793192 to 1805512 (+1%)
packages/x86-64-v3-poky-linux/gnupg/gnupg-gpg: PV changed from "2.5.24" to "2.5.25"
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-ca: PKGV changed from 2.5.24 [default] to 2.5.25 [default]
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-ca: PV changed from "2.5.24" to "2.5.25"
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-cs: PKGV changed from 2.5.24 [default] to 2.5.25 [default]
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-cs: PKGSIZE changed from 240953 to 244652 (+2%)
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-cs: PV changed from "2.5.24" to "2.5.25"
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-da: PKGV changed from 2.5.24 [default] to 2.5.25 [default]
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-da: PKGSIZE changed from 130594 to 129847 (-1%)
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-da: PV changed from "2.5.24" to "2.5.25"
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-de: PKGV changed from 2.5.24 [default] to 2.5.25 [default]
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-de: PKGSIZE changed from 249329 to 248368 (-0%)
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-de: PV changed from "2.5.24" to "2.5.25"
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-el: PKGV changed from 2.5.24 [default] to 2.5.25 [default]
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-el: PV changed from "2.5.24" to "2.5.25"
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-en+boldquot: PKGV changed from 2.5.24 [default] to 2.5.25 [default]
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-en+boldquot: PKGSIZE changed from 227099 to 226593 (-0%)
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-en+boldquot: PV changed from "2.5.24" to "2.5.25"
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-en+quot: PKGV changed from 2.5.24 [default] to 2.5.25 [default]
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-en+quot: PKGSIZE changed from 224683 to 224177 (-0%)
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-en+quot: PV changed from "2.5.24" to "2.5.25"
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-eo: PKGV changed from 2.5.24 [default] to 2.5.25 [default]
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-eo: PV changed from "2.5.24" to "2.5.25"
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-es: PKGV changed from 2.5.24 [default] to 2.5.25 [default]
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-es: PKGSIZE changed from 213743 to 212950 (-0%)
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-es: PV changed from "2.5.24" to "2.5.25"
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-et: PKGV changed from 2.5.24 [default] to 2.5.25 [default]
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-et: PV changed from "2.5.24" to "2.5.25"
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-fi: PKGV changed from 2.5.24 [default] to 2.5.25 [default]
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-fi: PV changed from "2.5.24" to "2.5.25"
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-fr: PKGV changed from 2.5.24 [default] to 2.5.25 [default]
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-fr: PKGSIZE changed from 253276 to 252143 (-0%)
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-fr: PV changed from "2.5.24" to "2.5.25"
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-gl: PKGV changed from 2.5.24 [default] to 2.5.25 [default]
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-gl: PV changed from "2.5.24" to "2.5.25"
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-hu: PKGV changed from 2.5.24 [default] to 2.5.25 [default]
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-hu: PV changed from "2.5.24" to "2.5.25"
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-id: PKGV changed from 2.5.24 [default] to 2.5.25 [default]
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-id: PV changed from "2.5.24" to "2.5.25"
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-it: PKGV changed from 2.5.24 [default] to 2.5.25 [default]
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-it: PKGSIZE changed from 234794 to 233829 (-0%)
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-it: PV changed from "2.5.24" to "2.5.25"
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-ja: PKGV changed from 2.5.24 [default] to 2.5.25 [default]
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-ja: PKGSIZE changed from 256410 to 255671 (-0%)
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-ja: PV changed from "2.5.24" to "2.5.25"
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-ka: PKGV changed from 2.5.24 [default] to 2.5.25 [default]
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-ka: PKGSIZE changed from 205256 to 203952 (-1%)
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-ka: PV changed from "2.5.24" to "2.5.25"
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-nb: PKGV changed from 2.5.24 [default] to 2.5.25 [default]
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-nb: PKGSIZE changed from 208882 to 208136 (-0%)
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-nb: PV changed from "2.5.24" to "2.5.25"
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-nl: PKGV changed from 2.5.24 [default] to 2.5.25 [default]
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-nl: PKGSIZE changed from 248362 to 247365 (-0%)
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-nl: PV changed from "2.5.24" to "2.5.25"
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-pl: PKGV changed from 2.5.24 [default] to 2.5.25 [default]
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-pl: PKGSIZE changed from 243695 to 242727 (-0%)
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-pl: PV changed from "2.5.24" to "2.5.25"
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-pt: PKGV changed from 2.5.24 [default] to 2.5.25 [default]
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-pt: PKGSIZE changed from 239436 to 238557 (-0%)
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-pt: PV changed from "2.5.24" to "2.5.25"
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-ro: PKGV changed from 2.5.24 [default] to 2.5.25 [default]
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-ro: PKGSIZE changed from 82389 to 82278 (-0%)
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-ro: PV changed from "2.5.24" to "2.5.25"
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-ru: PKGV changed from 2.5.24 [default] to 2.5.25 [default]
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-ru: PKGSIZE changed from 288312 to 287125 (-0%)
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-ru: PV changed from "2.5.24" to "2.5.25"
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-sk: PKGV changed from 2.5.24 [default] to 2.5.25 [default]
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-sk: PV changed from "2.5.24" to "2.5.25"
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-sv: PKGV changed from 2.5.24 [default] to 2.5.25 [default]
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-sv: PKGSIZE changed from 238067 to 237038 (-0%)
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-sv: PV changed from "2.5.24" to "2.5.25"
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-tr: PKGV changed from 2.5.24 [default] to 2.5.25 [default]
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-tr: PKGSIZE changed from 241870 to 240920 (-0%)
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-tr: PV changed from "2.5.24" to "2.5.25"
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-uk: PKGV changed from 2.5.24 [default] to 2.5.25 [default]
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-uk: PKGSIZE changed from 293603 to 292441 (-0%)
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-uk: PV changed from "2.5.24" to "2.5.25"
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-zh-cn: PKGV changed from 2.5.24 [default] to 2.5.25 [default]
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-zh-cn: PKGSIZE changed from 218941 to 218010 (-0%)
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-zh-cn: PV changed from "2.5.24" to "2.5.25"
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-zh-tw: PKGV changed from 2.5.24 [default] to 2.5.25 [default]
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-zh-tw: PKGSIZE changed from 219290 to 218294 (-0%)
packages/x86-64-v3-poky-linux/gnupg/gnupg-locale-zh-tw: PV changed from "2.5.24" to "2.5.25"
packages/x86-64-v3-poky-linux/gnupg/gnupg-src: FILELIST: directory renamed /usr/src/debug/gnupg/2.5.24/dirmngr -> /usr/src/debug/gnupg/2.5.25/dirmngr, directory renamed /usr/src/debug/gnupg/2.5.24/g10 -> /usr/src/debug/gnupg/2.5.25/g10, directory renamed /usr/src/debug/gnupg/2.5.24/regexp -> /usr/src/debug/gnupg/2.5.25/regexp, directory renamed /usr/src/debug/gnupg/2.5.24/kbx -> /usr/src/debug/gnupg/2.5.25/kbx, directory renamed /usr/src/debug/gnupg/2.5.24/tools -> /usr/src/debug/gnupg/2.5.25/tools, directory renamed /usr/src/debug/gnupg/2.5.24/agent -> /usr/src/debug/gnupg/2.5.25/agent, directory renamed /usr/src/debug/gnupg/2.5.24/scd -> /usr/src/debug/gnupg/2.5.25/scd, removed "/usr/src/debug/gnupg/2.5.24/common/sysutils.h /usr/src/debug/gnupg/2.5.24/common/sysutils.c /usr/src/debug/gnupg/2.5.24/common/openpgp-fpr.c /usr/src/debug/gnupg/2.5.24/common/status.c /usr/src/debug/gnupg/2.5.24/common/status.h /usr/src/debug/gnupg/2.5.24/sm/delete.c /usr/src/debug/gnupg/2.5.24/common/stat
 us-codes.h /usr/src/debug/gnupg/2.5.24/common/exechelp-posix.c /usr/src/debug/gnupg/2.5.24/common/i18n.c /usr/src/debug/gnupg/2.5.24/common/init.c /usr/src/debug/gnupg/2.5.24/common/localename.c /usr/src/debug/gnupg/2.5.24/common/zb32.c /usr/src/debug/gnupg/2.5.24/sm/misc.c /usr/src/debug/gnupg/2.5.24/common/i18n.h /usr/src/debug/gnupg/2.5.24/common/init.h /usr/src/debug/gnupg/2.5.24/common/util.h /usr/src/debug/gnupg/2.5.24/common/dotlock.h /usr/src/debug/gnupg/2.5.24/common/zb32.h /usr/src/debug/gnupg/2.5.24/common/exectool.c /usr/src/debug/gnupg/2.5.24/sm/decrypt.c /usr/src/debug/gnupg/2.5.24/common/server-help.h /usr/src/debug/gnupg/2.5.24/common/exechelp.h /usr/src/debug/gnupg/2.5.24/common/mischelp.h /usr/src/debug/gnupg/2.5.24/common/exectool.h /usr/src/debug/gnupg/2.5.24/common/dotlock.c /usr/src/debug/gnupg/2.5.24/common/tlv-parser.c /usr/src/debug/gnupg/2.5.24/common/mischelp.c /usr/src/debug/gnupg/2.5.24/sm/sign.c /usr/src/debug/gnupg/2.5.24/common/server-help.c /usr/src/
 debug/gnupg/2.5.24/common/userids.c /usr/src/debug/gnupg/2.5.24/common/userids.h /usr/src/debug/gnupg/2.5.24/sm/certreqgen.c /usr/src/debug/gnupg/2.5.24/sm/fingerprint.c /usr/src/debug/gnupg/2.5.24/sm/call-agent.c /usr/src/debug/gnupg/2.5.24/common/openpgpdefs.h /usr/src/debug/gnupg/2.5.24/common/mapstrings.c /usr/src/debug/gnupg/2.5.24/sm/certdump.c /usr/src/debug/gnupg/2.5.24/sm/certlist.c /usr/src/debug/gnupg/2.5.24/common/homedir.c /usr/src/debug/gnupg/2.5.24/sm/certchain.c /usr/src/debug/gnupg/2.5.24/sm/certcheck.c /usr/src/debug/gnupg/2.5.24/common/openpgp-s2k.c /usr/src/debug/gnupg/2.5.24/sm/minip12.h /usr/src/debug/gnupg/2.5.24/common/simple-pwquery.h /usr/src/debug/gnupg/2.5.24/common/compliance.h /usr/src/debug/gnupg/2.5.24/common/simple-pwquery.c /usr/src/debug/gnupg/2.5.24/sm/minip12.c /usr/src/debug/gnupg/2.5.24/common/compliance.c /usr/src/debug/gnupg/2.5.24/sm/keydb.c /usr/src/debug/gnupg/2.5.24/sm/keydb.h /usr/src/debug/gnupg/2.5.24/sm/server.c /usr/src/debug/gnupg/2
 .5.24/common/gettime.h /usr/src/debug/gnupg/2.5.24/sm/passphrase.c /usr/src/debug/gnupg/2.5.24/common/gettime.c /usr/src/debug/gnupg/2.5.24/sm/passphrase.h /usr/src/debug/gnupg/2.5.24/common/pkscreening.c /usr/src/debug/gnupg/2.5.24/common/pkscreening.h /usr/src/debug/gnupg/2.5.24/common/strlist.c /usr/src/debug/gnupg/2.5.24/common/comopt.h /usr/src/debug/gnupg/2.5.24/common/tlv.h /usr/src/debug/gnupg/2.5.24/common/tlv-builder.c /usr/src/debug/gnupg/2.5.24/common/tlv.c /usr/src/debug/gnupg/2.5.24/common/comopt.c /usr/src/debug/gnupg/2.5.24/common/strlist.h /usr/src/debug/gnupg/2.5.24/common/kem.c /usr/src/debug/gnupg/2.5.24/common/mbox-util.c /usr/src/debug/gnupg/2.5.24/common/mbox-util.h /usr/src/debug/gnupg/2.5.24/common/iobuf.h /usr/src/debug/gnupg/2.5.24/common/audit.h /usr/src/debug/gnupg/2.5.24/common/ttyio.h /usr/src/debug/gnupg/2.5.24/common/types.h /usr/src/debug/gnupg/2.5.24/common/sexp-parse.h /usr/src/debug/gnupg/2.5.24/sm/encrypt.c /usr/src/debug/gnupg/2.5.24/sm/import.
 c /usr/src/debug/gnupg/2.5.24/common/audit.c /usr/src/debug/gnupg/2.5.24/common/helpfile.c /usr/src/debug/gnupg/2.5.24/common/iobuf.c /usr/src/debug/gnupg/2.5.24/common/ttyio.c /usr/src/debug/gnupg/2.5.24/common/yesno.c /usr/src/debug/gnupg/2.5.24/common/asshelp2.c /usr/src/debug/gnupg/2.5.24/common/ksba-io-support.c /usr/src/debug/gnupg/2.5.24/common/common-defs.h /usr/src/debug/gnupg/2.5.24/common/ksba-io-support.h /usr/src/debug/gnupg/2.5.24/common/host2net.h /usr/src/debug/gnupg/2.5.24/sm/gpgsm.h /usr/src/debug/gnupg/2.5.24/common/asshelp.c /usr/src/debug/gnupg/2.5.24/sm/export.c /usr/src/debug/gnupg/2.5.24/sm/gpgsm.c /usr/src/debug/gnupg/2.5.24/common/asshelp.h /usr/src/debug/gnupg/2.5.24/common/session-env.h /usr/src/debug/gnupg/2.5.24/common/session-env.c /usr/src/debug/gnupg/2.5.24/common/membuf.h /usr/src/debug/gnupg/2.5.24/common/name-value.h /usr/src/debug/gnupg/2.5.24/common/membuf.c /usr/src/debug/gnupg/2.5.24/common/name-value.c /usr/src/debug/gnupg/2.5.24/common/conve
 rt.c /usr/src/debug/gnupg/2.5.24/common/logging.h /usr/src/debug/gnupg/2.5.24/common/stringhelp.c /usr/src/debug/gnupg/2.5.24/common/utilproto.h /usr/src/debug/gnupg/2.5.24/common/stringhelp.h /usr/src/debug/gnupg/2.5.24/sm/verify.c /usr/src/debug/gnupg/2.5.24/common/fwddecl.h /usr/src/debug/gnupg/2.5.24/common/get-passphrase.h /usr/src/debug/gnupg/2.5.24/common/sexputil.c /usr/src/debug/gnupg/2.5.24/common/ccparray.h /usr/src/debug/gnupg/2.5.24/common/get-passphrase.c /usr/src/debug/gnupg/2.5.24/common/ccparray.c /usr/src/debug/gnupg/2.5.24/common/agent-opt.c /usr/src/debug/gnupg/2.5.24/common/utf8conv.h /usr/src/debug/gnupg/2.5.24/common/audit-events.h /usr/src/debug/gnupg/2.5.24/common/utf8conv.c /usr/src/debug/gnupg/2.5.24/common/recsel.c /usr/src/debug/gnupg/2.5.24/common/signal.c /usr/src/debug/gnupg/2.5.24/common/openpgp-oid.c /usr/src/debug/gnupg/2.5.24/common/recsel.h /usr/src/debug/gnupg/2.5.24/common/xreadline.c /usr/src/debug/gnupg/2.5.24/sm/call-dirmngr.c /usr/src/debug
 /gnupg/2.5.24/common/ssh-utils.c /usr/src/debug/gnupg/2.5.24/sm/qualified.c /usr/src/debug/gnupg/2.5.24/common/shareddefs.h /usr/src/debug/gnupg/2.5.24/common/ssh-utils.h /usr/src/debug/gnupg/2.5.24/common/miscellaneous.c /usr/src/debug/gnupg/2.5.24/sm/certreqgen-ui.c /usr/src/debug/gnupg/2.5.24/common/percent.c /usr/src/debug/gnupg/2.5.24/common/xasprintf.c /usr/src/debug/gnupg/2.5.24/sm/keylist.c /usr/src/debug/gnupg/2.5.24/common/gpgrlhelp.c", added "/usr/src/debug/gnupg/2.5.25/common/sysutils.h /usr/src/debug/gnupg/2.5.25/common/sysutils.c /usr/src/debug/gnupg/2.5.25/common/openpgp-fpr.c /usr/src/debug/gnupg/2.5.25/common/status.c /usr/src/debug/gnupg/2.5.25/common/status.h /usr/src/debug/gnupg/2.5.25/sm/delete.c /usr/src/debug/gnupg/2.5.25/common/status-codes.h /usr/src/debug/gnupg/2.5.25/common/exechelp-posix.c /usr/src/debug/gnupg/2.5.25/common/i18n.c /usr/src/debug/gnupg/2.5.25/common/init.c /usr/src/debug/gnupg/2.5.25/common/localename.c /usr/src/debug/gnupg/2.5.25/common/z
 b32.c /usr/src/debug/gnupg/2.5.25/sm/misc.c /usr/src/debug/gnupg/2.5.25/common/i18n.h /usr/src/debug/gnupg/2.5.25/common/init.h /usr/src/debug/gnupg/2.5.25/common/util.h /usr/src/debug/gnupg/2.5.25/common/dotlock.h /usr/src/debug/gnupg/2.5.25/common/zb32.h /usr/src/debug/gnupg/2.5.25/common/exectool.c /usr/src/debug/gnupg/2.5.25/sm/decrypt.c /usr/src/debug/gnupg/2.5.25/common/server-help.h /usr/src/debug/gnupg/2.5.25/common/exechelp.h /usr/src/debug/gnupg/2.5.25/common/mischelp.h /usr/src/debug/gnupg/2.5.25/common/exectool.h /usr/src/debug/gnupg/2.5.25/common/dotlock.c /usr/src/debug/gnupg/2.5.25/common/tlv-parser.c /usr/src/debug/gnupg/2.5.25/common/mischelp.c /usr/src/debug/gnupg/2.5.25/sm/sign.c /usr/src/debug/gnupg/2.5.25/common/server-help.c /usr/src/debug/gnupg/2.5.25/common/userids.c /usr/src/debug/gnupg/2.5.25/common/userids.h /usr/src/debug/gnupg/2.5.25/sm/certreqgen.c /usr/src/debug/gnupg/2.5.25/sm/fingerprint.c /usr/src/debug/gnupg/2.5.25/sm/call-agent.c /usr/src/debug/gn
 upg/2.5.25/common/openpgpdefs.h /usr/src/debug/gnupg/2.5.25/common/mapstrings.c /usr/src/debug/gnupg/2.5.25/sm/certdump.c /usr/src/debug/gnupg/2.5.25/sm/certlist.c /usr/src/debug/gnupg/2.5.25/common/homedir.c /usr/src/debug/gnupg/2.5.25/sm/certchain.c /usr/src/debug/gnupg/2.5.25/sm/certcheck.c /usr/src/debug/gnupg/2.5.25/sm/decrypt-kem.c /usr/src/debug/gnupg/2.5.25/common/openpgp-s2k.c /usr/src/debug/gnupg/2.5.25/sm/encrypt-kem.c /usr/src/debug/gnupg/2.5.25/sm/minip12.h /usr/src/debug/gnupg/2.5.25/common/simple-pwquery.h /usr/src/debug/gnupg/2.5.25/common/compliance.h /usr/src/debug/gnupg/2.5.25/common/simple-pwquery.c /usr/src/debug/gnupg/2.5.25/sm/minip12.c /usr/src/debug/gnupg/2.5.25/common/compliance.c /usr/src/debug/gnupg/2.5.25/sm/keydb.c /usr/src/debug/gnupg/2.5.25/sm/keydb.h /usr/src/debug/gnupg/2.5.25/sm/server.c /usr/src/debug/gnupg/2.5.25/common/gettime.h /usr/src/debug/gnupg/2.5.25/sm/passphrase.c /usr/src/debug/gnupg/2.5.25/common/gettime.c /usr/src/debug/gnupg/2.5.25/s
 m/passphrase.h /usr/src/debug/gnupg/2.5.25/common/pkscreening.c /usr/src/debug/gnupg/2.5.25/common/pkscreening.h /usr/src/debug/gnupg/2.5.25/common/strlist.c /usr/src/debug/gnupg/2.5.25/common/comopt.h /usr/src/debug/gnupg/2.5.25/common/tlv.h /usr/src/debug/gnupg/2.5.25/common/tlv-builder.c /usr/src/debug/gnupg/2.5.25/common/tlv.c /usr/src/debug/gnupg/2.5.25/common/comopt.c /usr/src/debug/gnupg/2.5.25/common/strlist.h /usr/src/debug/gnupg/2.5.25/common/kem.c /usr/src/debug/gnupg/2.5.25/common/mbox-util.c /usr/src/debug/gnupg/2.5.25/common/mbox-util.h /usr/src/debug/gnupg/2.5.25/common/types.h /usr/src/debug/gnupg/2.5.25/common/iobuf.h /usr/src/debug/gnupg/2.5.25/common/audit.h /usr/src/debug/gnupg/2.5.25/common/ttyio.h /usr/src/debug/gnupg/2.5.25/common/sexp-parse.h /usr/src/debug/gnupg/2.5.25/sm/encrypt.c /usr/src/debug/gnupg/2.5.25/sm/import.c /usr/src/debug/gnupg/2.5.25/common/audit.c /usr/src/debug/gnupg/2.5.25/common/helpfile.c /usr/src/debug/gnupg/2.5.25/common/iobuf.c /usr/sr
 c/debug/gnupg/2.5.25/common/ttyio.c /usr/src/debug/gnupg/2.5.25/common/yesno.c /usr/src/debug/gnupg/2.5.25/common/asshelp2.c /usr/src/debug/gnupg/2.5.25/common/ksba-io-support.c /usr/src/debug/gnupg/2.5.25/common/common-defs.h /usr/src/debug/gnupg/2.5.25/common/ksba-io-support.h /usr/src/debug/gnupg/2.5.25/common/host2net.h /usr/src/debug/gnupg/2.5.25/sm/gpgsm.h /usr/src/debug/gnupg/2.5.25/common/asshelp.c /usr/src/debug/gnupg/2.5.25/sm/export.c /usr/src/debug/gnupg/2.5.25/sm/gpgsm.c /usr/src/debug/gnupg/2.5.25/common/asshelp.h /usr/src/debug/gnupg/2.5.25/common/kemhelp.h /usr/src/debug/gnupg/2.5.25/common/session-env.h /usr/src/debug/gnupg/2.5.25/common/session-env.c /usr/src/debug/gnupg/2.5.25/common/membuf.h /usr/src/debug/gnupg/2.5.25/common/name-value.h /usr/src/debug/gnupg/2.5.25/common/membuf.c /usr/src/debug/gnupg/2.5.25/common/name-value.c /usr/src/debug/gnupg/2.5.25/common/convert.c /usr/src/debug/gnupg/2.5.25/common/logging.h /usr/src/debug/gnupg/2.5.25/common/stringhelp.
 c /usr/src/debug/gnupg/2.5.25/common/utilproto.h /usr/src/debug/gnupg/2.5.25/common/stringhelp.h /usr/src/debug/gnupg/2.5.25/sm/verify.c /usr/src/debug/gnupg/2.5.25/common/fwddecl.h /usr/src/debug/gnupg/2.5.25/common/get-passphrase.h /usr/src/debug/gnupg/2.5.25/common/sexputil.c /usr/src/debug/gnupg/2.5.25/common/ccparray.h /usr/src/debug/gnupg/2.5.25/common/get-passphrase.c /usr/src/debug/gnupg/2.5.25/common/ccparray.c /usr/src/debug/gnupg/2.5.25/common/agent-opt.c /usr/src/debug/gnupg/2.5.25/common/utf8conv.h /usr/src/debug/gnupg/2.5.25/common/audit-events.h /usr/src/debug/gnupg/2.5.25/common/utf8conv.c /usr/src/debug/gnupg/2.5.25/common/recsel.c /usr/src/debug/gnupg/2.5.25/common/signal.c /usr/src/debug/gnupg/2.5.25/common/openpgp-oid.c /usr/src/debug/gnupg/2.5.25/common/recsel.h /usr/src/debug/gnupg/2.5.25/common/xreadline.c /usr/src/debug/gnupg/2.5.25/sm/call-dirmngr.c /usr/src/debug/gnupg/2.5.25/common/ssh-utils.c /usr/src/debug/gnupg/2.5.25/sm/qualified.c /usr/src/debug/gnupg
 /2.5.25/common/shareddefs.h /usr/src/debug/gnupg/2.5.25/common/ssh-utils.h /usr/src/debug/gnupg/2.5.25/common/miscellaneous.c /usr/src/debug/gnupg/2.5.25/sm/certreqgen-ui.c /usr/src/debug/gnupg/2.5.25/common/percent.c /usr/src/debug/gnupg/2.5.25/common/xasprintf.c /usr/src/debug/gnupg/2.5.25/sm/keylist.c /usr/src/debug/gnupg/2.5.25/common/gpgrlhelp.c"
packages/x86-64-v3-poky-linux/gnupg/gnupg-src: PKGV changed from 2.5.24 [default] to 2.5.25 [default]
packages/x86-64-v3-poky-linux/gnupg/gnupg-src: PKGSIZE changed from 9296473 to 9388014 (+1%)
packages/x86-64-v3-poky-linux/gnupg/gnupg-src: PV changed from "2.5.24" to "2.5.25"
packages/x86-64-v3-poky-linux/gnupg/gnupg-staticdev: PKGV changed from 2.5.24 [default] to 2.5.25 [default]
packages/x86-64-v3-poky-linux/gnupg/gnupg-staticdev: PV changed from "2.5.24" to "2.5.25"
packages/x86-64-v3-poky-linux/gnupg/gnupg: PKGV changed from 2.5.24 [default] to 2.5.25 [default]
packages/x86-64-v3-poky-linux/gnupg/gnupg: PKGSIZE changed from 4815985 to 4848817 (+1%)
packages/x86-64-v3-poky-linux/gnupg/gnupg: PV changed from "2.5.24" to "2.5.25"
packages/x86-64-v3-poky-linux/gnupg: PKGV changed from 2.5.24 [default] to 2.5.25 [default]
packages/x86-64-v3-poky-linux/gnupg: PV changed from "2.5.24" to "2.5.25"
packages/x86-64-v3-poky-linux/gnupg: SRC_URI changed from "https://www.gnupg.org/ftp/gcrypt/gnupg/gnupg-2.5.24.tar.bz2 file://0002-use-pkgconfig-instead-of-npth-config.patch file://0001-Woverride-init-is-not-needed-with-gcc-9.patch" to "https://www.gnupg.org/ftp/gcrypt/gnupg/gnupg-2.5.25.tar.bz2 file://0002-use-pkgconfig-instead-of-npth-config.patch file://0001-Woverride-init-is-not-needed-with-gcc-9.patch"

--===============2247575986918603948==--
