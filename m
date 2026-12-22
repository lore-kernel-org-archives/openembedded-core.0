Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.62583.1797898962455993556
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 16:22:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=XZ0ja7QH;
 spf=pass (domain: smile.fr, ip: 209.85.128.54, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so2362885e9.1
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 16:22:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797898961; x=1798503761; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ekFgngMXSvntQlpNi+UVz13cSBFyMpChINTBIhgq2uU=;
        b=XZ0ja7QHQ8gOVk7vE6IaEbpth54zC2BPVHUzRdg1mcFe/Q6aPM5eA6mu0EsHvdy7SB
         NTul+zWHEpA2CQC8qx2hj84OsooxpHETcXBz/MQTZrpinBJza9uM3ROP7kBqT92Studo
         O30G83nlKLawOpXtM0Vg6NmIjwaPNw1jkb6ScmHrw6EZIW9ztAVV0PMmA4umWydYvfya
         gsTGUvhqVfExdzWJVNVHELL3XGzB5CnOMCJE1d6LaKFFBk64wBmNdeEeUmyYVr5GbVy/
         vC4BeC9Q04u//ufBjCGl9nGE0OJni2pmmr8njyUTTMWe6HbAc+jYaUZ9DOx8KClWDiJv
         16Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797898961; x=1798503761;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ekFgngMXSvntQlpNi+UVz13cSBFyMpChINTBIhgq2uU=;
        b=w0Sn5tdAUlK5ql83sttuIka0RQrgsAoLUOJOvqBwDVX92HVDsUZMJViCq+QE8WBkiH
         HXiSLD0I2HKSWYwYFUw7zekPoXhKZzo3qzK8wRtwZW6Z+tz6S74zFNYVvvIs9S/jzwxs
         HK7KD4OTQ5w3vLYh6l2e7LrKtaDwRdEUh50D3Ht+2ZxdI8o78UO9KMkatlij5JVfMWKp
         W2LGoGcNE7gzSxAgYyryuYmif7kbHGdTL7Wkc88zfLoPMw9ciW5M4eH7WIlpCJTTsejq
         178HkwvzdFrIYAsGpiukXf8ho23icG8cCHFqId1HC+CBwK22NOH+hKF06ucoqTx875C4
         GdGw==
X-Gm-Message-State: AB4q+uEoSx2leKrIhYnT01d2pKQeNSwKpggNAN3bEYj/mMt8hUSssoT+
	2j0epZe9IrKBODhtFsTllgLZnwMxePFrDj2ykLAb/t/KXxSIQl+wGBqSzFzeWX7BvGYmypuLNOv
	ZTP7Wy88=
X-Gm-Gg: AZFdTZfIydQvQhSCMxaslBvAP0NynGBRRFAStmlUJJHPGdqc3V6yt093GUmq6JYC5TG
	SHgT90wZ9STwhObTO5uGKHBPWn9dkxbQEpRJNuQ8HlKoohjGMBm8kfhu6Sw9LB1xsZPFVdXIgH2
	MtjmP8gSDjcBv+xYIZHd1QU+JISpnFKJ85ptZusXj+N85BkpsZOZAfsRaulpww4h56RzMyz+847
	SVNqnyWGLY5uZ2jpdQsGLSGrOaArA2aKprjannDCMsQZGgkZU4RjKK5dYFaRuTcSLEnL9JYzyd7
	cNTuHQszfycA4pa0CzjjwxURMOL5pefzbBs39D8+HUuigzDyGiBS9/2uL4jCexA3zT2Z4XGULIx
	hL6aG5WRgjP+4C+2oGSwqHLkT38S8PZKY+uNqMT7xWZCoY1yfl8mR4+fgH4x1Rg+AiIirBjucZa
	QISLXu9t9tMK4GCal3ZnKeooDe9o1sJ1760Rklpxmz9fx8wz1ZhTHQHZLXOnuVMn4FAGEt2TuId
	LLf8kFOWPU9ER1AGjResbmUqOxGzoyrn3v5SCmxeGPir6+xXclaBwfnD8yEzvO+0IwktSFNvClK
	W/0hVyNT2XpMYKOVGlZyshj5bkLIxVHfxFPVeGSICJOmc3thCsfiS3x/htrEl9C9HurhRsnmmGD
	0zOkl0Mc33g15+1wzSzuieFyvQbm6d3uIjF9HDRa0nh8SAwYB0R96qlAUITa59gIlrZCohzc=
X-Received: by 2002:a05:600c:4fd6:b0:4bb:7581:2bb9 with SMTP id 5b1f17b1804b1-4bdcf8b1971mr6323995e9.22.1797898961074;
        Mon, 21 Dec 2026 16:22:41 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm196721285e9.3.2026.12.21.16.22.40
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 16:22:40 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 28/34] libssh2: add CVE tag to CVE-2025-15661-1.patch
Date: Tue, 22 Dec 2026 01:22:00 +0100
Message-ID: <d18ad0eea35b841d5907aaf62c06acfee9421771.1797898656.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797898656.git.yoann.congal@smile.fr>
References: <cover.1797898656.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 00:22:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253533
Content-Type: text/plain; charset="utf-8"

From: Paul Barker <paul@pbarker.dev>

The patch adds the LIBSSH2_UNCONST() macro that the CVE-2025-15661 fix
in CVE-2025-15661-2.patch needs, but unlike the other two patches for
this CVE it had no "CVE:" tag.

AI-Generated: Claude Code (Claude Opus 5.5)
Signed-off-by: Paul Barker <paul@pbarker.dev>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 84aa78fe6cbe84a221ed070f66170abc0e7d99ad)
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/recipes-support/libssh2/libssh2/CVE-2025-15661-1.patch | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta/recipes-support/libssh2/libssh2/CVE-2025-15661-1.patch b/meta/recipes-support/libssh2/libssh2/CVE-2025-15661-1.patch
index 93a9e6eb596..c25f5bdc1a4 100644
--- a/meta/recipes-support/libssh2/libssh2/CVE-2025-15661-1.patch
+++ b/meta/recipes-support/libssh2/libssh2/CVE-2025-15661-1.patch
@@ -15,6 +15,7 @@ Only the LIBSSH2_UNCONST() macro definition in libssh2_priv.h is
 included; the remainder of that commit is not applicable to this
 stable branch.
 
+CVE: CVE-2025-15661
 Upstream-Status: Backport [https://github.com/libssh2/libssh2/commit/606c102e52f8447de2b745dd6c5ddf418defc519]
 Signed-off-by: David Nyström <david.nystrom@est.tech>
 ---
