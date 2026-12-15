Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1519.1797377996591585790
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:39:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=Y50nW7xP;
 spf=pass (domain: smile.fr, ip: 209.85.221.53, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-48e47347279so978468f8f.1
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:39:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797377995; x=1797982795; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+rNKTm9mDc4knYUuoRzemoMMxwog2LshfF34DgmgWN8=;
        b=Y50nW7xPNef2BYz3wN6OJFzKgmEnisFey0Z+91WAImTr6NrMQLK8aZhA15qv+O8lh+
         8A1bVq7YvoW+0TpoGXzrVPbUYCc5R9T7a9JR88KElvVHKxl8naWd//+D7/YH1MB36poZ
         FOOWrPcXMT+T5+/DOOmAzJU1iX2Fwyi8G4np4BUMS5b4Tozxx7wyWZ0JJekHL21bjYIe
         LbStG1Ul64ydHsjjw7OxGU8REYpXdv9qI5nvOumYiFvrKheMAuC/x/JDup7ryuOMyfqf
         IvGzg1GGNVQ4dMUb+vMNrBLAJ6uH2crWV/+SRHmWJZPELVbVRf2m94sL+Uj2szUWTt7Z
         vFbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377995; x=1797982795;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+rNKTm9mDc4knYUuoRzemoMMxwog2LshfF34DgmgWN8=;
        b=QZhDyF+HqVaAu7tyOqZQPTHQwvMyiK2l+34E06CbIPw9UaH+6Wnqqbh5cfzCYmgC7C
         l903zG4PONVyCpjKzB6msJwFB5eUUcysSg4yj3bl+RNb2JWHKxoN5GI5KOLa7tRy+9m9
         A0DndyaTvzv03JR7B92EZdH3vAfHyLrnpoe/eVKYxz2Kem8/4D2MsgyLFURJ2c/ZJHvu
         dXEQmX45+YvQFs2jLTLI+UaVT9HH23tHsN3muRDcAhprLx6xta1WT/qQpwRw8voRxyTF
         7DaJnPolKJBwGkFmAyXu2xbq2cTFxc9Fw1t5KwGXFeLAWWis0atJiXt3cU/pxP9hNd+n
         mKkA==
X-Gm-Message-State: AB4q+uH8wdHvbpsKzZsb1BN/omZqYOauwB86JmOregbpVLY5DcWclans
	OhSAL2pLgwkDe7HWdo1HCra2+oT8gAkndhlgAlVw25KY0Ght9+nUHYI9Girgw8S+i5TWu16ACKP
	YtCuv2Gk=
X-Gm-Gg: AZFdTZfIC9FrDjw7KlKZXwjwJzBdC9D70T486vKDdVulJmROc7M3zuyvKMpGkwcNfXz
	HQEvV8pvkTQBM5iX9SphPhzuzOLFh9D/RFcu2F2OgV2K8xLxhctPpbRVX/BAI3L7m4WiqT1aNwo
	pI4pQnmhcULSZk9t8Tcj16S3nj3rKnPQELBLGVBG3bO1t+H+HjF5rspZaF7Hgh1OUHvLu7fz+oq
	IRs9Y+QSoILfqsDFgTQXPU4CmEz6USsUBVWSvtnNqISUzhST9kWpZFAGMUROc+4IlJbyByccJTM
	FrbX9QSGNglmEMV0L4nqNSJnEdNQABVwB17bUYxZzGgWJSl5hD5RAQRFEsqXmB8aviIwuuTu5Lp
	hEQC6K4Bn0Pl6eT9M6L8JfVms3FGH7cXQAmuYHswrQ2EBHuzFlgPPM8zXmGiQoO6RqKyqqteNmm
	D0595Bf6VnrwoB5XAuib++5hYEvASWJbAeLLGzCvmzdaG4RegsTOoMwqmplCDFiMK4buw4YHlGG
	/30wFRFyDXSa5wnhK+yD4HX38bWJ//3DciKv0UCU+veSadI0Q050NNV7xXrHltMQu5T2SNQZcnF
	T3T+B+YCFo/MOzCoXFStpPRndetvD25ICKuWaOj5AJarcDBN8Js8L0bYWIPIYZ/Mytgw7Jy0HDT
	vYRU5JXyd7bGBrOGKPE4ye72tvV15TYDfoqvRCJjVIPoChRygmg==
X-Received: by 2002:a05:6000:40de:b0:48e:7470:9e98 with SMTP id ffacd0b85a97d-4ea7d89e1d8mr731650f8f.39.1797377995162;
        Tue, 15 Dec 2026 15:39:55 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.39.54
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:39:54 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 36/78] vim: correct CVE_PRODUCT mapping
Date: Wed, 16 Dec 2026 00:38:31 +0100
Message-ID: <3639b1d9787f8086c1045319682dd780e7c26612.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:40:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252993
Content-Type: text/plain; charset="utf-8"

From: Devansh Patel <devanshp@cisco.com>

The default "vim" mapping uses a vendor wildcard and also reports the
unrelated JetBrains Vim plugin and VSCodeVim extension.

Use "vim_development_group:vim" for the historical NVD configuration
identity and "vim:vim" for the active NVD dictionary CPE and configuration
identity.

Signed-off-by: Devansh Patel <devanshp@cisco.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit ef202e90a5f11e6c649c8c5812e507d9c8bae3c5)
Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/recipes-support/vim/vim_9.2.bb | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/meta/recipes-support/vim/vim_9.2.bb b/meta/recipes-support/vim/vim_9.2.bb
index fee9f055e9a..d31d277faee 100644
--- a/meta/recipes-support/vim/vim_9.2.bb
+++ b/meta/recipes-support/vim/vim_9.2.bb
@@ -1,5 +1,7 @@
 require vim.inc
 
+CVE_PRODUCT = "vim_development_group:vim vim:vim"
+
 PROVIDES = "xxd"
 
 RDEPENDS:${PN} = "ncurses-terminfo-base ${PN}-xxd"
