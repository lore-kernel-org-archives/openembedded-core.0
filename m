Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8335.1796855589077292974
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:33:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=VGG3dwyb;
 spf=pass (domain: smile.fr, ip: 209.85.221.51, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso1045992f8f.3
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:33:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855587; x=1797460387; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ar6Til9z/20hTxz0dm/JrY/kA8//e0wy5p3AGOYwzT8=;
        b=VGG3dwyby/VYjYz1canpRrIlqJuVL3Rw5YxTDYgCrZNKgztiCmm35IcQMAzw6Tby4o
         S2Mj6AtjUquGggeiTxCM3lj/tfnZ5M2EtQyeBfZE1RqfmeaQwij5C4qGiSl6hKjHJMgs
         ztTnJMN/6ldylRhOhiv+tYvICgAi+/i41GQPU63IxJUX6OvYXGPQ4UQy+g7YTaNMCSgJ
         RRXamUEkmvppVIoUpuqLnRw17sXWl7kL0FN1U8aN4tPgStNGaipwuTSRrkr/FEfJBCt7
         bJHvatXd2kVTw9ofSfBQNE/Zz9NaqVfge7hBNJwwfm4QcnNlfACrQY9faSa2bEGEPUpR
         PxlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855587; x=1797460387;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ar6Til9z/20hTxz0dm/JrY/kA8//e0wy5p3AGOYwzT8=;
        b=13eNqpbVASAhFFuFQMoVqVwlgkH6xxsEMVCnVT1CZrpBLBhXKqxi/+iQuRsMuTeE+R
         FBRLmng+A0bMMCTKbLPkO3smySxrB3BUluTCTZjMYEgOjh3P0bFRcjEMVNASCVZyk9Q0
         kV9GNViXgS23NEdtJCqjoRNTCALTcZPznJ3yWoi3AHbmq9QLlrQfdEfzhlLUrgAxM/no
         U5KtfFI2mAERsMYfV4hYw5c1Qg0MytzdOAV8b/TmIdR8bec2hJ2HCVmmVy1OXIr2UdQq
         wSCYwWVM0AiuXg06LPKThXx4NJ9J4/eKzp5vEn+9Cy3PVUEBCsnmU9HMu3HJRwda4jjq
         Vahw==
X-Gm-Message-State: APuU4Z+pdCwenxK13Q8l3n9bzYsLbovluuf85y5EN1yjYEhH5CKbUpg2
	UlxQZfai+olBjatWNAPAB+Oj+DpgFIEBWwotnuFZDpMQG8kDvUacEeYvldThbW2DPEFAEBMFUis
	WQfjedF0=
X-Gm-Gg: AZFdTZcY0C5TtW7keEdbChdTfV9toTllZdK+oMNR0NPhaV9N2P8yPsMdW9srjvQvHMt
	fHP5tuT6cricRn07lRPFy7KS60lbNBviEyVnZsz1GWYrippQZcJqISkYIrHAjb10ZuK8icgNhzo
	Kqsw+IWvDXfx/qbO0ybvFktp9sLt1/CBqu3yIe+yWhvvAwII8yiwwMYAnU441wkMpMuktRtXa/F
	m6AM+3ib9shUj7ykIZVF8f2Su2khFrZ9WPEIwzzfPIv4YuVOylZabk05ElsBKqNNp1xVo8HnTxk
	prpyXibTCldGaTZHn/FYLGEaDdAlNT+csyGs6XhTwtQEtYWq/DHg2oBjyFXfdN+pMCmM6TL0zHU
	Jhd5i0bRAkuGlygeCkTv80WVBnMHA5O8Pb16jWiNOziUqsCmAe/PPjlLqMaHv4p1tqhO2ceVBWQ
	k/d1ocwhMfjM9JrKKVK7HXi9xdglukH35zTkI/Bsi8vpkzAF3cqbsaV7b5oQ8RnDLdmTBfnmY0t
	DTGPoIILT3CAxXuHh7CaCXZQadRHKKWwhwi150d1GzImcFXw0GH1AiXvfVmO77bu7Fm2E3P1UnI
	K2uobCISb96cGZiJjD3DhIFGylVAmiR5Sva0aOhALLMgP3Fxjwjz+ejDjJ/8QP8bJGEDZoroxY2
	uGG4nyG3paK08KCQ0n4DKu4NK8rMf
X-Received: by 2002:a05:600c:3553:b0:4bb:e92c:f0eb with SMTP id 5b1f17b1804b1-4bc0ed1916cmr80200245e9.17.1796855587567;
        Wed, 09 Dec 2026 14:33:07 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.33.07
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:33:07 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 55/76] curl: fix CVE-2026-92386
Date: Wed,  9 Dec 2026 23:31:56 +0100
Message-ID: <335080c566a86f1df135bb1365f7e513d46021eb.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:33:11 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252461
Content-Type: text/plain; charset="utf-8"

From: João Marcos Costa (Schneider Electric) <joaomarcos.costa@bootlin.com>

This vulnerability, marked as High [1], was fixed upstream [2] since
v8.23.0.

Backport the fix to curl v8.22.0.

[1] https://nvd.nist.gov/vuln/detail/cve-2026-92386
[2] https://curl.se/docs/CVE-2026-92386.html

Signed-off-by: João Marcos Costa (Schneider Electric) <joaomarcos.costa@bootlin.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../curl/curl/CVE-2026-92386.patch            | 33 +++++++++++++++++++
 meta/recipes-support/curl/curl_8.22.0.bb      |  1 +
 2 files changed, 34 insertions(+)
 create mode 100644 meta/recipes-support/curl/curl/CVE-2026-92386.patch

diff --git a/meta/recipes-support/curl/curl/CVE-2026-92386.patch b/meta/recipes-support/curl/curl/CVE-2026-92386.patch
new file mode 100644
index 00000000000..3e8f249b693
--- /dev/null
+++ b/meta/recipes-support/curl/curl/CVE-2026-92386.patch
@@ -0,0 +1,33 @@
+From 58eac7dbcf37290774f48b3464266dcc080fd700 Mon Sep 17 00:00:00 2001
+From: Daniel Stenberg <daniel@haxx.se>
+Date: Wed, 16 Sep 2026 11:09:18 +0200
+Subject: [PATCH] cookie: accept slightly longer lines in cookie jars
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+Closes #22964
+
+CVE: CVE-2026-92386
+Upstream-Status: Backport [https://github.com/curl/curl/commit/445aa87e13f91c94bc742f54343a2eac924e1765]
+
+Signed-off-by: João Marcos Costa <joaomarcos.costa@bootlin.com>
+---
+ lib/cookie.c | 4 +++-
+ 1 file changed, 3 insertions(+), 1 deletion(-)
+
+diff --git a/lib/cookie.c b/lib/cookie.c
+index 3255668ec7..12aae672dc 100644
+--- a/lib/cookie.c
++++ b/lib/cookie.c
+@@ -1181,7 +1181,9 @@ static CURLcode cookie_load(struct Curl_easy *data, const char *file,
+   if(fp) {
+     struct dynbuf buf;
+     bool eof = FALSE;
+-    curlx_dyn_init(&buf, MAX_COOKIE_LINE);
++    /* accept a little longer lines so that a full cookie fits and does not
++       abort the file read */
++    curlx_dyn_init(&buf, MAX_COOKIE_LINE + 48);
+     do {
+       result = Curl_get_line(&buf, fp, &eof);
+       if(!result) {
diff --git a/meta/recipes-support/curl/curl_8.22.0.bb b/meta/recipes-support/curl/curl_8.22.0.bb
index 979e416249c..4c6a088e62a 100644
--- a/meta/recipes-support/curl/curl_8.22.0.bb
+++ b/meta/recipes-support/curl/curl_8.22.0.bb
@@ -18,6 +18,7 @@ SRC_URI = " \
     file://CVE-2026-92388-2.patch \
     file://CVE-2026-92389.patch \
     file://CVE-2026-87865.patch \
+    file://CVE-2026-92386.patch \
 "
 
 SRC_URI:append:class-nativesdk = " \
