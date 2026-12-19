Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.19115.1797702971600860538
 for <openembedded-core@lists.openembedded.org>;
 Sat, 19 Dec 2026 09:56:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=Jo2qpQGV;
 spf=pass (domain: smile.fr, ip: 209.85.128.51, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso13967525e9.0
        for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 09:56:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797702970; x=1798307770; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=BPa5NVF9B06Ra5rkBP4fBJvVeVO0j6oTjdHs/RYddss=;
        b=Jo2qpQGVNAWM+qoQId8RjQr2y2sqKHtgdkdPC3RnYpSIfvqZjZumoTBLrX4OalasSD
         THBGVH6wTCzoH50f5ReuK7R7CHbpOhH7GxQI839pgM8Gn5LomxxA0cvv91rMinf8esdG
         N2+BwuRLRhQTfmwwHMtaDoMWWGXRkWkNFkPvMIdIGGyqAvj58ZfI3b2QudRB1UsXtSrI
         uCxFg0yQn9e9YPvJWlli9oaqJfUqcprv6tBE9/ym1egOSVjIqwWAO1Cag2lTMYv9yLW1
         9awTM0D//nyYOfsl5owe33uQjEy7BhaOzZEEhJwlh5ub9BuwZ31E61txWuJZlH6o0/mv
         uP1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797702970; x=1798307770;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BPa5NVF9B06Ra5rkBP4fBJvVeVO0j6oTjdHs/RYddss=;
        b=LV/lL6qqEUeexmdVr0klYuONmM/hMhcM2+rMFayl9r4a4Apqz7zMGl+rKdVaG54Os6
         Y5C4ul3rgE9s6y2zCUfYgG+PDhTrHTOcX4pjnjQYc/cKsSmkaP0O7ZWGNXmm1nL0GKSP
         gwB6W3cr67TYxS5msj8L30dsJbFOwEBmbUcpbQBSaJEumUZNaRvmZwKGdPbnwNvF/z9X
         ziKjTNMEoZwLdOttYNR7XqHWYcEnM/tabj4NzEccC+KmD0ZYdJTOXIuZV3wFbydV3kVR
         ww8lKCwV/K7aU94e7/Mh2XpHs7q8s7Y7395PrR+6/kjxE/HsydFsoyvbFi1v9fHYIzeB
         GKMQ==
X-Gm-Message-State: AB4q+uETbS3OASCEtbbhmyiw/E47X2RIUazu4q0SjjvTnfzxALNJLaYA
	gMXS0Lvl/ie47PxeM9vP+55Gme+gUUQ+C8x5yh/XpHW7mOnCAkadZaKM7TfgA52Hb2gz3ztLXSJ
	j0ahPHMg=
X-Gm-Gg: AZFdTZeDmhJtJGp8Q/1GW8VOLXI1ZNtaUxREAm6iyPAHRcl2DCU52pAFw3GR+GmSehV
	SbBhR01bwwianckO0JAyYNdaPi6rUCSx9g33E9meoy9pERhjF9v3pyNk9z8UDxkTvFXjDsDsK+i
	KCS1hl4PmBT1up7ERNLBtMJZaddKCCJmupjptpxWGWXOzIiPbZdXSqd+VIccpzdFlpYJGMqhLI7
	ttJe4FwNb5CoIv9O/6j6HF3A/w4EU2rvtJDSe33GP1cI7LEJjf9ou6jICJgn0Tmk73rS1rgnLdV
	jqOW0WltS5r0vF2KCgh5yMAnOpD7EejYXOjoORgnNDwqExTUpzWQuymK1/IKZ1pPIzE8U5vIK1B
	4dnoaHfrB49aM0wtBoaVFYhXjIRv54q0VCqAiJhh2xGSxWxcjum58BIjIfTRy+tIgtEn+7GAZ+t
	7+YQLV+26KTuHszYizLtRGBpoFwJEqmgHBi1ZmAz3vC+9kne7GdvoCsMqazdsjHcj/FLriWrDVu
	alxEpvoWdSlbZUebh3Iida6gnrP2yatrVHDnQ9Szv2+rgjkpNkwGT42DJU9/DWl6DawSGp65OjN
	U6gtG7KXUqzGZv6f2gwIWoJ/wKX9+p2vlOjTX1Hiwk3WLFjsbcarC1Ns5z1RqEcJVJpp92gFHwD
	j2k53omlVAPG4bpcorL2rpS+ht+Jb0I+RZbPNkrMCEIcoHkqyDcI3jJALe/Bzyql3tQIohotp
X-Received: by 2002:a05:600c:19cf:b0:4bd:8327:c400 with SMTP id 5b1f17b1804b1-4bdb257671bmr40106345e9.9.1797702970133;
        Sat, 19 Dec 2026 09:56:10 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm79451005e9.15.2026.12.19.09.56.09
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:56:09 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 07/25] python3-pyasn1: upgrade 0.6.4 -> 0.6.5
Date: Sat, 19 Dec 2026 18:54:10 +0100
Message-ID: <24e093c80a3af929a245af7bbebc30f9341a689d.1797702304.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797702304.git.yoann.congal@smile.fr>
References: <cover.1797702304.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 17:56:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253389
Content-Type: text/plain; charset="utf-8"

From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>

ChangeLog: https://github.com/pyasn1/pyasn1/blob/v0.6/CHANGES.rst#revision-065-released-26-10-2026

Revision 0.6.5, released 26-10-2026
---------------------------------------

- GHSA-mm57-4v3p-rchx: Decoded binary REAL mantissas in linear time
  instead of repeatedly shifting a growing integer and slicing the
  remaining bytes (thanks for reporting, manus-use, manus-pi, ucsurf,
  adriank31)
- GHSA-2qm8-x737-gmw5: Reassembled constructed BIT STRING fragments
  in linear time while preserving their decoded bit values, including
  intermediate fragment padding (thanks for reporting, manus-use)
- GHSA-9m75-vc3g-4x39: Reassembled constructed OCTET STRING and
  character-string fragments and indefinite-length ANY content in
  linear time. Nested constructed OCTET STRING fragments now contribute
  their decoded octets (thanks for reporting, alimony, manus-pi, adriank31)
- GHSA-fm9c-5rcf-2q5p: Bounded schemaless container type tracking
  after two distinct tag sets to prevent quadratic CPU use from
  colliding long tag IDs (thanks for reporting, droideck)

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(From OE-Core rev: 3be99337f4195aa4d005342f3098caeba78e02fc)
Signed-off-by: Peter Marko <peter.marko@siemens.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../python/{python3-pyasn1_0.6.4.bb => python3-pyasn1_0.6.5.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-pyasn1_0.6.4.bb => python3-pyasn1_0.6.5.bb} (83%)

diff --git a/meta/recipes-devtools/python/python3-pyasn1_0.6.4.bb b/meta/recipes-devtools/python/python3-pyasn1_0.6.5.bb
similarity index 83%
rename from meta/recipes-devtools/python/python3-pyasn1_0.6.4.bb
rename to meta/recipes-devtools/python/python3-pyasn1_0.6.5.bb
index 086a21ffe87..08b8255a8ff 100644
--- a/meta/recipes-devtools/python/python3-pyasn1_0.6.4.bb
+++ b/meta/recipes-devtools/python/python3-pyasn1_0.6.5.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "http://pyasn1.sourceforge.net/"
 LICENSE = "BSD-2-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE.rst;md5=190f79253908c986e6cacf380c3a5f6d"
 
-SRC_URI[sha256sum] = "9c447d8431c947fe4c8febc4ed9e760bc29011a5b01e5c74b67025bd9fb8ce81"
+SRC_URI[sha256sum] = "6b11616a6bcf3a40e635f082bb232fa57b5e0dd7f517bd7ddd69ec3794508a47"
 
 inherit pypi python_setuptools_build_meta ptest-python-pytest
 
