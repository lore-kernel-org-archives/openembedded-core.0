Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8373.1796855566596144922
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:32:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=U8Wmw0Rr;
 spf=pass (domain: smile.fr, ip: 209.85.128.54, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so9403975e9.3
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:32:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855565; x=1797460365; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=r8EGP2aKfP/xJV/7fAbnFE3AeANN4OPi/1LKTKh6LA4=;
        b=U8Wmw0RrT5VguSO57v9f5mgx6BwlgPp96WyPsIeFInt7aygHshpn6PkOWihpVSvfiY
         iIsNdmW8r525S4+T0WBEtTdy7aLO0eNWzcv+EsBl+n8K4L5Nd2Qy6U+d8nSpnEEJWNS/
         XTpw5AAXkfmGNDjNIgAwjvr+AgcP7UP3VbEOFroBfAXbOw3n+3Se3q0iHg9PzHjOeYUw
         am0rlDcjw9XhdPIc66PDwSW4w+0OmfoTJd+xxaB9Gv8hkb7k+O+xdfXdEG7QtG67PIQQ
         nMZQlesQ4hl5lNCg5HZumkq9TW5C685vi+mmoItOnERHM8cfpF/J+ClV//tq9CKEfBVG
         oZeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855565; x=1797460365;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=r8EGP2aKfP/xJV/7fAbnFE3AeANN4OPi/1LKTKh6LA4=;
        b=jcWxzUAKQ959/RwXQEwgccNhCJwtBKhjOs5K9ZKKKlQ/4aju1hAqorFTH2aRBwJIpQ
         UXjINo3XO4ZKT+aCHp8geQh2Q2lY7e30qbUt9zGmAu+QYZDSAenYoKmLygLjKDmc3AGp
         u+pQY2wNoDnxPpaepKjIpgBJ3jbLuhQdQOPq/iKeqvoof/1Wu5m0i5Q+IaI4Ui1YjVGH
         kM78LHorBisy/PCpl7b9uzxfZwS6NkLQ2ZiSOpvtJ9mBmEX0Mx75XKOpDMzjzOudS6ro
         bkcdO5/e+5VWb1dwMW4b7dJIZSlIubB1qMHFCkVlkd0F5Uv7WNSvj7t5r27fuU/RZWZs
         mGMA==
X-Gm-Message-State: APuU4Z+6zg34NYpkYaput3iGj792gDfcE9dEFhXY0rIdnf+uHZks38AL
	gHYGm3Mj2Y9u2KAyjGrv5deDP+zK7PAztc2j1QL4OkYHhrHu+fA3wG5yKXzzByBcpgCaooyV3xr
	+p+UEPy0=
X-Gm-Gg: AZFdTZfkNoxU990Ir2WjqiFwH+mCvJJck1phJIvRA09pFWYg+iq8Kk4L6wbABDPHCwe
	pJSn/Yl8vVhADs7Zu9/EhzgLaevbEiLLPACV8aAZVROdnoCblrWQlMS+QN5HrNxM6O0aoOELIvs
	dK96DfraNl+ohdfPiMidVvDhfz3eu3tMD2On9YoI2BoGTHb1CySRE0giY4VVBBMlYE1wEolCl5S
	xk+nUk2CaCi6+Fmjw4Zbhp0CRDbBz9Xab6xTez2CL03G2FLgbVM87oZOMW3UqkhGSnCH2QEki41
	rEwNgH80pVSzNMMT0qZZbeNHyXJEQ5Cgx3FU3q/L5xGTLXsyO3pHPwf/qShKODaw/Im0pumoqfP
	2Rw5MbEKNNxufuQJKVhn/L1JNy8I5Y6z3fSZnC99XxuWvs2HPg9+DDZcIsVGUXj/pXJ6g3wynrb
	tV0OwT6V35HByZjFUR4POdikIuUofWPA+06PlYR0pt7egzVYDXhukUVjAMLRBd8rM3VYMFxADvk
	Zgsxj08c4ynFfeFs//LK8Gk6W7AQAU9jHl6IcwSNzU9cMJKj93fAXVaMVph3aVmBCPobo/EF4/v
	mGepHyL2tbqkJVJwtAJb97xp8rNcUkjQSk2J2W4JrH01xUsMCnUt8KrTtHkQrQQ5mmd4BZirn5p
	RuSZRdm7cKWqeRHQo7bXyf6lEX9fg
X-Received: by 2002:a05:600c:4e14:b0:4bc:5e8:80ed with SMTP id 5b1f17b1804b1-4bc0ed341b4mr74011365e9.25.1796855565179;
        Wed, 09 Dec 2026 14:32:45 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.32.44
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:32:44 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 14/76] spdx30: Enrich gitsm source downloads like git ones
Date: Wed,  9 Dec 2026 23:31:15 +0100
Message-ID: <ab02cb1081d14d013a9e24d060432b1ed0e065b8.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:32:47 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252420
Content-Type: text/plain; charset="utf-8"

From: Stefano Tondo <stefano.tondo.ext@siemens.com>

The source download enrichment only handled fd.type "git", so gitsm
downloads got the VCS external reference but neither the SRCREV as
version nor the PURL. The gitsm fetcher is a git fetcher with
submodule support and carries the same revision, so treat it the same.

Signed-off-by: Stefano Tondo <stefano.tondo.ext@siemens.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 1e5146d8f9111416c3fc9247b152d1d70b55c7fe)
Signed-off-by: Stefano Tondo <stefano.tondo.ext@siemens.com>
Signed-off-by: Bastien Jauny <bastien.jauny@smile.fr>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/lib/oe/spdx30_tasks.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/lib/oe/spdx30_tasks.py b/meta/lib/oe/spdx30_tasks.py
index 19661152ff2..d15dae8fdbb 100644
--- a/meta/lib/oe/spdx30_tasks.py
+++ b/meta/lib/oe/spdx30_tasks.py
@@ -405,7 +405,7 @@ def enrich_source_package(d, dl, fd, file_name, primary_purpose):
     version = None
     purl = None
 
-    if fd.type == "git":
+    if fd.type in ("git", "gitsm"):
         # Use full SHA-1 from fd.revision
         srcrev = getattr(fd, "revision", None)
         if srcrev and srcrev not in {"${AUTOREV}", "AUTOINC", "INVALID"}:
