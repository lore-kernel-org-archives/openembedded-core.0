Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.867.1798506508014236870
 for <openembedded-core@lists.openembedded.org>;
 Mon, 28 Dec 2026 17:08:28 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=oKv7ZnnU;
 spf=pass (domain: konsulko.com, ip: 209.85.210.174, mailfrom: tim.orling@konsulko.com)
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so6059931b3a.0
        for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 17:08:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1798506507; x=1799111307; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AEG3p7sX5FYJsOa1Tm1t+JChsbjqmWHHe1Cyep1cWi0=;
        b=oKv7ZnnUG/2AG5Jw1AYFoQTRTMq2Io+GBuD6V3F0nGmKr7YtFx8DQxDsNOd1znMXTU
         /XuvNNPoHkEsPKJPzejDWJlENFTpjEtOz+bChLfSPfvDty5lXo95f5xj+49nVT+ka9eP
         RqK+91Yv9sZBEz1U80SuUZW3EWNdvxco2ChuQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506507; x=1799111307;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AEG3p7sX5FYJsOa1Tm1t+JChsbjqmWHHe1Cyep1cWi0=;
        b=0mTOD89uAKwopA6Y3f0StcccbNBCsUHaJTChXtOpEvr7LhWx8aRzrl9KPmJ7SUAYyy
         AJuJ544nq6PCD/kFXk8UokinUOdac4pKpjxW7DBXjUp3RIyiCtz0iiIfGhtzG/YDzFV3
         Qwv2lAWHH8TJ/L9xWQWJl28Q+8mT58qlg2DmC6VU5rPiDVYGqOFtjeqsP3MjPyG+yY6B
         PynLOEFVJmoZxvKGnLAeLAwx+FaYM08UZQi2C4u59JHIc3HQa8KksmGE7wf2+0EkO9fe
         kCOf3VN3LrGKVjRjwJgEUQ7de47NnE7KBHFrL3gV7tsvIGKDLbVPFKriz1QoCB53OEVR
         48DA==
X-Gm-Message-State: AB4q+uFkEdnejOajqE6KP653wKs84saGiB+GsmDFbj5tiWzqtKEyvv9T
	IYGz0/XrQ5HNRjiIUI+nneo+9zFxfHEPlcE2AAWWoBrdk8E5ifUgl+xYYJu/8sB0hjXj4z1VGw2
	QLF7/
X-Gm-Gg: AZFdTZdAMH2LymTZjpYreMwDFRtlf6QWf7IojOX2n+qdSiHNs0zDmKFeggpKkelEHRW
	3C7cqrwTRqGmiQrIuOOBBUEhiZP0CdCnmRivxsuVmX1mPP7toKIOZbVEvzfcn0hW8Da7btxPcmo
	6pSD8ZmfEN0CDMcB3tDLePEg1vG78GIa7a+StJ0IG/PJxmST99MlU2xEETi+KXY/CZT652XKX1m
	V1KM5onIx5zQ8H8Ff8af//Ep72+spH7VdyEF3a86c4zxq8nUuT4FxWENYunQeDpZuNnjP7LLR7d
	lqhqkt65E02T+SE2SVPZ7NdOZ03TEVH+UfVAbP4REvXJvNiebx0bZvcH9n7UHyLBDFs8o5zPpiy
	XDefxq4eFEYzq5uPjHuzxM9yvmeZp3bDcztt64rz4lpETdoceQbx4eCIZXRYw29f3RCvnaR4MD2
	nIgVKXGjYHaj00DYgetg5Pqfneb/ruo31P/1ZSPb8tj+vtL1YBcKTwukWFCh1Gu+4oSnvSbO3Lg
	IlwFKia8SOzXSWCCpNwKVOPNpjgCHdQa4hY15dZ6KFSck7ZH/475tahFQHi6bPRvpYacw3Cp7Bo
	WA5FSlXy5VGybFJdkeiYnp0uWDircfCimrTc9wqhD6J2LGHqQUap+BpLdHvTU1qS2Ue1FR9mbiY
	3MY3TgLOkPiuIcrNousBWV9Vtq9zZ4crLors=
X-Received: by 2002:a17:90b:17d0:b0:3b3:b61f:52a0 with SMTP id 98e67ed59e1d1-3bbbb45135bmr17374696a91.22.1798506507169;
        Mon, 28 Dec 2026 17:08:27 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost ([2606:c800:6024:2000:8aa:ec1c:f08:6f97])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb79f00fd9sm45231300a91.14.2026.12.28.17.08.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:08:26 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [PATCH 1/7] openssh: upgrade 10.6p2 -> 10.7p1
Date: Mon, 28 Dec 2026 17:08:09 -0800
Message-ID: <20261229010820.1002351-1-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 29 Dec 2026 01:08:38 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253767
Content-Type: text/plain; charset="utf-8"

Security release. Upstream downgraded the LDNS integration to
experimental and --with-ldns no longer enables it, so switch the ldns
PACKAGECONFIG to --with-experimental-ldns.

The release has other potentially incompatible changes, see
https://www.openssh.org/releasenotes.html#10.7

CVEs fixed:
  CVE-2026-161179
  CVE-2026-161184
  CVE-2026-161186
  CVE-2026-161191
  CVE-2026-161192
  CVE-2026-161193
  CVE-2026-161195
  CVE-2026-161197
  CVE-2026-161199
  CVE-2026-161200
  CVE-2026-161202
  CVE-2026-161204
  CVE-2026-161206
  CVE-2026-161208
  CVE-2026-161209
  CVE-2026-161210
  CVE-2026-161212
  CVE-2026-161213
  CVE-2026-161217
  CVE-2026-161218
  CVE-2026-161229
  CVE-2026-161230
  CVE-2026-161231
  CVE-2026-161234
  CVE-2026-161235
  CVE-2026-161236
  CVE-2026-161238
  CVE-2026-161239
  CVE-2026-161240
  CVE-2026-161241
  CVE-2026-161242
  CVE-2026-161243
  CVE-2026-161244
  CVE-2026-161246
  CVE-2026-161247
  CVE-2026-161248

Tested with the openssh ptests on qemux86-64 and qemuarm64. The ldns
PACKAGECONFIG was not built.

AI-Generated: Uses Claude Code (Claude Opus 5.6)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 .../openssh/{openssh_10.6p2.bb => openssh_10.7p1.bb}          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
 rename meta/recipes-connectivity/openssh/{openssh_10.6p2.bb => openssh_10.7p1.bb} (98%)

diff --git a/meta/recipes-connectivity/openssh/openssh_10.6p2.bb b/meta/recipes-connectivity/openssh/openssh_10.7p1.bb
similarity index 98%
rename from meta/recipes-connectivity/openssh/openssh_10.6p2.bb
rename to meta/recipes-connectivity/openssh/openssh_10.7p1.bb
index 5cfd788a46..130d6b91c5 100644
--- a/meta/recipes-connectivity/openssh/openssh_10.6p2.bb
+++ b/meta/recipes-connectivity/openssh/openssh_10.7p1.bb
@@ -24,7 +24,7 @@ SRC_URI = "https://ftp.openbsd.org/pub/OpenBSD/OpenSSH/portable/openssh-${PV}.ta
            file://run-ptest \
            file://sshd_check_keys \
            "
-SRC_URI[sha256sum] = "9ae44872090cf2f06b3cf9ff147e7f16f309671340763ed2f99248398ae29d5b"
+SRC_URI[sha256sum] = "16f91007ae0b9730bafaa2d5f2ecf085e03e815d2c4283c325b4bfbb20d12460"
 
 CVE_STATUS[CVE-2007-2768] = "not-applicable-config: This CVE is specific to OpenSSH with the pam opie which we don't build/use here."
 
@@ -60,7 +60,7 @@ inherit autotools-brokensep ptest pkgconfig
 PACKAGECONFIG ??= "systemd-sshd-socket-mode hostkey-ecdsa hostkey-mldsa44-ed25519"
 PACKAGECONFIG[fido2] = "--with-security-key-builtin,--disable-security-key,libfido2"
 PACKAGECONFIG[kerberos] = "--with-kerberos5,--without-kerberos5,krb5"
-PACKAGECONFIG[ldns] = "--with-ldns,--without-ldns,ldns"
+PACKAGECONFIG[ldns] = "--with-experimental-ldns,--without-experimental-ldns,ldns"
 PACKAGECONFIG[libedit] = "--with-libedit,--without-libedit,libedit"
 PACKAGECONFIG[manpages] = "--with-mantype=man,--with-mantype=cat"
 PACKAGECONFIG[systemd-sshd-socket-mode] = ""
-- 
2.47.3

