Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8379.1796855569343431898
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:32:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=NJRtG4HJ;
 spf=pass (domain: smile.fr, ip: 209.85.128.52, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so12507395e9.1
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:32:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855568; x=1797460368; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WuFQJAqwAYn/5CelNLseDXMOGLZYTHoQ/vu8fdmqKio=;
        b=NJRtG4HJO/g1mBHfsCqKUM5W8LB/HBIXeDb9DVakIsWVuFZo8YyMedopTPV2xAdIEE
         KcQ6iF0yry68EzDEwIHA6HgbVPbCPyqKSy8eXTmmTpkf2BnyJm55E6qB84Zi4XFzhbX9
         eIGMNkSdV9GiH1ywtZiGaWvb+wehXo4cThQDBSm7V+DGADGqb2fihkUc171Fiwr3s4xa
         tuZQOvjfxvNN6pPZwiKGspqEqVMNLl6GPZO/XMFF0kePJL+Tdcl4ja+Dk+XhZ+B4KDiN
         sFRaglWUC0RFyXY4A6Fv7qTcQ46OqUFfNVFjid0kBShI7NjylFVlKBBBQYlYdxrnAhub
         b4nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855568; x=1797460368;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=WuFQJAqwAYn/5CelNLseDXMOGLZYTHoQ/vu8fdmqKio=;
        b=z7SE8qUOI8JiLk9QsWcnf2fEbolCCO3cxlKgz4keK6hZhS7PjllpWt5FPI4pPdDEa1
         56hN9u9PfFiybG2Vh8wKJkybPFu76td9RTkhoKIANCGt94mfZvruvLHrYpQFRvE2ZWJa
         tmhcAx/v40OdvBdgxtW1yc2J5L5f3jkI/AtZOf9pprDMwg5ylOehluX7REjWE+u37Og+
         CNLeTi/Cz2BtLPiZhSh46RkQzzj2GKu/VKaWFuo5XGYGk0158HZbTlc5JfxkDU1963mF
         v6pp9KFQrtV+i6eV7+omi4vLoO3Ll/oQkEvMD5Y5EXlLNA75FTeuhFByQVAn5pVcyrmw
         CP3g==
X-Gm-Message-State: APuU4Z+epECHCzlGIb3SNR5hLDD7O7HHm4E4j//OGs/wIrE3sAf5a6W0
	04n28dIrvungKU8buthCK0i/EV3XCsdOg0OQWbTLX1yFOH/nHblb83rXkTREGLCSth9HMf7KJzq
	3V93HXw8=
X-Gm-Gg: AZFdTZccwbUiCBlrfYW5b5nqEWDFW64+RnWU0vsh4UgsYSVQqoj7e3Pv9sPMuxrofQY
	1FTgJ/Nfm5c01SzmwNDl16pQzjVxhG+pIl0q2FN7IbeBpeatYkdfWCvqHqEEBBygqL5zaLr7BYr
	t0H3VxPavGgAUd5YUJaMKXBmWmC+12vEYJeoTINz+X/pZ1DEbx+X3Imew3p/iv/NyUjANucG3d+
	WfNQvAVqeSwfJCQFNMB42lLOvEv7kxiYBIhMmA9HsSz97sa0Jz+ex81QOKiDgjqm0OY3etIL8Ny
	HB4S0QRMqLK9iU71mOxgfyhZtE5k+Kb8rszpLEs1YdetRDqPTMaRHHz5qc0QsakeUKg7hogeM4b
	SWJrDctiEle2Nj1AVc5tTt9gasOZ6l4NQBb3+T7jHT/VRrZ4pOH4vkBs60BRQVYmOsIJTf6vM66
	NEAgcy/LftBLaPbXuSCfCvj2ZIU+yG5MbHmHcAv1jm0gE2scRHRR5/6YFKXpvZFK91ZrGD58NWx
	4duOOvqMsGOaIXEHLY4fLXuIXqbDI/8MSSGBO+tvwaGtMCT4X/e3UY5Zj5JjBpnktPZrwbd72Xz
	cAcLtiDPm7Al4dPnHthdsK10ilA/xGGAntNsDzkNBd5+L+fqEfQQtf5bNgtv++zhD+04LMRi1Cn
	7tFkza6ADppBpNuLchuPrEEgySbvH
X-Received: by 2002:a05:600c:620f:b0:4bb:e25c:e9f6 with SMTP id 5b1f17b1804b1-4bc0ed34186mr77142605e9.30.1796855567908;
        Wed, 09 Dec 2026 14:32:47 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.32.47
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:32:47 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 20/76] libxrender: Upgrade 0.9.12 -> 0.9.13
Date: Wed,  9 Dec 2026 23:31:21 +0100
Message-ID: <394598e8a0cc2f84e84dd0b567f2898ae270cc28.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:32:58 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252426
Content-Type: text/plain; charset="utf-8"

From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>

libXrender 0.9.13
Check numSubpixel against numScreens to avoid OOB writes (CVE-2026-88807)
gitlab CI: drop the ci-fairy check-mr job
meson: Add option to build with meson

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(From OE-Core rev: ac37616f068062e1d361f6e16e3c8274cf96caaa)
Signed-off-by: Peter Marko <peter.marko@siemens.com>
Signed-off-by: Bastien Jauny <bastien.jauny@smile.fr>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../xorg-lib/{libxrender_0.9.12.bb => libxrender_0.9.13.bb}     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-graphics/xorg-lib/{libxrender_0.9.12.bb => libxrender_0.9.13.bb} (87%)

diff --git a/meta/recipes-graphics/xorg-lib/libxrender_0.9.12.bb b/meta/recipes-graphics/xorg-lib/libxrender_0.9.13.bb
similarity index 87%
rename from meta/recipes-graphics/xorg-lib/libxrender_0.9.12.bb
rename to meta/recipes-graphics/xorg-lib/libxrender_0.9.13.bb
index e946d9dd41a..667f469e690 100644
--- a/meta/recipes-graphics/xorg-lib/libxrender_0.9.12.bb
+++ b/meta/recipes-graphics/xorg-lib/libxrender_0.9.13.bb
@@ -18,5 +18,5 @@ PE = "1"
 XORG_PN = "libXrender"
 
 BBCLASSEXTEND = "native nativesdk"
-SRC_URI[sha256sum] = "b832128da48b39c8d608224481743403ad1691bf4e554e4be9c174df171d1b97"
+SRC_URI[sha256sum] = "3fe88c609df6782e1e7af2e4de36b2563d70cd70ff7dcb1cda561ad64912bb64"
 
