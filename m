Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8375.1796855567593906814
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:32:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=jGCyoAo1;
 spf=pass (domain: smile.fr, ip: 209.85.128.46, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so9120115e9.0
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:32:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855566; x=1797460366; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hdxMVsOAQY2kszVrTX90yknj6Wibg2DGeKjc+KxoL3w=;
        b=jGCyoAo1Lz6uZW5TNQd2X+iVqoFkctllq1D5O50yKyWwXhGgLq9TmbFe3iUbtI3B7T
         Xcb8ohN1zbHyP4vdO+aXHsRPXJVta+x4YRifGNkeyQUWxLBEvNgyEuzBmeNt+63W8bEM
         4V3OXRXB7O5I/MC2JD2NX7Gc9t58KR2aAj0S41Q5oHOA0nZSUOx3e2Aj6AbYTp/goYY5
         zeBdlQeCy7yN05+rIMwZa+2u60wf2y/feJ2IKlmBOv2C3zunOo3IJ0aAeXVdrAkAyP0l
         r0eRpuGuwkUStLY2W0jxG0rKl7R3fIZnGrjPc9E9s8IMrC5xKm5up1l/6zoY6BKbWOdS
         tXdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855566; x=1797460366;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=hdxMVsOAQY2kszVrTX90yknj6Wibg2DGeKjc+KxoL3w=;
        b=doqYzNBHqupwDS2ei+za003iAnANgepyhHH7xa7kcvp6YMHkRZlZ/pXgt3LSDu6siC
         zqS2dK98DiTZaN2YG5sTC1eAzn5V7icpt6SXsZXKPMLIJK9Q9wWLmXyWctOeHL3kGlcV
         vfTr/Gl6al7CPZsYy0unPLJ/mulCGBGYWRRHSEqv6jOU3iWEv7hSdtl3RwD9OoYO4pVy
         tXLl8QrqCOTlJN+7U2kUwSBIqpiMsYQdUW00K1MUlVdH1H631c0rw82PAjrWco30rSuf
         8G5Mzpz7toV5d3zLL+rwz32jeDDH3QqWF67aCKArRUfUhQSo3b10Q6P7l9TNzP8i7rRm
         aV7A==
X-Gm-Message-State: APuU4Z8ureHkcR/0oS9Irtg83/SiRAqM0MQUtQQ5HB9yEMdiEMVAlGaD
	VjW5oUmne3rpeDQ19dKogX87fdnneqmh0mkUkDcMXEUig4ePEhjRTD8bgP40Yrag+R1fyoWUFcj
	pp8MJGD8=
X-Gm-Gg: AZFdTZcpMFE60hOjYrOu/j73nkzG9jnlWBq/2rZZsvmFtLHJoJa794tW/nPzNyy8B/7
	h++YX3DiZA8y9SqR+n8H9ou1Fwag8Bvsl5JexPyDHF0qoJV/kH0NIQcIGtDm/zeWHPMvNIQh0gy
	udgNaeTEee31LXF18XkG15c5F6ALnn2YGWOFvIGZVcA8QTwGlyHwacHR4L17kP/d4X1Zl6zKQaU
	sZFb0BXu5BAdnM52ea99EIOK99HxjJI1LxfSJ7GTt3O19X7LA0MsQaaT38BcsBbmBbSnpNpEu4W
	OT8yMbvmsIQAVbjn26sWpOJ4fN2miNbBagKXqQEQ6eo+EllU3QzfjZkmMq9NPZ19vz5APuPbhkf
	3LDkkvXxVotSnWF/dQcTkvhyDLPZ/wi/qBfZbCZf71/xCJlIUINjHL0BdsOrVmXnDzSxsLZBRQf
	wtQ4+/N6OPmnTRrcLANQ4dAJF7Yx7h5lxkcNCe0A0l5A7OIv3YvGpFMMSEYgIMsM00pDs8HsmO3
	Yy5vssql+3G0PlsRlRXYrCVEUt0RyD2pSm6maZ+lf1nZDEXGSHbVE3bMNDJ+I/uAUYsyPdsstZC
	h/ogR+/cWl8SGesLGTqtyZWZpqCXKFASyWW89of3u9xjqDVbXiIovRIyJ3eqFMP2H1gwOi6iqU6
	HsvUYIUg6yNLFT/CiCCp7rLo7uopuu7H7nt+p0CCEqp71R3TqVw==
X-Received: by 2002:a05:600c:1986:b0:4bb:81b2:c801 with SMTP id 5b1f17b1804b1-4bc0ed26b08mr76708985e9.20.1796855566084;
        Wed, 09 Dec 2026 14:32:46 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.32.45
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:32:45 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 16/76] libXi: upgrade 1.8.3 -> 1.8.4
Date: Wed,  9 Dec 2026 23:31:17 +0100
Message-ID: <074d222c30ea11180413bb6b9c2330ce20364586.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:32:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252422
Content-Type: text/plain; charset="utf-8"

From: Omkar Patil <OmkarAbaji.Patil@windriver.com>

Security and bug-fix point release;

Fixes the following CVEs:
*CVE-2026-93541: Out-of-bounds read in libXi's XQueryDeviceState().
*CVE-2026-93542: Out-of-bounds read in libXi's XI2 class parsing via size_classes()
                 and copy_classes().
*CVE-2026-93543: Out-of-bounds read in libXi's XI2 class parser.
*CVE-2026-93544: Out-of-bounds read in libXi's XI2 XIQueryDevice reply parsing.
*CVE-2026-93545: Out-of-bounds read in libXi's XListInputDevices().
*CVE-2026-94281: Out-of-bounds read in libXi's XListInputDevices() class parsing.
*CVE-2026-94282: Out-of-bounds read in libXi's XI2 enter/leave/focus cookie conversion.
*CVE-2026-109089: libXi XGetDeviceControl Control Type Mismatch Heap Buffer Overflow
*CVE-2026-109090: libXi XGetDeviceControl DEVICE_ENABLE Heap Buffer Overflow

Reference:
https://lists.x.org/archives/xorg-announce/2026-October/003752.html
https://lists.x.org/archives/xorg-announce/2026-October/003754.html

Signed-off-by: Omkar Patil <OmkarAbaji.Patil@windriver.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(From OE-Core rev: b6c5754865ea76ccb565c7209989352deaea2f3a)
Signed-off-by: Peter Marko <peter.marko@siemens.com>
Signed-off-by: Bastien Jauny <bastien.jauny@smile.fr>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../xorg-lib/{libxi_1.8.3.bb => libxi_1.8.4.bb}                 | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-graphics/xorg-lib/{libxi_1.8.3.bb => libxi_1.8.4.bb} (88%)

diff --git a/meta/recipes-graphics/xorg-lib/libxi_1.8.3.bb b/meta/recipes-graphics/xorg-lib/libxi_1.8.4.bb
similarity index 88%
rename from meta/recipes-graphics/xorg-lib/libxi_1.8.3.bb
rename to meta/recipes-graphics/xorg-lib/libxi_1.8.4.bb
index 240215379fe..fb89e3e5262 100644
--- a/meta/recipes-graphics/xorg-lib/libxi_1.8.3.bb
+++ b/meta/recipes-graphics/xorg-lib/libxi_1.8.4.bb
@@ -18,6 +18,6 @@ PE = "1"
 XORG_PN = "libXi"
 XORG_EXT = "tar.xz"
 
-SRC_URI[sha256sum] = "7ad60056f01af4f786cfe93b3a7707447711626fc8da2637bec71a90409babe5"
+SRC_URI[sha256sum] = "ddd6057b89a91903bc2f884d55c8467440906945e482c36547260dff28661afc"
 
 BBCLASSEXTEND = "native nativesdk"
