Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1087.1796837746780230801
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 09:35:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pengutronix.de header.s=20260414 header.b=cMXnuBsP;
 spf=pass (domain: pengutronix.de, ip: 185.203.200.13, mailfrom: m.felsch@pengutronix.de)
Received: from dude06.red.stw.pengutronix.de (dude06.red.stw.4.pengutronix.de [10.17.1.27])
	(Authenticated sender: relay-from-dude06.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id DE609202BA2;
	Wed, 09 Dec 2026 18:35:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796837740;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Ni0h9FjGErExCkEpOg+94c3x2SeenehdoTfxkCpvDyQ=;
	b=cMXnuBsPE819C931bPs5fDfFoWgRQXv9jNKgITrI4d1vSD9me9ULXkApA93pO4pPmAyvzL
	/Ji7pwLerqfmPWWZOzUQUje1ukMJWLZQVMj/s1GxSlzoug72W8KbBj+IYtZVc2KM91ytUR
	2yWctzFENL8IdTkmZiOTSIzG8HuK0RsMOcZkOj/LSuJipMLAjBD+DfaF1nEJbiIhFJUPY9
	J4HvUQllIif641WExSAwvIodA7H8/TYHcb+xVMKjPIhEhmTqu5ZZzwTfelPnpl97Wz2WlB
	wKm1UCLOWGfVB+iKaSJ19Xwqv7TiFF+SYSZ4Arrt6cnVxzURnx+pGj9ZidaRHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796837740;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Ni0h9FjGErExCkEpOg+94c3x2SeenehdoTfxkCpvDyQ=;
	b=CpIan5bv+YWBDMlhkih7STYXD9sYnjsjN+Y0duT+3hmSLR78LdxSkA94+6rnMNV4L32Con
	Xh7wpMoEnwYcw5BCCoHpeD0L6rg/DAwAiJTMNi7iD2GFsAR/Uj9NGJvSjAfM/0suJJ6NXf
	LiGkBE5U69zyB5QjGDG4f4ZGU5/1PFHiv1I1R+9Fl5N/fyrON2+vw5XayqhtlOkRSua3uF
	BKZId4own9Gx+YoaMHYu/6LYZ/QzEZninrqMr3um+aQYykIRBh6uk1vlI4xPoaSdBaMMUI
	F/U8C5c6Igxr5Xtn6x+mNciue52xghwh6k6WxL7AfuYL7ss8ykHeUqfb69HsvA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude06.red.stw.pengutronix.de smtp.mailfrom=m.felsch@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796837740; a=rsa-sha256;
	cv=none;
	b=ed47I8XcwgWPjKLjWcOwtvVrkVH92X0BNIM8cxU6PQLE8EgRh3imCARaOJoELN+yO3es8+
	ORqZCYSnWDaxLTe1oMt7IAcIITvDWFXnI5rO3p3qzs7A6MERpF4LBf+fhdbKq+7XaiEVBc
	3rmR9uO3W+Z3gEbVc+YJTTTzwkrTka4Lri152YOEA9UNdcS7slEx3DUfdVN9DEmIkI14B2
	NhsCnPawc7pzZbo82N0HLOprKUPG7U8koJQ/FkdDzvIfME0GvTUJvqcahiDSCee+ErRYvt
	VMIJifVvcZ52KvUXcht6Iv45zGAe60eGrU5QYRWQAHnXY0d6Oo6d36w/Hfn4Bg==
Received: from dude06.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude06.red.stw.pengutronix.de (Postfix) with ESMTP id C227264116A;
	Wed, 09 Dec 2026 18:35:40 +0100 (CET)
From: Marco Felsch <m.felsch@pengutronix.de>
Date: Wed, 09 Dec 2026 18:35:38 +0100
Subject: [PATCH v2 2/3] rust-target-config.bbclass: enable outline-atomics
 on aarch64
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-mfe-rust-static-glibc-v2-2-d5883b78d52b@pengutronix.de>
References: <20261209-mfe-rust-static-glibc-v2-0-d5883b78d52b@pengutronix.de>
In-Reply-To: <20261209-mfe-rust-static-glibc-v2-0-d5883b78d52b@pengutronix.de>
To: openembedded-core@lists.openembedded.org
Cc: yocto@pengutronix.de, Marco Felsch <m.felsch@pengutronix.de>
X-Mailer: b4 0.14.2
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 17:35:54 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252401

Upstream rustc enables +outline-atomics for aarch64-unknown-linux-{gnu,musl},
which also makes compiler_builtins provide the __aarch64_* outline atomic
helpers.

The generated aarch64 target spec lacks it, which breaks statically
linking against glibc on armv8.0 tunes: GCC builds libc.a with
-moutline-atomics, and objects pulled in by the trailing -lc of the libc
crate's static link list (-lc -lgcc_eh -lgcc -lc) have nothing after
them to resolve the helpers:

  libc.a(pthread_cond_wait.o): undefined reference to `__aarch64_ldadd4_rel'

Enable the feature like upstream. This also matches GCC's aarch64 default:
std enables LSE in the helpers at startup when the CPU supports it.

Signed-off-by: Marco Felsch <m.felsch@pengutronix.de>
---
 meta/classes-recipe/rust-target-config.bbclass | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/meta/classes-recipe/rust-target-config.bbclass b/meta/classes-recipe/rust-target-config.bbclass
index 89fbd19374696ef72f26568ec0b608ec785521ee..92ea0f86fa8df29331574f5c1ea6d98ce05b62ea 100644
--- a/meta/classes-recipe/rust-target-config.bbclass
+++ b/meta/classes-recipe/rust-target-config.bbclass
@@ -445,6 +445,10 @@ def rust_gen_target(d, thing, wd, arch):
     # This matches the upstream aarch64-unknown-linux-gnu target in rustc.
     if arch == "aarch64":
         tspec['frame-pointer'] = "non-leaf"
+        # Use outline atomics like the upstream aarch64-unknown-linux-{gnu,musl}
+        # targets. This also makes compiler_builtins provide the __aarch64_*
+        # helpers which are called by glibc's libc.a.
+        tspec['features'] = ','.join(filter(None, [tspec.get('features'), "+outline-atomics"]))
 
     # write out the target spec json file
     with open(wd + rustsys + '.json', 'w') as f:

-- 
2.47.3

