Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.103418.1797350475135391200
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 08:01:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=WsAiREpH;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.51, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-492690dd5daso773963f8f.1
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 08:01:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797350473; x=1797955273; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=67VjST4KrBqAI5krxVj7Ig/AxVC/8UcGkRO4XII5TFc=;
        b=WsAiREpHLVO3qbdrg2QiWAdt/tvG7Hyr1AUB1fxSUV4tntDuBP5HIhSz/DNb+QwgmN
         ARaguTL169ploqjRYIH9O4YxgScI75aCNZ46Hgd7YOf/4ZhZXFflGhIqH/N6dz430HKL
         5/lYsL9vxK8UKxMo3IZ4ojICEkoWk2cfmeLnQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797350473; x=1797955273;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=67VjST4KrBqAI5krxVj7Ig/AxVC/8UcGkRO4XII5TFc=;
        b=xRI7aYAvSYuae6btnqIPOOEOKA/UykGG4vbXHbKOgKwq/6/u/YoRZFF7Vz4/c4ebtQ
         KxoWopEwKV1hRAy6wPBTHsQrJxc1bFLFMs6dOJilnL0Y+Os/E8QThLMC4zkwkE6aK0Pt
         ocrb4cEB8ylPqUrz2KMJItvbmORJM04I06x1sqmRhmqWYakFWbzLK6WnF51+5yS3PrUU
         /zCy5ZZbHXC2lHMDObTBOeBahiGg2DWf+/IeizmRgxD9EofrjVWGJidG7kryPQNjuvQ4
         EG4I8A5+cQlNLK/95uPfBkbHuGZlogCPXFdI/SZKJ07v4drWbFjepGLPP/nAp1egKYa2
         qa3A==
X-Gm-Message-State: AB4q+uGZmqZN5Dte+GguBkZwRkxdsz0mt5pt721V2qSH7ueVaK83/atb
	/OmckFVqQTzYJrjH2ASKu31Dz1NDb6IZdvjmqkkhj2Nw5EwH66izMO0t0GMCU8+2LRnMUhsErJB
	z+Ra+Ulw=
X-Gm-Gg: AZFdTZfrcebvxxZneXVq3Obp38SsfKLr/MEmsQFhthF/0e5CKHQgBRnf8ubRMzT5yxL
	sAzPqUUPAyMxJ5pWXdaCED8pV9voHNFIHLOK9Nbc3+IPuXx5IS6DBdIhSJbkYCsrSCskFEsxc+R
	wPTOHfhNMR3vk/OWY7f+3B1HD5uI0z6cK99DegjxLBN+HluVJH1yMb/wpZJeqGbx62jTJ2h+PdL
	cYvYgNO+LdIqSaF1v3SAlcWkcX9xerNBkCtdP8f5TWTEphIB1hsjRha3ZL7IeBSaRLecs5UIYt4
	gn26sNxPA7hBoPHYiDwXFB29PcWK534cbS67bNZz0EpePdnBULtE11fbG09JtRzzAnKYyEz8fIO
	PUN2hFcfLnocgVxBbW4KGBBjVuR+mNIpVpjp+L88iMKf9W4+c42D91rEmbeEbWlkwTC6VHCCa+a
	Zmr3lyLRP7I0YenrmUcvFrH572XGgxHf6bKagapPuQI8qxrVD5QMgY7iB+iQBk12LF6ICTI8Tlq
	VPv4x9p3JnJ8OXJTqgFczfaQ88wCJy/ieum+KRasj9ZWBrazZfThDwUQMfJjb2XacT3wjhKcYPl
	AMRT88iYgbxVghv8XdAf6NH2ApRo20A3IV8xtM6vpLUVghm+gksrYA3/f6fs3EZM6qV22nhn3Nn
	B/Q==
X-Received: by 2002:a5d:588d:0:b0:4ab:6077:32a5 with SMTP id ffacd0b85a97d-4e5588f3344mr17914500f8f.30.1797350473172;
        Tue, 15 Dec 2026 08:01:13 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:bee:5c92:494d:deb6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e42947bsm4419846f8f.16.2026.12.15.08.01.12
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:01:12 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 1/6] classes/lib: Use bb.utils.to_boolean() for the SPDX variables
Date: Tue, 15 Dec 2026 16:01:06 +0000
Message-ID: <20261215160111.477877-1-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 16:01:23 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252913
Content-Type: text/plain; charset="utf-8"

We now have boolean type support so convert the boolean variables
to accept boolean values.

These changes show how to adapt code to transition to bool values.
to_boolean() conversions are added for now, which accept both boolean values
and the other style string ones. In due course we can then swap the accesses
to d.getBool().

This coverts SPDX_INCLUDE_SOURCES, SPDX_INCLUDE_COMPILED_SOURCES, SPDX_PRETTY,
SPDX_INCLUDE_BITBAKE_PARENT_BUILD and SPDX_INCLUDE_BUILD_VARIABLES.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta/classes/spdx-common.bbclass | 4 ++--
 meta/lib/oe/sbom30.py            | 6 +++---
 meta/lib/oe/spdx30_tasks.py      | 6 +++---
 3 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/meta/classes/spdx-common.bbclass b/meta/classes/spdx-common.bbclass
index 13839aac3a8..222c1b8fbec 100644
--- a/meta/classes/spdx-common.bbclass
+++ b/meta/classes/spdx-common.bbclass
@@ -92,7 +92,7 @@ SPDX_FILE_EXCLUDE_PATTERNS[doc] = "Space-separated list of Python regular \
 python () {
     from oe.cve_check import extend_cve_status
     extend_cve_status(d)
-    if d.getVar("SPDX_INCLUDE_COMPILED_SOURCES") == "1":
+    if bb.utils.to_boolean(d.getVar("SPDX_INCLUDE_COMPILED_SOURCES")):
         d.setVar("SPDX_INCLUDE_SOURCES", "1")
 }
 
@@ -100,7 +100,7 @@ def create_spdx_source_deps(d):
     import oe.spdx_common
 
     deps = []
-    if d.getVar("SPDX_INCLUDE_SOURCES") == "1":
+    if bb.utils.to_boolean(d.getVar("SPDX_INCLUDE_SOURCES")):
         pn = d.getVar('PN')
         if oe.spdx_common.is_work_shared_spdx(d) and \
            oe.spdx_common.process_sources(d):
diff --git a/meta/lib/oe/sbom30.py b/meta/lib/oe/sbom30.py
index 62e181b9706..e6fa2b3813b 100644
--- a/meta/lib/oe/sbom30.py
+++ b/meta/lib/oe/sbom30.py
@@ -848,7 +848,7 @@ class ObjectSet(oe.spdx30.SHACLObjectSet):
             )
         )
 
-        if self.d.getVar("SPDX_INCLUDE_BITBAKE_PARENT_BUILD") == "1":
+        if bb.utils.to_boolean(self.d.getVar("SPDX_INCLUDE_BITBAKE_PARENT_BUILD")):
             bitbake_build = self.import_bitbake_build()
 
             self.new_relationship(
@@ -857,7 +857,7 @@ class ObjectSet(oe.spdx30.SHACLObjectSet):
                 [build],
             )
 
-        if self.d.getVar("SPDX_INCLUDE_BUILD_VARIABLES") == "1":
+        if bb.utils.to_boolean(self.d.getVar("SPDX_INCLUDE_BUILD_VARIABLES")):
             for varname in sorted(self.d.keys()):
                 if varname.startswith("__"):
                     continue
@@ -1102,7 +1102,7 @@ def write_jsonld_doc(d, objset, dest):
 
     dest.parent.mkdir(exist_ok=True, parents=True)
 
-    if d.getVar("SPDX_PRETTY") == "1":
+    if bb.utils.to_boolean(d.getVar("SPDX_PRETTY")):
         serializer = oe.spdx30.JSONLDSerializer(
             indent=2,
         )
diff --git a/meta/lib/oe/spdx30_tasks.py b/meta/lib/oe/spdx30_tasks.py
index 8f4e3dc4fca..448910eb26d 100644
--- a/meta/lib/oe/spdx30_tasks.py
+++ b/meta/lib/oe/spdx30_tasks.py
@@ -137,7 +137,7 @@ def add_package_files(
         bb.note(f"Skip {topdir}")
         return spdx_files, set()
 
-    check_compiled_sources = d.getVar("SPDX_INCLUDE_COMPILED_SOURCES") == "1"
+    check_compiled_sources = bb.utils.to_boolean(d.getVar("SPDX_INCLUDE_COMPILED_SOURCES"), False)
     if check_compiled_sources:
         compiled_sources, types = oe.spdx_common.get_compiled_sources(d)
         bb.debug(1, f"Total compiled files: {len(compiled_sources)}")
@@ -956,7 +956,7 @@ def create_spdx(d):
     pn = d.getVar("PN")
     deploydir = Path(d.getVar("SPDXDEPLOY"))
     spdx_workdir = Path(d.getVar("SPDXWORK"))
-    include_sources = d.getVar("SPDX_INCLUDE_SOURCES") == "1"
+    include_sources = bb.utils.to_boolean(d.getVar("SPDX_INCLUDE_SOURCES"), False)
     is_native = get_is_native(d)
 
     recipe, recipe_objset = load_recipe_spdx(d)
@@ -1395,7 +1395,7 @@ def write_bitbake_spdx(d):
     invoked_by = objset.new_agent("SPDX_INVOKED_BY", add=False)
     on_behalf_of = objset.new_agent("SPDX_ON_BEHALF_OF", add=False)
 
-    if d.getVar("SPDX_INCLUDE_BITBAKE_PARENT_BUILD") == "1":
+    if bb.utils.to_boolean(d.getVar("SPDX_INCLUDE_BITBAKE_PARENT_BUILD")):
         # Since the Build objects are unique, we may as well set the creation
         # time to the current time instead of the fallback SDE
         objset.doc.creationInfo.created = datetime.now(timezone.utc)
