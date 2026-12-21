Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.51748.1797866421531780162
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 07:20:21 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=d0edr5Nf;
 spf=pass (domain: gmail.com, ip: 209.85.128.41, mailfrom: guifecha@gmail.com)
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so26428765e9.3
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 07:20:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797866420; x=1798471220; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WLoVeh5bTOlDFAfhKguJJjedjxjABb0sYIvHl1R0n7E=;
        b=d0edr5NfEUi71+OirHD+ep6yG25dNiaG8u/kpvpYoroIqY8LskTWbXJn8OgV+lHJIP
         K7qCLq1wWgBDfzk+5g2IzsDkhGpq7s+WDOnCtxYxbm7vIaM+iSlZydNqmO2ZSain7icN
         3vJ509ymbR/jtz6fgjUZ1XYVzhkb4Z9oNjY7xLBFY1+IaU388dcZp0hflupWJe+LI/iI
         zBJqeRyyMvYv0jmPqSEg3cAImNTF71PwyJyyJ38STxp+4GqYDYny7TajTF+e86tSNDQ7
         1GwcJltIjzqddBD1oPRFnCc5s2uKPkjvZ2iEf9hKim9l8yn3PxO0iez0iUihVV8KcDDn
         pGzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797866420; x=1798471220;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WLoVeh5bTOlDFAfhKguJJjedjxjABb0sYIvHl1R0n7E=;
        b=yhch8mReGkfK4Eq9N4bUL0j2BggW9jv9S7jLYTTwFmStMlBIgWLT8Xesj9e30jyoGK
         Tr1Nv1rEo7yoew+W4p16und0c+CAD+kAklRbQj5/2wYp7kSg3+vPbdjeGXyRaGuIJdSh
         FHIbhNt73p/SxEw5LDehvPyeS0NtoRK14ZhZT7EgVSh+8Zejas4ZvfVlBrk/TtNBgsSA
         s5Epcbh3JMFZhSubYDuBokcRfcTCBZNkx8Fky3528o5nLt2pu8nMDcBAAZzx407LE1Uz
         rhBVPOb3T1eoh5hiyWQJd/bzu1ZeLski2M2kyNgteBURWqJomDAIKLR13xYfNW40+JTd
         q63w==
X-Gm-Message-State: AB4q+uEdWGGrucajTsP6JVnFk/+8aTs+HuWhKupkGlMrh0f0RZFmjiV+
	iwvqAYtbRDQr+VBkXkctpAp6eTQFeKhbwwsH3lZQYmiel8f0088BmxKZrVGrXQ==
X-Gm-Gg: AZFdTZdRJOgAX3eBv5de0Dp4dZTVrqG21d2KpZM3uRcx7TRqkGlPZGjxcnnNCvhA6FI
	0lgWV2BMM/nfMJ273WTuIgaLRqRlrz6Nr8SnnfQOMCOKH6Euo/vbcxOmkbb9PTyrBzUULt5Ucuo
	IzxDBi/jmFGGw/BEbgHnpGkDbgZ6D18lIr1BSlA2INKan4RwKaTSxA0paFAFljhbYI3Zzt59qsp
	GGqqdEmcxaOnYrtZLtSYBCRUjfeUNBtg3XvgpyohPG60fSZ/hbrggMMAdbp3+YxHo7oJp5Y+KFr
	37/dnlkWUacfxdNRza6RgO45vZAtH4mBoJ902eCQr5vdlYf9KN30egPxxKkpxDZUlaEbrhFPnXy
	mxva4HHZJf5cbjF6KBkYoz749mGJCKzpw9oCsknUyljzN6kQs/mMm20Ry+z1HiMfJQ6KP7FLrpn
	dMZDQ8jWR2b4ZBQhFrdvCurnpARJN0o0yL7V4S1pU5tEZnP9V2VjzRnDbAHaCIMKnF39o3Qd1w9
	gUsFHFsl4URvVVVqTgthJ2EF5shOxyFIFwHzbnqM+qSQrELIpT8OvcaECz3sp/L9KuKrfdQqQmM
	RwHrNrFfYLP/FpjY19cGDwIauVSKoUvxGUS4fVDYodbFyV4ZE+bwKvEeXw48ccqZtGYPdcS1wTV
	pDjH/2CqlDvoILo0VXHKm2SJhwKdCTXo=
X-Received: by 2002:a05:600c:a307:b0:4bd:c9a2:a631 with SMTP id 5b1f17b1804b1-4bdc9a2abbdmr27751195e9.24.1797866419968;
        Mon, 21 Dec 2026 07:20:19 -0800 (PST)
Return-Path: <guifecha@gmail.com>
Received: from ctw-bre-004.bmw.criticaltechworks.com ([213.205.68.220])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efb1526b15sm12324201f8f.0.2026.12.21.07.20.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:20:19 -0800 (PST)
From: guilhermegssantos <guifecha@gmail.com>
X-Google-Original-From: guilhermegssantos <guilherme.gs.santos@ctw.bmwgroup.com>
To: openembedded-core@lists.openembedded.org
Cc: guilhermegssantos <guilherme.gs.santos@ctw.bmwgroup.com>
Subject: [PATCH 2/2] classes/cargo-update-recipe-crates: list each crate only once
Date: Mon, 21 Dec 2026 15:20:05 +0000
Message-ID: <20261221152005.1011666-3-guilherme.gs.santos@ctw.bmwgroup.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221152005.1011666-1-guilherme.gs.santos@ctw.bmwgroup.com>
References: <20261221152005.1011666-1-guilherme.gs.santos@ctw.bmwgroup.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 15:20:28 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253485
Content-Type: text/plain; charset="utf-8"

do_update_crates writes the crates of every Cargo.lock it finds, so a
crate present in more than one lock file ends up in SRC_URI several
times. For example, uutils-coreutils has both Cargo.lock and
fuzz/Cargo.lock, and 170 crates appear twice in its generated
crates.inc. The src-uri-bad check added in the previous patch reports
these. The regenerated uutils-coreutils crates.inc is sent separately
to meta-openembedded.

The crate fetcher stores each crate as <name>-<version>.crate in DL_DIR,
so only one of the entries is ever fetched. Skip the (name, version)
pairs already written for a previous Cargo.lock.

AI-Generated: Uses GitHub Copilot (Claude Sonnet 5.5)
Signed-off-by: guilhermegssantos <guilherme.gs.santos@ctw.bmwgroup.com>
---
 .../classes-recipe/cargo-update-recipe-crates.bbclass | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/meta/classes-recipe/cargo-update-recipe-crates.bbclass b/meta/classes-recipe/cargo-update-recipe-crates.bbclass
index 7a3b02b311..aeaad06223 100644
--- a/meta/classes-recipe/cargo-update-recipe-crates.bbclass
+++ b/meta/classes-recipe/cargo-update-recipe-crates.bbclass
@@ -25,7 +25,7 @@ CARGO_LOCK_SRC_DIR ??= "${S}"
 python do_update_crates() {
     cargo_lock_src_dir = d.getVar("CARGO_LOCK_SRC_DIR")
 
-    def get_crates(filename):
+    def get_crates(filename, seen):
         try:
             import tomllib
         except ImportError:
@@ -43,6 +43,12 @@ python do_update_crates() {
             bb.warn("Unable to find any candidate crates that use crates.io")
             return None
 
+        # The same crate can be in several Cargo.lock files, list it only once
+        crates_candidates = [c for c in crates_candidates if (c['name'], c['version']) not in seen]
+        if not crates_candidates:
+            return None
+        seen.update((c['name'], c['version']) for c in crates_candidates)
+
         # Update crates uri and their checksum, to avoid name clashing on the checksum
         # we need to rename crates with name and version to have a unique key
         cksum_list = ''
@@ -63,6 +69,7 @@ python do_update_crates() {
     crates = f"# Autogenerated with 'bitbake -c update_crates {pn}'\n\n"
 
     found = False
+    seen = set()
     for root, dirs, files in os.walk(cargo_lock_src_dir):
         # os.walk() order depends on the filesystem, sort to get a
         # reproducible output across hosts
@@ -75,7 +82,7 @@ python do_update_crates() {
         for file in files:
             if file == 'Cargo.lock':
                 cargo_lock_path = os.path.join(root, file)
-                c = get_crates(cargo_lock_path)
+                c = get_crates(cargo_lock_path, seen)
                 if c is not None:
                     crates += c
                     found = True
-- 
2.43.0

