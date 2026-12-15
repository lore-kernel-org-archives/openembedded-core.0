Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1518.1797377995777022163
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:39:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=CGzesLMd;
 spf=pass (domain: smile.fr, ip: 209.85.221.43, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so889727f8f.3
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:39:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797377994; x=1797982794; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9E0IWYFyiet34GUIRVMyGpLW32yjKEtgrFC1/r6rNKU=;
        b=CGzesLMduubLrglqTOrk625/28yMNbBRx2TLqCXAGcZIPX2zbbIoiO9CTii5ZCpHXN
         a0c9g2I/cZqx/qw+QHayjyAavH5aQ6eiwTgwX5Dejt4QG/CByQEgcROTQgsimo+/ClH/
         AGjf+RoaamehtR7kmFthAFTxtn5odTr0zqP+ZeCa16c6E1hY3htKaHZ1msvqWT/X+76l
         LkDmg6natn6/rG7IF+bGy4PxNVWqy3Y1EMplsM8CY+dVj97S94UH4gHxZBapo6n6YIKy
         awRfo+e9nOtcK6IV8fWcqMTqkiaNz3eeKQpdO521DhFmXpB10NLpRHYpNBCcMACevh0x
         024A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377994; x=1797982794;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=9E0IWYFyiet34GUIRVMyGpLW32yjKEtgrFC1/r6rNKU=;
        b=DNsC1qwwtQdMxv4ALxxPCk7okiVBflEhb5YYw42dSBDQJ+Q35zsZ4yLAXz9u1OhJnf
         JrRbIpJxBvyjX0z6Wot034Xg+2ZGATg4djK4dNK3C/70bAO9vPa8SUhmqotW5E1Pm33J
         Y2Iu39iFmL/yvSkWfI8a01IqSSwebv0PaKlY1SuP5EIpw8p0Zc88gcA0xG0H9DFMf1JN
         M7ecNSF8fY5fsMuLIL9jfx2R7Tx7lMn3W69C8djH+VLHhh9FaGXuslcqM3dJpyrvFN1M
         mgeD+sj2cB5ekXKZlJVkfiuOU2eS+jmLPPg+TJnaanYNqd3nC28F7ViDYLv83JV+cVa6
         41QQ==
X-Gm-Message-State: AB4q+uE+hWoXwOKqd0Nkhfch4EfC4k1rK7yC1rnb8CxdV6tYBVTmATlY
	o0R4U7avTSYYE2dTHeHxx0B7dtCz5kvO5YCzVj+44YLalloBoy2+ooipjTTzxWC8o6cQUhUp9zu
	j0AeI0y4=
X-Gm-Gg: AZFdTZeKi0BPuAIUEgB9EmBfmce90/wzN3J2Ln5wbA6vXrlkyYhVMEgfb3RaTw8HtjP
	Ye6YkgmP6/O6HJoRSSDa7pUoeVcT/f56iuFQHoDYq9E3ilKh0JX/tB7tZxgG97zrMIjaaG+d+wJ
	GGIXZS/7oWgvp6MtYHEFghutHoDz841jZ0mv7dWWmCG0Y7o2sfOzWb44kPti1kjd9noE8ha3O8E
	Y57pxK0WkxLWqCONEe5TFrjbaZGo0niwsNxBOHSRL7F5SA9wnelrjTHYTT95Togva1wUeccI0+P
	Qj3RbfEugj9w4HXAdszsbzCqTOb9wP0+0mGkFQjqbYj/oMxyGIHNSM8uQLfDT5jZUReSF13h2GK
	tQy8Dm/wLgjnAI7jXrI7lhUP6fYVFyuT+Ox9DIcT0MEF9BreHePIeU73vBBJeIcxIxGuE5hZTRK
	AbUjrRCLFCgKtgkmjNNZ/W0Nxn60muiV1Ro5XW5FkOKI6+GrU0IoDIPaFEHVVanvHVhuArhJHS+
	Tbd0+3kh7zfJBD3klHurvj4YrzswSACDr5pg4z0zW/sVDaMU21TZv9AJo1W3cSbli9JwibHa0AO
	nOvYxKrd7WYBfZMHhnt/WtsSz8cr7B/xadlm8vNibRAlXqAOGNuGqgZ65fstDkkofDBxK7++NlY
	i474HTphcRJ7oH8JKm10ifmOS1lD1JwtxmCyWl7Kh07VBFL2Z1Q==
X-Received: by 2002:a05:6000:4912:b0:4a6:4f35:1bdb with SMTP id ffacd0b85a97d-4ea7f575c67mr812560f8f.39.1797377994332;
        Tue, 15 Dec 2026 15:39:54 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.39.53
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:39:53 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 35/78] spdx30_tasks: fix missing SPDX runtime dependencies
Date: Wed, 16 Dec 2026 00:38:30 +0100
Message-ID: <5af1dff4b63363cb158e209e02983491519b88ce.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:40:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252992
Content-Type: text/plain; charset="utf-8"

From: Pascal Eberhard <pascal.eberhard@se.com>

The runtime dependsOn relationship entries between software_Package
is missing from the generated SPDX files.

Remove the subpkgdata lookup as the final pkg_name is already resolved
by collect_package_providers().

Rename variables to avoid shadowing the 'dep' variable and to make it
explicit which package/pkg name is being used.

Signed-off-by: Pascal Eberhard <pascal.eberhard@se.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit a67f44021f39b19f42791441616ba57d522f1d00)
[Adjusted context: wrynose does not have 28ffcc0653 ("spdx: Reformat")]
Signed-off-by: Alexandre Marques <alexandre.marques@ctw.bmwgroup.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/lib/oe/spdx30_tasks.py | 22 ++++++++++++----------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/meta/lib/oe/spdx30_tasks.py b/meta/lib/oe/spdx30_tasks.py
index 62fc41f51a0..d7e2593f659 100644
--- a/meta/lib/oe/spdx30_tasks.py
+++ b/meta/lib/oe/spdx30_tasks.py
@@ -1129,9 +1129,13 @@ def create_spdx(d):
 
 def create_package_spdx(d):
     deploydir = Path(d.getVar("SPDXRUNTIMEDEPLOY"))
+    pkgdatadir = Path(d.getVar('PKGDATA_DIR'))
 
     direct_deps = oe.spdx_common.collect_direct_deps(d, "do_create_spdx")
 
+    # providers[package_name] = pkg_name, where:
+    # - package_name is the name in the recipe in PACKAGES/RDEPENDS, and
+    # - pkg_name is the final name given by the package manager.
     providers = oe.spdx_common.collect_package_providers(d, direct_deps)
     pkg_arch = d.getVar("SSTATE_PKGARCH")
 
@@ -1185,26 +1189,24 @@ def create_package_spdx(d):
             if dep not in providers:
                 continue
 
-            (dep, _) = providers[dep]
+            dep_pkg_name, _ = providers[dep]
 
-            if not oe.packagedata.packaged(dep, localdata):
+            if not os.path.exists(pkgdatadir / "runtime-reverse" / dep_pkg_name):
+                bb.debug(1, f"pkg_name {dep_pkg_name}, package {dep} missing for {package}")
                 continue
 
-            dep_pkg_data = oe.packagedata.read_subpkgdata_dict(dep, d)
-            dep_pkg = dep_pkg_data["PKG"]
-
-            if dep in dep_package_cache:
-                dep_spdx_package = dep_package_cache[dep]
+            if dep_pkg_name in dep_package_cache:
+                dep_spdx_package = dep_package_cache[dep_pkg_name]
             else:
-                bb.debug(1, "Searching for %s" % dep_pkg)
+                bb.debug(1, "Searching for %s" % dep_pkg_name)
                 dep_spdx_package, _ = oe.sbom30.find_root_obj_in_jsonld(
                     d,
                     "packages-staging",
-                    "package-" + dep_pkg,
+                    "package-" + dep_pkg_name,
                     oe.spdx30.software_Package,
                     software_primaryPurpose=oe.spdx30.software_SoftwarePurpose.install,
                 )
-                dep_package_cache[dep] = dep_spdx_package
+                dep_package_cache[dep_pkg_name] = dep_spdx_package
 
             runtime_spdx_deps.add(dep_spdx_package)
             seen_deps.add(dep)
