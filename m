Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.19383.1797702968809371527
 for <openembedded-core@lists.openembedded.org>;
 Sat, 19 Dec 2026 09:56:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=YyhtLIn1;
 spf=pass (domain: smile.fr, ip: 209.85.128.41, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so16137205e9.1
        for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 09:56:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797702967; x=1798307767; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=h13IKOhz4dhziKhGJ4wRCLJ0PEunBkZ90SDuvtge1ac=;
        b=YyhtLIn1TFrxACJuIsg+FXVJ2OcjmiC3zfSs/0YhEbp5zx/kKTRf2zKj+VWubDTp2h
         0ymsqJyQHKEw+y5Yz/p9LIIR/6Uk9ufpRfLTcJ6LKC70tpZstykFQVC7p5LvVlOSuDZ9
         QwYo6aqWEJRvT+AADtRh+GfWj2IV14SmbIdr0MROcrM+oTYEGHg29pYdQAsBt0II+Xor
         MAMdWzl8R/u/LP3o7dlc+rq94uboKG0zofFefLKBzM0QpQF5lMiilg1V9wabzOVuOnDr
         c65uczUA+NS7MrhsqN9VSDRlRfbQEmQwTjOGcDnJjJ5PT03idVMHxHCxeVbCG42JrHQM
         MVUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797702967; x=1798307767;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=h13IKOhz4dhziKhGJ4wRCLJ0PEunBkZ90SDuvtge1ac=;
        b=jKZGDMww3oSjVovmRH2xrhKEvpk273eWZzWMnap5uqAynRI3c6uh4LIRsZhLgXrfvc
         yK0dcHcu4JELOObnKSQL3/1LDrzGgcmveA+5q0QrQiF4objNfvWioftkvtdoZfNQKent
         huX+QzYqwNxNmKJAMQAdcdhu7En3G8MD69EupFi34aCpuufw7UrqLGSwebEnhMJMuqOr
         rfcawniVxRakRt1jBysTLYo0vFGB2BAyEgNumimRROrR3NCL9Kl/lYcert8/JhYEDl3Z
         LdSJbHHBEDCsa/7FQsCAVenUiNiLWfDQPP9mXR49XMG1rWJX9zX9t9vixuCuZ0RSdPb7
         BKvw==
X-Gm-Message-State: AB4q+uHHkh66w5cELjPZhjY3yvfLJ7f5hacD9lOk/5Sd9M/oLPSNuCYZ
	RV3Izn45U30DtJCz0mYlW7O3e25pkRWO3JcsSrXRLd4I4y6MHDSBBOTNYtgpK6i9p2g9Cv5qjre
	ijWLi56M=
X-Gm-Gg: AZFdTZc9oXBCGE9uzPGoFHX5szz3BWF5yvNghFC0OYDiHGPRYTSQiZwG4gNy6QklIXI
	LqpPKzzaB83YC4WOxTzKigUbxOxiltXJXvjZTGIO7HMIx+mZ++SIjoJHWseSrcEEHBDopipJT2R
	h1wToeHKvf1dlJZPzdU505kq8eauL37VujbMaMjHUounK+8aFUJp31JDqDNxlg0i6kc3a7PvLKm
	eP9tcxKCp9xz1M7eIY26d27U3dm4YKFStO4atrH/jI6NjdXG1hdRmCfiyi2eXKrlwwN9/o4uDD7
	cmnwJbVHvzIjN5cult8TDXRcEYig2KWVrT9TGKZePsuDijZ7JdBt/HbGg4payCYdahAr8pRFAyi
	F+7pN7GRuvQtwTom/K5G8xAi9tDG1daWVrDEA63nskLckMwCKd+H8f/Pb3laWw0H9PNFCTH6v4H
	GUQWFqeiU5k+9iwACqQI8bVvhG42VHW/Kf9f00QGyoWcMusOi+XqNSkp01PoteYireTJ/pOFjAN
	XuncWWaY3Sxb5vXJcYMkyF+C0LadDj5ilDV9nugJfJbtWjROuF39I5XUN/iCNfzs2rFk1eYXZOc
	q/K+vspBfG4YTcWBIcgHCTv+lHLXlSiBdddz8WGHtv1Qvj9RmLLNn12awc30rlx/aPDA+o5zmRV
	vSFy785549EU7WmwcZkBAd4TdThrwJoIA5ZXz3++Nv3WrSmBoYQ==
X-Received: by 2002:a05:600c:4e13:b0:4bd:87f3:b2c9 with SMTP id 5b1f17b1804b1-4bdb256b7a2mr40462555e9.3.1797702967155;
        Sat, 19 Dec 2026 09:56:07 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm79451005e9.15.2026.12.19.09.56.06
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:56:06 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 01/25] graphene: set status for CVE-2026-17025
Date: Sat, 19 Dec 2026 18:54:04 +0100
Message-ID: <787073961eb6d57f4db341bd1298764893b3f646.1797702304.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797702304.git.yoann.congal@smile.fr>
References: <cover.1797702304.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 17:56:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253383
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

CVE description says "The Graphene theme for WordPress ...".

Signed-off-by: Peter Marko <peter.marko@siemens.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit ff8b4f99fc8fa7e3bc11dba907bbbee467d3451b)
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/recipes-graphics/graphene/graphene_1.10.8.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta/recipes-graphics/graphene/graphene_1.10.8.bb b/meta/recipes-graphics/graphene/graphene_1.10.8.bb
index 0d526d3d76f..2878a7ddc90 100644
--- a/meta/recipes-graphics/graphene/graphene_1.10.8.bb
+++ b/meta/recipes-graphics/graphene/graphene_1.10.8.bb
@@ -29,3 +29,4 @@ BBCLASSEXTEND = "native nativesdk"
 
 CVE_STATUS[CVE-2024-1984] = "cpe-incorrect: issue in a WordPress theme"
 CVE_STATUS[CVE-2026-81281] = "cpe-incorrect: issue in a WordPress theme"
+CVE_STATUS[CVE-2026-17025] = "cpe-incorrect: issue in a WordPress theme"
