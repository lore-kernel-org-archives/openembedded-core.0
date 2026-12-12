Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.33973.1797077511731666806
 for <openembedded-core@lists.openembedded.org>;
 Sat, 12 Dec 2026 04:11:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=EmRIXEKU;
 spf=pass (domain: gmail.com, ip: 209.85.210.179, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so1132735b3a.0
        for <openembedded-core@lists.openembedded.org>; Sat, 12 Dec 2026 04:11:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797077511; x=1797682311; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XcHZ1bhGraiFaMP4sZjfITC1fl3Th7P7BwyIMMYuu68=;
        b=EmRIXEKUhfDVJnIsoZud4sVg6Bxwi1t+DT38BNQEl0GxMUThF4bH2QksMIg9BhYWRy
         2VY0qRAY6RU7dcq24bQ6WdXSPyj4jsheAz8Q64362nJr9MfpDo2TbRPFK+u3sm+WC6BT
         jtUrjaT5vKDrm44JCUdenbvJnug/QG+gAcZ1rhhBqa7tmsSfOu1E3+qQNifk0lh+YvNo
         lB4z1YdMwZ16i2FqxE0Tk7eRCSk+TAL3lfMIFzQJ5j74Eg7xk19V/YxFQeTCZBPsNt0q
         480l4WZ2HQ+44NwrPVoap0/fbkqrTyDhUa46E4g0wmM3alBwaxRWwYPr5ZTvtidYd5ix
         nMkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797077511; x=1797682311;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XcHZ1bhGraiFaMP4sZjfITC1fl3Th7P7BwyIMMYuu68=;
        b=mLZKQvJTtZxsqPX6Ljjrpyl3eRPEapTwofRfGIeUG4wDzgi9Cmt7ldDW1JmuzZ2WDM
         WKkPH8Qy+IytvbiVUgoIVL+lyt8AxyIeGMsGh6J7nQ0iY145HggfJxO+yCXGFsWRi5N5
         KCy+w8Zx01XlI675CTJnt5n32yRwTFZlyooY/agYn1pwbmejP/HpHuqDlpHxk8iW+9CS
         DG4/Z9MQwriEtRR6Wzzco6QZ7c2jLCO3U2T1EPG2u1/RfwAoKpXKtR9kaWUXtmvIax/J
         Xk5Tc8aod43B/k2Nydl9ty9WBppG6OGwce6PnRdG21KJmhOdHCyfqM3+21a26pV1XvdB
         2AkQ==
X-Gm-Message-State: AB4q+uHqR3QwOMoCsvCUVJccfedbw3pmWjv82NHa0t6/2Wpnr2efwq8s
	jWZt0rVpZa1cSwcqgBmAJtIZWyssu0G6+W3c2+Jc9khqAORwr+g3yTa0mOA8yw==
X-Gm-Gg: AZFdTZfe6AXvL4X9Wm/26ENxEtL1XSH3n7uggjQuIQhW5P9pKxgLEmCsPOyJizIqxUE
	maz3ko++ZDuksKmccFSElh2lTeO8V5sFInC4jxT9lMfYTqrBeHZi58Aj3nm/DynOlbiGzuz5UiT
	FsWWs5gxBRnpABjzsLVjIJ+kOzML/A+FiIqT0sbcIDsOW7tpl1d9C8XdQ8CZ8Wjz0T/gUHiOcEe
	vgl+wn4IejNdmgaTdzfT1gZYwpvpfvgwg0FHSpaQdIm5B9v/gYpV6Qrl5aaEOpLD1Qd3f+JAvF/
	yE+git7ytWl7aDWgtaLmHuI0i1lVv0t5KTidRq/R2TWOyhce2x1y1vhnn3txU3Mp8qdVZKdlrOa
	qyWUvV/NJ9NGZrTlRl0AZBN/hXs21+Z0z1oJs3irlOCXyQSQv8R8yYfs4vr+viNhxZVoDbq0UO2
	FWcc/F2CeXYyBT+xMbdZLoNJuOupJ6An2ZRdTQ3kAZYfmrsvftb+JQWxbejUUxcTMH8oM5MxbxN
	UzfumMOfDCLp4RdWC/0TVAgi1vV601eCrCVDi1efil6+ejcJF2N9RmJ5hzpUqio8y5QmhkBjcxm
	W29xjgvxELH1elj6UJQ5i0mJlvM7/ozKbLoGbCK+gY2PguXTjUxsNE3kT79Z4UWoeGLkkFrBbQU
	naBs/H5DzviZ1GLhOQesymruM5g==
X-Received: by 2002:a05:6a00:4ac4:b0:878:34d7:6a30 with SMTP id d2e1a72fcca58-8e9eb095346mr723640b3a.36.1797077511007;
        Sat, 12 Dec 2026 04:11:51 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.216.252])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea448adc28sm139774b3a.10.2026.12.12.04.11.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:11:50 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-core@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [OE-core][PATCH 3/6] gnupg: upgrade 2.5.24 -> 2.5.25
Date: Sun, 13 Dec 2026 01:11:32 +1300
Message-ID: <20261212121135.416772-3-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212121135.416772-1-ankur.tyagi85@gmail.com>
References: <20261212121135.416772-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 12 Dec 2026 12:11:54 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252697
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Changelog:
* New and extended features:
  - gpgsm: The default cipher algorithm is now AES256-GCM.  Support
    for GCM is meanwhile widely enough deployed.  We have support for
    GCM decryption since version 2.3.2 (2021-08-24).
  - gpgsm: Support for importing ML-DSA signed certificates.
  - gpgsm: Support for ML-DSA signing and verification.
  - gpgsm: Support for ML-KEM+ECC en- and decryption.  Obviously this
    is not well tested and should not yet be used for production.
  - gpgsm: Support import and export of ML-KEM composite keys.
  - gpgsm: Use AES256 and hmacWithSHA256 for pkcs#12 private key
    encryption.  The compatibility option "legacy-p12-algos" can be
    used to revert to the classic algos.
  - gpgsm: New option --passphrase.
  - gpg: Allow Kyber key generation with the transient-key flag.
  - gpg: Enable protection for the Kyber part of a composite key.
  - agent: New option --ignore-passphrase-constraints.
  - agent: Use CONFIRM --focus=ok command for SSH, card, and other
    confirmations if supported by the pinentry.
  - scd: Support AES administration keys for PIV cards.
  - scd: Support 4096 bit RSA keys for PIV cards.
  - scd: Support Ed25519 and X25519 keys for PIV cards.
  - scd: Show the holder and the key of a PIV card in the PIN prompt.
  - tpm2d: Add GETINFO command to support concurrent requests.
* Bug fixes:
  - gpg,gpgsm: Do not use the partial fileguard for /dev/null.
  - gpg: Fix import of unprotected ECDH keys.
  - gpg: Fill the curve field of a --with-colons key listing also for
    the RFC-9980 algos.
  - gpg: Fix colon listing for ietf25 and ietf27 curves.
  - gpg: Fix a memory leak in the error path of the reading code.
  - gpgv: Fix partial file handling.
  - gpgsm: Do not use CTS padding in GCM mode.
  - gpgsm: Allow a certificate using ECDSA P-521 with SHA-384.
  - agent: Make protection of the Kyber part work again after the
    introduction of the seed parameter.
  - scd: Fix pinpad handling for macOS.
  - scd: Check the PIV PIN Policy to decide about the verification.
  - tpm2d: Fix use of Esys_TRSess_SetAttributes for Intel.
  - dirmngr: Fix a possible hang on parsing a malicious DNS name.
  - gpg-auth: Use the SSH names of NIST curves in SSH key blobs.
* Other changes:
  - gpg: Change the default 'pqc' algo from kyber768_bp256 to
    kyber768_bp384.
  - gpg,gpgsm: Enable --pinentry-mode=loopback if --passphrase is
    used.
  - gpgsm: Change signing fallback hash algo from SHA1 to SHA256.
  - gpgsm: Add SKI search mode and allow for composite keygrips.
  - gpgsm: Allow weaker hash for ECC if not in a compliance mode.
    This is required for certain official PDF signatures.
  - scd,agent: Revamp the callbacks for getting the PIN.
  - scd: Allow the key import for all PIV cards not just for
    Yubikeys.
  - scd: Support the PIV administration key of the Nitrokey 3.
  - dirmngr: Use internal validate_chain for OCSP.
  - gpgconf: Make gpg option --throw-keyids available.

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 meta/recipes-support/gnupg/{gnupg_2.5.24.bb => gnupg_2.5.25.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-support/gnupg/{gnupg_2.5.24.bb => gnupg_2.5.25.bb} (97%)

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
