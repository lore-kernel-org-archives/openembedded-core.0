Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2486.1798747738287229795
 for <openembedded-core@lists.openembedded.org>;
 Thu, 31 Dec 2026 12:08:58 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=al9T7s60;
 spf=pass (domain: gmail.com, ip: 74.125.82.54, mailfrom: otavio.salvador@gmail.com)
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b546061d58so4149742c88.1
        for <openembedded-core@lists.openembedded.org>; Thu, 31 Dec 2026 12:08:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798747738; x=1799352538; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LnvNNbdPcHYT67DrR+ExNtCCLWAjg5jUoN/MuWI3rA4=;
        b=al9T7s60ls4o/WdcV94jynAbpKVIDanIPS5QasLZ6h9/QAAeaB2jNa8+OdfSW13S4/
         5Bq7x1YbHPp7XrNOOMV+Vcnq16Jp0MS5jd7AVmgDjgNNM+oNxwlffTC3V9bRNrpXGg4X
         McYDulilDuOU34VJO0hprfqGIPDj3WTEUxJTyES7Xfsd6rPhfrbCzVWlpe44rTDs3GTK
         jqOiwcRnh+YZ15CBvuLyFn6TI7IxYNmWrV96bSI9Zb32Q7rVXzLU5TIDaaoIQ3QrtBzI
         v7rKi/B/WceliNVqbvtmOU2Td2gxBeI/tuT68xsDVO3fwKisqf0ldJ7sqAUHLayMrNKF
         7dYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798747738; x=1799352538;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LnvNNbdPcHYT67DrR+ExNtCCLWAjg5jUoN/MuWI3rA4=;
        b=QH73CkXBgXPsD6Tem0dccDyEZxu1xeOGqZBAmZ6WXvdzOuRBnlbhnB4EeRfqs0YWtm
         WVYixo4RPZkffLFexcTHgaH2r0oOY5ct27oTmBhfv6ZzwR1VbQjoX7A+l6a7jiwg/6sg
         IjUZzkz7K0W3qe+h+MY5FE3SAUyhvmr0JwtLKRBSCwc9Hk5YDavp8HMQp6CGVDB1fMGe
         aOpjRMwC7wDsKLrViyQrYj4Q2GJD2PnUu9L1IH+8NH4rr8yqWEkqOjY5qSKoJQlQrJ+R
         O+2jKG7zr9iDQe5Xo4r1neqCK6czTwo01FU9YQuj6pO44s1C2FjH4elE2v26XHt1vFxk
         8Org==
X-Gm-Message-State: AB4q+uHriXdO7h+VAMfyNomRrMSvEkcEOxVDPkHolVnXgnUsH4VddOK/
	TzxrteV6Lq40djpvHvXGwfSvQNdj0tBzUvLeO6xo6i4pRCvqlzIpv6nyS5Ikq/Ky
X-Gm-Gg: AZFdTZdWMY5ScJMwxgIKt/2qvuIESx+9kY5dZIsXCegbEE2MtYqfSOubtv0BhQ+MrJG
	40xnnLu02gkV0/eIxsExmoUK8RTiPz9LZRpot9te7xw1GU883gPdNxYPl5s64S/+30ehJwOD5bx
	+Mgo3uBvGEhKn/TeS83P3dkEzH/VETS3gx7qVlFF+4YkEY+5JQWanndL7YCbKB+q5m1kJXOhi6R
	aQdTJBYm0JCeW/O5+cgRsGcZlPTYQnLk7LfYIx19Kxb3+lIGwtPi9Sn+jvrwtM0uWWM+iRoB9ye
	RGJK8o7dhtkO3NRc0NO46Ana5kqvZQOQ7ansd82sj2qrKCD3/USnZvDWiQT+0GOSuh2aCP7pG7B
	InmnhzSLM3yUkrSVLwXVGzCPgvyHbkDfujb8zJ1y9NqD1o8IjmeWDuGdqqmFoGCeZ6VGVIAJLfu
	HhLv5rwVNQTmuQZVzqQgBp7F0SdOa/4o2/MVdauRV8JBiOmQFOxT2DrDCVbsK8iUbZaol7TkkO9
	sV0BrtUjfOj86/lsz6r0s2lk//l43F9oqdYxsIyBh2K/m9kBkBZ1xIsYcqG9Y/r87Oz4c53f/tA
	QxEkSOIEgXMM4M2gXmC4xgCcewswlxzOah4G5UbbaDK2ntfq3Q+ZvP7t6yny2V8e9W/fG7bgxv4
	uuVAzdY7rsNir20/5RVTPcJWDOLLzoJV2ssxgQUaCzkNZkk84NoSYcEK0RDOWphPc5EU8Q7+V6w
	Y88uoieqYyv3aBB3sw344ujevVpwFKyve7JY40LIgGmpM+61TeXSMi22sEHIVIn841gDdQ5pm8e
	jxLXXKXfpsMAN9J32xqyVz0kNSle68rYgYrYN6MpQ==
X-Received: by 2002:a05:7300:7309:b0:386:c4f1:bbdb with SMTP id 5a478bee46e88-38b278cfd7emr44716022eec.21.1798747737483;
        Thu, 31 Dec 2026 12:08:57 -0800 (PST)
Return-Path: <otavio.salvador@gmail.com>
Received: from localhost (200-163-147-15.user3p.v-tal.net.br. [200.163.147.15])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm50126813eec.17.2026.12.31.12.08.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:08:57 -0800 (PST)
Sender: Otavio Salvador <otavio.salvador@gmail.com>
From: Otavio Salvador <otavio.salvador@ossystems.tech>
X-Google-Original-From: Otavio Salvador <otavio@ossystems.tech>
To: openembedded-core@lists.openembedded.org
Cc: Luciano Dittgen <luciano.dittgen@ossystems.com.br>,
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
	Richard Purdie <richard.purdie@linuxfoundation.org>,
	Otavio Salvador <otavio@ossystems.tech>
Subject: [wrynose][PATCH 4/4] blueprint-compiler: Skip on target when GI data is not available
Date: Thu, 31 Dec 2026 17:08:41 -0300
Message-ID: <20261231200841.2851840-5-otavio@ossystems.tech>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261231200841.2851840-1-otavio@ossystems.tech>
References: <20261231200841.2851840-1-otavio@ossystems.tech>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 31 Dec 2026 20:08:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253888
Content-Type: text/plain; charset="utf-8"

From: Luciano Dittgen <luciano.dittgen@ossystems.com.br>

The compiler needs python3-pygobject, which skips itself on target unless
GI_DATA_ENABLED, which also needs qemu-usermode in MACHINE_FEATURES, so on
e5500/e6500 machines world has no provider for it. Skip on the same
condition; blueprint-compiler-native is unaffected. Checked with
bitbake -S none world for p5040ds, t4240rdb and t2080rdb-64b.

Signed-off-by: Luciano Dittgen <luciano.dittgen@ossystems.com.br>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 3400665cca4a52400676d761f4a662ac6f656eb7)
Signed-off-by: Otavio Salvador <otavio@ossystems.tech>
---
 .../blueprint-compiler/blueprint-compiler_0.20.4.bb      | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/meta/recipes-gnome/blueprint-compiler/blueprint-compiler_0.20.4.bb b/meta/recipes-gnome/blueprint-compiler/blueprint-compiler_0.20.4.bb
index bf357872c3..d1a8d3faab 100644
--- a/meta/recipes-gnome/blueprint-compiler/blueprint-compiler_0.20.4.bb
+++ b/meta/recipes-gnome/blueprint-compiler/blueprint-compiler_0.20.4.bb
@@ -6,7 +6,14 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=3000208d539ec061b899bce1d9ce9404"
 SRC_URI = "git://gitlab.gnome.org/GNOME/blueprint-compiler;protocol=https;branch=blueprint-0-20;tag=v${PV}"
 SRCREV = "31b62c24a72c1670d2d93dcdf2d130f1ae12778e"
 
-inherit meson pkgconfig python3targetconfig
+inherit meson pkgconfig python3targetconfig gobject-introspection-data
+
+# The compiler needs python3-pygobject on target, which is skipped without
+# GI data (which also depends on qemu-usermode), so skip along with it.
+python() {
+    if d.getVar('CLASSOVERRIDE') == "class-target" and not bb.utils.to_boolean(d.getVar("GI_DATA_ENABLED")):
+        raise bb.parse.SkipRecipe("GI not available")
+}
 
 PACKAGES += "${PN}-python"
 
-- 
2.54.0

