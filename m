Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.30476.1796192898622869378
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 22:28:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=YsXcjXCV;
 spf=pass (domain: gmail.com, ip: 74.125.82.181, mailfrom: ragaprasanth@gmail.com)
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38692f62b22so2089991eec.0
        for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 22:28:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796192894; x=1796797694; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ea8/c1fFTyv+SYbYH1JL3Qv58AM/zstwWFBQB1Vlgu0=;
        b=YsXcjXCV9LQSP5QR/0RlJZFAVViG52bRcTEI17GftEKQrz3IoTlN0SW+GvdsLdN/AG
         7UnIkzRZmR036UeTJaBmrbwM+hHPREjZNrxG9dgw5U3VE5Pc1nZK4X7xqk2YXSsK1JxT
         GUlmmps7n/QSuNz7BlAPk/mmUbUYo62paYtEOv+FHImqyRKmpeOR/MXciMNgTY+hUET4
         0bXH/xdKY/aD86TjjIsJaT7np+RRmkSbtkDxUjSUWYYFy4LXMIivcmHNcQkfMFfGAo0A
         aOyXbuQmpLPSPzs1fsNsCmy91/7Ff3ZhOFfj1fYuc+hPw16nF2P4ZSgMkfC0DS9BzFhl
         H7lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796192894; x=1796797694;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ea8/c1fFTyv+SYbYH1JL3Qv58AM/zstwWFBQB1Vlgu0=;
        b=gHZ9xBzMxtepJ94445P5y7b9RjL5jjH129+coyprXDAfBaIouQrIy6FJaHPN56+xEr
         a2oaJ0TydJXIVodZEnn6TdA40K2xvVsn0aYQ4Gkb2CLkd0kPpyRl4cVSh9Zbgdoz6MYX
         RXlDrdOhkNEEnMk5+gK5iNDTCcQSlSQHCi7+PEj3h4p05bMfyxCPy6QHt9Ui7kHRG2Hs
         DDd3Tn6DYJvQ6BdBZtZ1UeWHjUjkl5qt2NcVnjKYdxAk91Kn9MD1TYOy/C1EWfhXMsUP
         Vhz3hk69f09QjBeR+dE/6Tg0JGIEwtluxOnem78+0acM7+i3gDN3tMB/7JUGMgwqZQLs
         PeHQ==
X-Gm-Message-State: APuU4Z9pK8r3zdGDBEuDBg/eadUcwNgnVQfgD8xFmmnszpwMQsoTbipo
	ZDOUABVuiW592Wr6hPK5s9YzHUzFYrQ8GZTPpeOeVxgSPUp9JImHAo1L+22ngA==
X-Gm-Gg: AZFdTZciRAQrfQn1KUJt2LUj1W604ReKSCaz1VPNvonEGPdrdozz/WlQB068I+QcTtw
	O+Aj+kMXMtZnyN1/LVERjX7+zStGQ/FTu/Fr0R9ylW0e884PltkWk+iqYg6kz/S6uDcLbMME2sh
	gKzRXJDwOk9Vr4JGach+aBkwd9WPF2edr7v0orydIBqE5jUBGikaX3pF8VLU1skQGzvrcRVVOU5
	TmrGYTPc+BbC1J4xEeHp9+geYDfjzEQ//oDtsBtqad++bXJLKwW2kLofkOsGZerP73fz2tYu85R
	jt3fzy2rn7SlhvGglf3yMiy3XqqyKG76OhWsZ0qV/dLhfkcVG4pYSkH9zMiHej6TxAT44zfYRc9
	Hhb9W0XOA5nlwcOqRO8gR6Ke4VKRDWZR2o2Qnzmsh7Auy8LoIg213AtytRAj3oeDbnu2uvSnBFv
	uP9F1uMLpFgitZmfrHFpz/cEZ4sSxJuJoCardeY6TtOdB+fbYM4SWktRdaBzNdhEbHSj0js9v67
	Oq6YjMAsFQJQ9e8EGmStvjdcU1A8IRx9TCHhfajunqWA+RNNbi7YiQVpGcU8WuGryxPvj2vXbqY
	SenHcvjp4l8MirplqVZvc50SSuiKwQzOAGgouv72sa/WgozKfuGPNbcRqO2sILLv
X-Received: by 2002:a05:7301:4606:b0:380:d1bd:ed2c with SMTP id 5a478bee46e88-3856f54aecbmr39720471eec.27.1796192894227;
        Tue, 01 Dec 2026 22:28:14 -0800 (PST)
Return-Path: <ragaprasanth@gmail.com>
Received: from prasanth.alps.lineo.co.jp (vpn1.lineo.co.jp. [203.141.200.204])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386d605c894sm55544405eec.2.2026.12.01.22.28.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:28:13 -0800 (PST)
From: Prasanth R <ragaprasanth@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Fabio Estevam <festevam@gmail.com>,
	Prasanth R <ragaprasanth@gmail.com>
Subject: [PATCH 2/2] u-boot-tools: ignore CVE-2026-29007 and CVE-2026-29008
Date: Wed,  2 Dec 2026 15:28:03 +0900
Message-Id: <20261202062803.3544411-2-ragaprasanth@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202062803.3544411-1-ragaprasanth@gmail.com>
References: <20261202062803.3544411-1-ragaprasanth@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 06:28:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251780
Content-Type: text/plain; charset="utf-8"

tools-only_defconfig disables networking, so net/tcp.c is not built
into u-boot-tools. Same status as on wrynose.

AI-Generated: Uses Claude
Signed-off-by: Prasanth R <prasanth.r@lineo.co.jp>
---
 meta/recipes-bsp/u-boot/u-boot-tools_2026.10.bb | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/meta/recipes-bsp/u-boot/u-boot-tools_2026.10.bb b/meta/recipes-bsp/u-boot/u-boot-tools_2026.10.bb
index 9e7a178310..676d5b49f8 100644
--- a/meta/recipes-bsp/u-boot/u-boot-tools_2026.10.bb
+++ b/meta/recipes-bsp/u-boot/u-boot-tools_2026.10.bb
@@ -2,3 +2,6 @@ require u-boot-common.inc
 require u-boot-tools.inc
 
 SRC_URI += "file://0001-tools-mkeficapsule-Detect-GnuTLS-PKCS-11-support.patch"
+
+CVE_STATUS[CVE-2026-29007] = "not-applicable-config: tools-only_defconfig disables networking; net/tcp.c is not compiled into u-boot-tools."
+CVE_STATUS[CVE-2026-29008] = "not-applicable-config: tools-only_defconfig disables networking; net/tcp.c is not compiled into u-boot-tools."
-- 
2.43.0

