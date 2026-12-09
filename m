Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8307.1796855564757786832
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:32:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=HOXPh5Ro;
 spf=pass (domain: smile.fr, ip: 209.85.128.48, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so379905e9.2
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:32:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855563; x=1797460363; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=P8ODzUC6lCCcgW5T9jH/Y1fr3Yd7TKmtA5o2ulo8Wrc=;
        b=HOXPh5Ro/8DRepGhcePn8yC+ZPr/2v+dVo/xwCOFLD3dGF66+xjEULDJrCsTqskRfS
         vUXm5/OO5jP6uicKsNZmLxir0rbFgFUBsJnvwJ8udDnKsauDBMdh/h03npL/BMST2+1i
         +oys8vhBSs71Q3073rBs0X2xLxj6vBCEkbWUX79m5qSfxsDmYxbbaYMry/Dsqx1ttFGj
         I4dPE63RY3IMjRN18hFr1KPtu9GUy1BJGnqvdRCptsaHY+KfXbVouPxMfD4JgDABhSRc
         j0mLV5d5UGKM/1Kyl6fiUER01Y4tVkLhUZs7AL57JfsDtS0G7iut4mbuMdz197h0EhdX
         Hw7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855563; x=1797460363;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=P8ODzUC6lCCcgW5T9jH/Y1fr3Yd7TKmtA5o2ulo8Wrc=;
        b=EmvCtOsillA8rlBEFOPUJW7kSHHZuNgCZ2/DdOZ2VXgKi7umqv5akfj6ro0Vj8dYlj
         us+nNw4fSvaJ1NvRNcCuwgjH7hhf8/ifurTwDl48yCH/Fkk3oUttesTTYdbxUfKncHod
         9KjCLUgreV7xOn1Dt9w3vVbZOW4O6/xPSbyPNNcare6fD9ScyW4iIHD4IKohbJ6opAcJ
         70YrsAPC+PYmJn/iqOLDE6wGeqrHuvNmdiKp+jRHuDHg3+xjreNYMqxOS2IruXSWNA+O
         WKK/wVQZJS1lE0UwmKQOeSY6jy1JKdVt3QmbfzCgncpEO86aeUAaWuUisSSxvMtdv8cW
         n6tA==
X-Gm-Message-State: APuU4Z8PGWlTyMs+vnzgCNAM3hv8JTfVij5tY0E7QbttZYgrmt5SU45e
	eDPtbK6yleDW90YNI503+FCFjodTTW4fIqyMPdNmSj4FzvFD4ckZX1P2HKpbBX2g7pURP9dbij9
	sTubdTA0=
X-Gm-Gg: AZFdTZd28Qpc4m1ZqEKOWsSKgb+m+bog+y85jimlwYS0MSbQr1NjuM4EscwsOH8seHC
	Sa3lHZto7pp70YR+d5X5Djvduek++SDCjuRdLPxoh6AfyOKdmHdEF79hTTXD88s09ZLYTqJOgff
	3HuJip3xSZSoE6DgeLWuCe2LvvHBoyEFSXTx/rjUiVVok+iVL7qBccwGOv45i0A7qDO1C9BPivx
	b4v+iphh+oqkZCbGfYJ8XsfM8uHAZuflANUqCtgAivu0PLcnT5go5d5JdkouqouIDWWIiBbTY4N
	OLUXmVPLoUzYj7yv8I8QCw3jTIvcX3vYVhEt+wyc/RN9ZVC4Tt8x8ghlQF8HalCF6x3NT6aztbQ
	MnlnV72Z8adg+uYI9fVebYAyvm3GbFV8l+qJvVx5mq3/RTlVpTpvV0NZhGTDTA+AsOyPS0R7Mt0
	o0MPMMr0ymi8AO6kfDWL4hyL+nyTRJX+qsNmgzPt+QHf/zDC7nu6abb+bdEyHqw+PnkQhkcd0rQ
	kBUmKjRUDodU3n0oYXZ8Pgp9d1+1geLTmIUm5fLqzuV5r7JpaLtkXLJoHBtQ36qGtK1Q0n+AJyH
	mSGH/VDTncjQp4P661IRNW+KZXMUxhl4pQlVHcLflZhgufTZMJbQNOjJ80AOkdqubsVVMClFhqO
	gqgoz8oGT6FOe1aqCoQKANAsXAFP9
X-Received: by 2002:a05:600c:3b2a:b0:4a2:1867:10e8 with SMTP id 5b1f17b1804b1-4bc0ed3d1d7mr75195325e9.25.1796855563280;
        Wed, 09 Dec 2026 14:32:43 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.32.42
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:32:42 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 11/76] avahi: set status of 10 pre-rc5 CVEs
Date: Wed,  9 Dec 2026 23:31:12 +0100
Message-ID: <5ff8add0216482f972fcfb678b4f8cf6a827b977.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:32:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252417
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

New verstion of python3-sbom-cve-check (1.4.0) now correctly interprets
"0.9~rcX" as "<0.9", while previous version just dropped the suffix and
incorrectly treated it as "=0.9".
Unfortunately there is no prerelase (or other suffix) comparison
available, so all CVEs fixed e.g in 0.9~rc1 are evaluated as fixed in
0.9, which does not match version <0.9.

All these CVEs are fixed in RC1..4, while this commit leaves one CVE
which does not have a fix yet still as open in the report.
* rc1: CVE-2023-38469, CVE-2023-38470, CVE-2023-38471, CVE-2023-38472
  and CVE-2023-38473
* rc3: CVE-2025-68276, CVE-2025-68468, CVE-2025-68471, CVE-2026-24401
* rc4: CVE-2026-34933

Signed-off-by: Peter Marko <peter.marko@siemens.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit dc6bc6f46e7a8b4fea4c73c5cb0baf131b011b0d)
Signed-off-by: Bastien Jauny <bastien.jauny@smile.fr>
Signed-off-by: Fabien Thomas <fabien.thomas@smile.fr>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/recipes-connectivity/avahi/avahi_0.9.bb | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/meta/recipes-connectivity/avahi/avahi_0.9.bb b/meta/recipes-connectivity/avahi/avahi_0.9.bb
index 15189d09063..4f34b29fea3 100644
--- a/meta/recipes-connectivity/avahi/avahi_0.9.bb
+++ b/meta/recipes-connectivity/avahi/avahi_0.9.bb
@@ -32,6 +32,12 @@ SRCREV = "71b640e686964efb27cb708f4457ffaed183c319"
 GITHUB_BASE_URI = "https://github.com/avahi/avahi/releases/"
 
 CVE_STATUS[CVE-2021-26720] = "not-applicable-platform: Issue only affects Debian/SUSE"
+CVE_STATUS_GROUPS += "CVE_STATUS_RC"
+CVE_STATUS_RC = " \
+    CVE-2023-38469 CVE-2023-38470 CVE-2023-38471 CVE-2023-38472 CVE-2023-38473 \
+    CVE-2025-68276 CVE-2025-68468 CVE-2025-68471 CVE-2026-24401 CVE-2026-34933 \
+"
+CVE_STATUS_RC[status] = "fixed-version: fix included in current rc tag"
 
 DEPENDS = "expat libcap libdaemon glib-2.0 glib-2.0-native"
 
