Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.19395.1797702977475471588
 for <openembedded-core@lists.openembedded.org>;
 Sat, 19 Dec 2026 09:56:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=SXhv18Pw;
 spf=pass (domain: smile.fr, ip: 209.85.128.43, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so26911545e9.0
        for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 09:56:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797702976; x=1798307776; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QUNd7dToH13KwIVduSajCUEtaZtfSj1v/OCqnfW1RB4=;
        b=SXhv18Pwbwm9j870tf1S1aZmTB8HSLlzi2/OcpfFwPzxYeJrhv5og1MLGqJado8Jth
         Yuxhht0H+hH2yjkvj4JJwGVo1mHHtWYABUPcE+W55Q2O4f0fIPTO3H45YVHDTSPw26kA
         5mpDeDizM+xRtZqFzr0kGiy0PQSOoACxc6qXw/x3gKOPwLNpC1kOA+7AbdmfXYbICoNl
         23WRkqTQVrRjjPP+xrmdEREb/Ddr052AMMqTtGqCX2+qiE7/OJGT2nMDNIKZK57v12Fu
         UYohg71zdq3bwwUD8rQtwWqoIJZqznRTj513gxsXgw/OKDvvaN1u3+paxbykyrso42QG
         Hg3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797702976; x=1798307776;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=QUNd7dToH13KwIVduSajCUEtaZtfSj1v/OCqnfW1RB4=;
        b=VRrAgP2ZiKtNW0yiprO9gaRLJIlNSrwdHifXH6DaJyGT5e5E7J3zEPjHF+P2Sntst7
         kKkZx8w32BKoDm6Z1XAqbn0LdBkqBD425UKFW091gOiV0UpA58Wjgscm5Va5CGP0DmTH
         LnV8Ocm0kzxDJHdytT+TQkUhw170H/oQjHxZQiw+IVVtmL54efdK1t5F1h9iSM3uTgtr
         yAkzu8wgljJoFYLL2Vsov3tCXN5gjzWNXmG9JFdoR72wlBJvFlW9GAsxN1poF1+OymrT
         2AX0bseewl7jF7H4tHu0eMirUdM+Q/cW6S4MeD818Yg+YsudrygW7QKKFg4f/ZqN6RRf
         AgSw==
X-Gm-Message-State: AB4q+uE7H8e1lurBb1WtfXuO/7eQtG89FKbubKNTJDRCOUKU6eF6sy1A
	KEqLtXnBFc0+baO93CifAXJu3jTM4/JbKFXhU9Xu+4RPgk0SZykAN0iq7KVoo9aPzKq/mkuE/Fb
	JxX5rQlk=
X-Gm-Gg: AZFdTZeHgrtaIIM9dF5P/gx2SoRvPdZy1UzWaWm7lmkq50imSvsoaV9PLXeGpRF/Jg4
	5pKxyQpUmB9BOz4quP8RbFOmwWsdM8ZD/Z/S7U2DKYRF+ovm+PDw/p1YG1SFGckrqs9v+HvoVy9
	F9r5ukPW/udkxuaLngFMXVxdVOCz6OkUX3X9NS3IKw12ySFy+eob/eGh8OQwIbmBN6vsIa5NJco
	40uxLP4QbDG9oU5e92YH30h2GOBYdr4UMxXFMrCg53QGx6mVGZeBY8Gr9s6kwFVYQBfLjgDac34
	0TW1F+lCiEbDM1kk8ZORHR+3irdLPldwXoOak0rJTaKv5OeyuO/N9e2nVrnnd2f1Yr5iqOSuZ9G
	GaW8y3QoGBJ8OlKo7gACX0IgYEt2/r6K5efzOcv2DlZELKgBkB7FxEqXuFV45GsQETOqQDMa8MV
	YCoVixGJee+t1fRYxchFc/JvZbGS6Rg4VKAZ7e8AYvmTkaJGe+W3CRPyU6HEDwni+2YNtEFClLd
	0CRVToUYCDTOh2FI0haYP5xmz8Vv40lvvDlU5dAQ2zwBzDiNdvV0j3R2vooKhFMNSkZgqp5Vyvl
	hD21DO43/D5x2BAZLp7Y7RlBZUvgde2kFPn7YvoTOokNURjTp1pqKV6WsZDMz0DvJalH/oInqS9
	GFne1j+ACzYmSJrWMaXB60XMSzP895DJJNzIUBISsNqKbIkZ9gDKMBaSDeKa8ycX4sPmG1kE=
X-Received: by 2002:a05:600c:8b66:b0:4bd:ab80:92f5 with SMTP id 5b1f17b1804b1-4bdb254e0b7mr39424935e9.15.1797702975931;
        Sat, 19 Dec 2026 09:56:15 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm79451005e9.15.2026.12.19.09.56.15
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:56:15 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 17/25] spdx30: Make source download enrichment part of the task signature
Date: Sat, 19 Dec 2026 18:54:20 +0100
Message-ID: <0d1087d4c75fa951fe964521eff3b996d3d61b1e.1797702304.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797702304.git.yoann.congal@smile.fr>
References: <cover.1797702304.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 17:56:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253399
Content-Type: text/plain; charset="utf-8"

From: Stefano Tondo <stefano.tondo.ext@siemens.com>

bitbake does not track module functions whose names start with an
underscore when it computes task signatures. _enrich_source_package()
and _generate_git_purl() were therefore not part of the do_create_spdx
signature, and neither was SPDX_GIT_PURL_MAPPINGS, which
_generate_git_purl() reads. Changing the mappings or this code did not
rerun do_create_spdx, and the previous SPDX was restored from sstate.

Rename both functions so that bitbake tracks them. This changes the
do_create_spdx signature of every recipe once.

Signed-off-by: Stefano Tondo <stefano.tondo.ext@siemens.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit e57ec14f8d9bbe2e789163739df5c991e2eebe5e)
Signed-off-by: Stefano Tondo <stefano.tondo.ext@siemens.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/lib/oe/spdx30_tasks.py | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/meta/lib/oe/spdx30_tasks.py b/meta/lib/oe/spdx30_tasks.py
index d7e2593f659..aac0afbd383 100644
--- a/meta/lib/oe/spdx30_tasks.py
+++ b/meta/lib/oe/spdx30_tasks.py
@@ -383,7 +383,7 @@ def collect_dep_sources(dep_objsets, dest):
 
 
 
-def _generate_git_purl(d, download_location, srcrev):
+def generate_git_purl(d, download_location, srcrev):
     """Generate a Package URL for a Git source from its download location.
 
     Parses the Git URL to identify the hosting service and generates the
@@ -439,7 +439,7 @@ def _generate_git_purl(d, download_location, srcrev):
     return None
 
 
-def _enrich_source_package(d, dl, fd, file_name, primary_purpose):
+def enrich_source_package(d, dl, fd, file_name, primary_purpose):
     """Enrich a Git source download package with version, PURL, and external refs.
 
     For Git sources, extracts the full SHA-1 from SRCREV as the version,
@@ -458,7 +458,7 @@ def _enrich_source_package(d, dl, fd, file_name, primary_purpose):
         # Generate PURL for Git hosting services
         download_location = getattr(dl, 'software_downloadLocation', None)
         if version and download_location:
-            purl = _generate_git_purl(d, download_location, version)
+            purl = generate_git_purl(d, download_location, version)
 
     if version:
         dl.software_packageVersion = version
@@ -547,7 +547,7 @@ def add_download_files(d, objset):
                 )
             )
 
-            _enrich_source_package(d, dl, fd, file_name, primary_purpose)
+            enrich_source_package(d, dl, fd, file_name, primary_purpose)
 
             if fd.method.supports_checksum(fd):
                 # TODO Need something better than hard coding this
