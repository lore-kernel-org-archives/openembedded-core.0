Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.19113.1797702970352472007
 for <openembedded-core@lists.openembedded.org>;
 Sat, 19 Dec 2026 09:56:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=jijf7UGw;
 spf=pass (domain: smile.fr, ip: 209.85.128.46, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-49d05d51553so19200365e9.2
        for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 09:56:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797702969; x=1798307769; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=u+kaBMJoLizR9Nmqrw91TLMDe0LeXVye3u7+MvAnJZo=;
        b=jijf7UGwGPVR2JO0qtN3RvPwFOot3MMMLFrrmxiVIHk3rllvZXhwEk+ELJ8+RkhSjA
         dflx0lVGn8FcQ+Bv4+GENJPYa2r+t0nz3b1sK3Ma23MFFyGYGIp7f95NQOItd1+xM66A
         JeeJ+3yx3NMaLZWEw+nkYX4H6MIdyFXkjXKTl/o/pxR/UjzSvitq4hBDcxyhPlvRaOdc
         ESR7V6N/l9MOUiMZc3Lptbedm26MFOcoo6bCAxc5qNRJeXZhAjMCe/9aAFwi3Z5fss+H
         NbzjinY7TuLXMJfK4Tfk9xuZp64lwP4kWyCgI/yXJwGC/6e7LxlK1yt+Fq4XhEgruFJ5
         cs9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797702969; x=1798307769;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=u+kaBMJoLizR9Nmqrw91TLMDe0LeXVye3u7+MvAnJZo=;
        b=LXH24P11bULnFfOzgLWgLpSqHM3OGaCBKzSMyUL9l7hj4TqXxtsvShmEVokC+/AXQ/
         osaQY6meeSXenM3AJOjG/7qOZ1Vkq7AdTfWWT57YH5J1c8SVhk5duVJ8DoV7t5hP6F97
         hOYiIHEf4LOrdIUWjMmzf0Qp/tYl7HChZgHfa1pfBPr4ZjE7mYo/VF5USSEnCiUTOdx4
         4EyJpHgaIuh9ar/5vQNpNBf1Dl319zx1b6EzzK66n/9ZyJZUSVjWkxlGb/eaNNcoDUKT
         +sWi/p3DSBjfWVSdAniN0VUaPL4nH+KPRYFxT82Q6sMZqm3mCEaChaZNMj9Do3W1Ylwj
         GQIA==
X-Gm-Message-State: AB4q+uEr91h4vk0QjcUDmDYW7pPUFJd0urinDnT9cJuiC7XZIk38TMwh
	nW28by6ek9wHNS3Jqejnu6TWdC+oCPTuvFlnyxF0cLRM1pDZmFYQu0wzfbcG8vOXd3nsjawgBrB
	QybvJg+g=
X-Gm-Gg: AZFdTZcSTg2Ubv/O63GHVT5rvDBWq/zgapB/en/yzkB/9WCUETq9SpRfQW7fDlj4Cjr
	9DLf5cLZJfBegjh2k2yk3rShY8O769mIcRbyJwn50pHuvWqrvUemLc4xnSRaSCZsZ4mlG+nDZb4
	3nx9Hvfn4asYJIBMKJ+l+OBEu9kxPgP1QBUVulFrOaMxsO+GuVL9z23f6GLhcHhIopQqZI/dakd
	WV+p0ZT3r3vW49+GPqU7MNtm9YLfZJCMR3vDddq9oqr4pUaQpOX9otYEWt1+71nja+rIBhjAvHP
	nNXlkBCYRQVdYddqnDorJpVlzJPUt8vrW8+Zl+FFLBEBuL2Dsup+fk5WlzxgyUq9yZWbXotp5To
	xkh2VAkbUqda2Pjt6OEFG6QW9DQdmoLUsbXcTsYiJdvH2Yl+PJE2C9sylk9aEIG8mQEke3ANUvA
	R13eUqmcvOoGHdJtgJleXncKBhMBn+jSvbxpEjest61nkhVTF7bArZI6PZOtYU8HIyADXTG4XlP
	oGgao3La4gDftGqrnXajWW3BS0bGw69nP23IKtsbnzA+vsz1ew+2GbRMzSZL+clX+cmz+i1e2rS
	5+8ochYQjT2zsShpgzosLnsbz0miNLf8SDu9tbey0Yj/f2YDITaKsKr/siBR3cn3YbeQmGYhkKl
	pOmVWwDUSDJnmGW3EsivxbvQAo9Y3YUD7u1zDxSFuTreanA+g0w==
X-Received: by 2002:a05:600c:3b8c:b0:4bc:2433:520c with SMTP id 5b1f17b1804b1-4bdb2552a48mr37415265e9.25.1797702968841;
        Sat, 19 Dec 2026 09:56:08 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm79451005e9.15.2026.12.19.09.56.08
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:56:08 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 05/25] libxrender: Upgrade 0.9.12 -> 0.9.13
Date: Sat, 19 Dec 2026 18:54:08 +0100
Message-ID: <970133aa9cfbd6b00a78528809000d74c0125da2.1797702304.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797702304.git.yoann.congal@smile.fr>
References: <cover.1797702304.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 17:56:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253387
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
 
