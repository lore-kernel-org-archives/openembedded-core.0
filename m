Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13017.1796301591872131417
 for <openembedded-core@lists.openembedded.org>;
 Thu, 03 Dec 2026 04:39:52 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=fPdRnSuV;
 spf=pass (domain: kernel.org, ip: 172.234.252.31, mailfrom: devnull+paul.pbarker.dev@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D13664564B;
	Thu,  3 Dec 2026 12:39:50 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796301590;
	b=P0cGkqjiLXhtWBvQ2rOUXLaQPbKhCNf1BVIY/RfC+ABQmkgFLfbBaFndVO3+USJOndZ6
	 7QgARYJv8t/dkAgoF1nU/aGqIkeJyVxvdKM8Jyt0XZsK+tMQEGrwefA8HHmKRsEkhK3AX
	 Fg7OZmKrFcU3Wq/Chc0SExldv+6dLIy84vxTUAj6/AJcPolBWbdoip1FqY6z/NrjRKbWc
	 4+7Uj/YpP40GZhwJ2pwcyVeWVyjdKP6AmagzGw8EQjKsRLLPNsDxegsX9jmBj9U3otbRL
	 HpIgLUf/LmSCNUbgGdkBD5FeDADB0y/O5bQ/QK+I6S04A4Rg3tZqm9YA4lFhjNzq2fg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796301590;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Mf3ni7wU1UXuijDK+DLSKKQerq6takiA/ojjeuIpMWo=;
	b=tr8ImzW44My90H6j3cL/qgk30y0JhEqTt0kdpSzr/DmE0bXZ/B/c+qSRQDai30p/siwG
	 OmYDl4cioRRJyDeWHsOWfVUZp2XXSaexnKnFrH5xxVGMsesppDMhgBbuX0nSc3F+0QHvt
	 tEYzp5g2adS4YJQ04GKPa8gu4ZUE1vT4Jj11cT6N5f+K7x9t1A1JjZfRZ7bghctYdPN+b
	 Rfh0JPC89+zwF79o8Lnmy9xbXh8mM2dqEm5BEMa/Q3poSgtq3MRFb5RKEKVQXoXGjYDWr
	 UwlTQei4x20EYHQmlVnawYxKvlXGTRYJuArfZwfsp9W6HDbeEw06xgw89R1YXAmADmQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0B19B1F000C1;
	Thu,  3 Dec 2026 12:39:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796301590;
	bh=Mf3ni7wU1UXuijDK+DLSKKQerq6takiA/ojjeuIpMWo=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=fPdRnSuVguVxE2lI1P0DmYUvGrC7Qn7E/gRfQkN/dG9M8CHd24Sgf068RqQRycau9
	 0AJEbY21Ee+BaVdSPrC2S4COHY8rqNGxMdWvrmJSabzHq9Gn+RNLD1YPipEcz6kePJ
	 nSfdZV3gsKPahO57EO8wjGn5woxbRtqeL9KzAD8o9rKdV9HUYlIBHWZf7Q9T3R/B+a
	 nc6ezjpOcnoOlZM0p28TrQ3KHXR50DvaHLdGUdGaKiGlU1z0CoqB5AvauYxQYeUq+l
	 HVy37uXqXM9qTn1xF1Uf5Sc8rL7Awt1J24hNmNsPEyDCeKUR63EFbcV5LwoJFgU+/n
	 h82068bJQGLcw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5B7A64F960;
	Thu,  3 Dec 2026 12:39:49 +0000 (UTC)
From: Paul Barker via B4 Relay <devnull+paul.pbarker.dev@kernel.org>
Date: Thu, 03 Dec 2026 12:39:43 +0000
Subject: [PATCH] recipes: Use https URLs for github.com
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261203-https-github-v1-1-a06fd5fcc45e@pbarker.dev>
X-B4-Tracking: v=1; b=H4sIAA5jEWsC/yXMTQ5AMBBA4avIrDXpT1TiKmKhNXQskE6JRNxds
 fwW713AGAkZmuKCiAcxrUuGKgvwoV8mFDRkg5baKi2NCCltLCZKYXdCWuttZUajaoScbBFHOr9
 d2/3m3c3o0/uA+34AdsHeaHAAAAA=
X-Change-ID: 20261203-https-github-066c653f317e
To: openembedded-core@lists.openembedded.org
Cc: Paul Barker <paul@pbarker.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796301589; l=6491;
 i=paul@pbarker.dev; s=20261127; h=from:subject:message-id;
 bh=SJYJDI067TMakcXpx5IVE0lgY5XxRvfNxtiKWJfZIPQ=;
 b=O/F4lBRLYgfJeK5Djduaq7oR6L8Xf2iYnRoWczGwpzWZ5E9NKJRURTkEw9b/DSv9gc8tzW4WE
 yh2861Y+zphCHZMm5gl13orMmDnLvRi/XlVSTbRK5/EQVNxps0qmwSk
X-Developer-Key: i=paul@pbarker.dev; a=ed25519;
 pk=WqW1DI8ojKsslrA2FOhJuBZUdddRnjQP2xjPNaop5PU=
X-Endpoint-Received: by B4 Relay for paul@pbarker.dev/20261127 with
 auth_id=1665
X-Original-From: Paul Barker <paul@pbarker.dev>
Reply-To: paul@pbarker.dev
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 03 Dec 2026 12:39:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251887

From: Paul Barker <paul@pbarker.dev>

Signed-off-by: Paul Barker <paul@pbarker.dev>
---
 meta/recipes-core/update-rc.d/update-rc.d_0.8.bb         | 2 +-
 meta/recipes-devtools/python/python3-git_3.2.1.bb        | 2 +-
 meta/recipes-devtools/python/python3-gitdb_4.0.12.bb     | 2 +-
 meta/recipes-devtools/python/python3-magic_0.4.27.bb     | 2 +-
 meta/recipes-devtools/python/python3-markupsafe_3.0.4.bb | 2 +-
 meta/recipes-devtools/python/python3-smmap_6.0.0.bb      | 2 +-
 meta/recipes-extended/shadow/shadow-sysroot_4.6.bb       | 4 ++--
 meta/recipes-extended/shadow/shadow_4.20.4.bb            | 4 ++--
 8 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/meta/recipes-core/update-rc.d/update-rc.d_0.8.bb b/meta/recipes-core/update-rc.d/update-rc.d_0.8.bb
index 124b7d32a2a3..29a223195f1b 100644
--- a/meta/recipes-core/update-rc.d/update-rc.d_0.8.bb
+++ b/meta/recipes-core/update-rc.d/update-rc.d_0.8.bb
@@ -1,5 +1,5 @@
 SUMMARY = "manage symlinks in /etc/rcN.d"
-HOMEPAGE = "http://github.com/philb/update-rc.d/"
+HOMEPAGE = "https://github.com/philb/update-rc.d/"
 DESCRIPTION = "update-rc.d is a utility that allows the management of symlinks to the initscripts in the /etc/rcN.d directory structure."
 SECTION = "base"
 
diff --git a/meta/recipes-devtools/python/python3-git_3.2.1.bb b/meta/recipes-devtools/python/python3-git_3.2.1.bb
index cfa5f2b57a9c..621f758d0dd6 100644
--- a/meta/recipes-devtools/python/python3-git_3.2.1.bb
+++ b/meta/recipes-devtools/python/python3-git_3.2.1.bb
@@ -3,7 +3,7 @@ DESCRIPTION = "GitPython provides object model read and write access to \
 a git repository. Access repository information conveniently, alter the \
 index directly, handle remotes, or go down to low-level object database \
 access with big-files support."
-HOMEPAGE = "http://github.com/gitpython-developers/GitPython"
+HOMEPAGE = "https://github.com/gitpython-developers/GitPython"
 SECTION = "devel/python"
 LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=5279a7ab369ba336989dcf2a107e5c8e"
diff --git a/meta/recipes-devtools/python/python3-gitdb_4.0.12.bb b/meta/recipes-devtools/python/python3-gitdb_4.0.12.bb
index 9ee10d949c15..027bd13534fe 100644
--- a/meta/recipes-devtools/python/python3-gitdb_4.0.12.bb
+++ b/meta/recipes-devtools/python/python3-gitdb_4.0.12.bb
@@ -1,5 +1,5 @@
 SUMMARY = "A pure-Python git object database"
-HOMEPAGE = "http://github.com/gitpython-developers/gitdb"
+HOMEPAGE = "https://github.com/gitpython-developers/gitdb"
 SECTION = "devel/python"
 LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=59e5ecb13339a936eedf83282eaf4528"
diff --git a/meta/recipes-devtools/python/python3-magic_0.4.27.bb b/meta/recipes-devtools/python/python3-magic_0.4.27.bb
index f871b1c2cb89..b3edb2936cd1 100644
--- a/meta/recipes-devtools/python/python3-magic_0.4.27.bb
+++ b/meta/recipes-devtools/python/python3-magic_0.4.27.bb
@@ -2,7 +2,7 @@ SUMMARY = "File type identification using libmagic"
 DESCRIPTION = "This module uses ctypes to access the libmagic file type \
     identification library. It makes use of the local magic database and supports \
     both textual and MIME-type output."
-HOMEPAGE = "http://github.com/ahupp/python-magic"
+HOMEPAGE = "https://github.com/ahupp/python-magic"
 
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=61495c152d794e6be5799a9edca149e3"
diff --git a/meta/recipes-devtools/python/python3-markupsafe_3.0.4.bb b/meta/recipes-devtools/python/python3-markupsafe_3.0.4.bb
index 63b9fb480119..fc94239d330e 100644
--- a/meta/recipes-devtools/python/python3-markupsafe_3.0.4.bb
+++ b/meta/recipes-devtools/python/python3-markupsafe_3.0.4.bb
@@ -1,5 +1,5 @@
 SUMMARY = "Implements a XML/HTML/XHTML Markup safe string for Python"
-HOMEPAGE = "http://github.com/mitsuhiko/markupsafe"
+HOMEPAGE = "https://github.com/mitsuhiko/markupsafe"
 LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=ffeffa59c90c9c4a033c7574f8f3fb75"
 
diff --git a/meta/recipes-devtools/python/python3-smmap_6.0.0.bb b/meta/recipes-devtools/python/python3-smmap_6.0.0.bb
index bfd3d52865f7..37982fe6e07e 100644
--- a/meta/recipes-devtools/python/python3-smmap_6.0.0.bb
+++ b/meta/recipes-devtools/python/python3-smmap_6.0.0.bb
@@ -2,7 +2,7 @@ SUMMARY = "Python implementation of a sliding window memory map manager"
 DESCRIPTION = "A pure Python implementation of a sliding memory map to \
 help unifying memory mapped access on 32 and 64 bit systems and to help \
 managing resources more efficiently."
-HOMEPAGE = "http://github.com/gitpython-developers/GitPython"
+HOMEPAGE = "https://github.com/gitpython-developers/GitPython"
 SECTION = "devel/python"
 LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://PKG-INFO;beginline=8;endline=8;md5=e910b35b0ef4e1f665b9a75d6afb7709"
diff --git a/meta/recipes-extended/shadow/shadow-sysroot_4.6.bb b/meta/recipes-extended/shadow/shadow-sysroot_4.6.bb
index 54ef18479e34..89f9d0bd7c0d 100644
--- a/meta/recipes-extended/shadow/shadow-sysroot_4.6.bb
+++ b/meta/recipes-extended/shadow/shadow-sysroot_4.6.bb
@@ -1,6 +1,6 @@
 SUMMARY = "Shadow utils requirements for useradd.bbclass"
-HOMEPAGE = "http://github.com/shadow-maint/shadow"
-BUGTRACKER = "http://github.com/shadow-maint/shadow/issues"
+HOMEPAGE = "https://github.com/shadow-maint/shadow"
+BUGTRACKER = "https://github.com/shadow-maint/shadow/issues"
 SECTION = "base utils"
 LICENSE = "Artistic-1.0 OR BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://login.defs_shadow-sysroot;endline=1;md5=ceddfb61608e4db87012499555184aed"
diff --git a/meta/recipes-extended/shadow/shadow_4.20.4.bb b/meta/recipes-extended/shadow/shadow_4.20.4.bb
index 9607bfcdc21b..6d3c8915cd04 100644
--- a/meta/recipes-extended/shadow/shadow_4.20.4.bb
+++ b/meta/recipes-extended/shadow/shadow_4.20.4.bb
@@ -1,7 +1,7 @@
 SUMMARY = "Tools to change and administer password and group data"
-HOMEPAGE = "http://github.com/shadow-maint/shadow"
+HOMEPAGE = "https://github.com/shadow-maint/shadow"
 DESCRIPTION = "${SUMMARY}"
-BUGTRACKER = "http://github.com/shadow-maint/shadow/issues"
+BUGTRACKER = "https://github.com/shadow-maint/shadow/issues"
 SECTION = "base/utils"
 LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://COPYING;md5=c9a450b7be84eac23e6353efecb60b5b \

---
base-commit: 09ba457b9f2bcbf4e44bb9d262c0e1b7f4b8a707
change-id: 20261203-https-github-066c653f317e

Best regards,
--  
Paul Barker <paul@pbarker.dev>


