Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8381.1796855570699049075
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:32:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=ixNU2E0M;
 spf=pass (domain: smile.fr, ip: 209.85.128.50, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc08ef4666so2980015e9.0
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:32:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855569; x=1797460369; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=S8dhc3fDSPMgG3f5uBK8qixz1wuYUhMvi5g1a/jBHbQ=;
        b=ixNU2E0M3kKmZdBZ3dOtVkCA5Z9b4XiXYzLBFeyVEqBuhwjMXFRLsQ1Q12rWP0g4uY
         TsQ7dGLBkDrsparx1k8kJihSB00N1R6iTUsGfxPUqoUGBlH8+v76iNnzCUlLPWvmxgD0
         U6Cjs8R6GFpPcoyL5e009cRhJU9PhLX91ESyJKylydSoQB4dLFX5XVXpw66oo+es7HM2
         F1v7mDtmT02AvmY/XI8KfeZEUVCUVgj+1VI2WlgP1GFLMyQweC+jfjAXRVAq/h/JYaqS
         GKwGe7Q80Cf9ORXwl+TtdSULyzmoJN5Z1UDE9hBgVXYApy5Yww7I0Ds1F7l8m17kFaq5
         CXvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855569; x=1797460369;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=S8dhc3fDSPMgG3f5uBK8qixz1wuYUhMvi5g1a/jBHbQ=;
        b=SKp+TfUAVdq1nYeyleqCt+3uLBQs8lujAaphvDBflPcZFLcrefqAV4C+/bNBk5ksCh
         gSSrX7RPyyim9Pbj14hWZd4R9OnmifHJeUAV5yOq/iXOgxukC01Fp4nheViSllx2D4C/
         GvIFU9NXq49t94Ev+zhjzF69dvgDHDq723czdt91axBylZD7LldueiLb3InnNr5v4pqW
         LOEttA/9o1WYBcGhnEIgmx/QE2Ew+KYYtHB199zdrxZYkl25DX7YWaf6/UWjgxSlNtyt
         GHn6AaEpm8MsTOcHJLMWpgTx+MUjbwUuiYy/OQNoE4nu2mNCd8AG1g0qp7TUwUQ7/Iv6
         ffJw==
X-Gm-Message-State: APuU4Z9OP0VYJFT3b0h9L4CWUxdsDcmM+53WKQ+KhrKE/ir9nWq2T08a
	6pSmJlzMbPb3/vAjyaM1ABi94CKBF5aelkv/PqexYnVeFcl94Ufq130KGerIJHM3eceKhQ2yBb7
	GsNR5MyY=
X-Gm-Gg: AZFdTZeRU9QiJXB/QQYUyaGGUbBMP+pB+gePAk7ozRwDJVWO2pI0RnejGbln9Wa5N4K
	WifwWoRDoafN+TDGszJ2uq71nzWUEMjBQGEw6oed5PNFZkMn1ZAFpo7EkVu+KQoJJjpX/s8wnbF
	2/8RTJn9nuDlztC07a0RjJXWLX2koETnr3tnx//LV/rKGQUzU/Fh4hWjH56j3eDUPghx+uHOAcD
	aRWKcd7aPtaSmJdO6U2QprYKmugQOkBgAdeBegVgwS3aqXJp78VQR13KO9GgK/xIpYAXkeTgeq3
	7lhFpC7F2sAlpPAepZCdzSC/KGK1cfFFOA/yY9jJjJYvKd812m3knPL4XRWbUfJQNQGM6nKONFq
	s4gJ8ClLuWFyspGLMZAFqJ2K9HiDiDIN/YrPMHS0irbH/g5v7bR5vEqehYe5mS3e9GmJvrHfI7y
	p4JJleDdebhm7b3Uf7t+J6VeVDX09ldSoeIiSTPu4H58x+GVNqNKBx7oSGNZ737hajgXWgSB2Ec
	s7+4ERwwIiFw8S4jJliCPlu1x+V/52CrV67x/kMqtM/F/SqL6F0jJrVFqmV3tbrFS19ydI2JHpV
	q5I85Rb6YoQ04D06aoOkqL6K4bwSTHZyP5LCB705uGKQE3Gtm5iZ0G/f2/1C2cB6TjGc42BvFSR
	yZpMkuQrD/VTxTr5HitJCS3fAUeFZ
X-Received: by 2002:a05:600c:8715:b0:4ba:4928:8aec with SMTP id 5b1f17b1804b1-4bc19d6bd7emr13089205e9.9.1796855569269;
        Wed, 09 Dec 2026 14:32:49 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.32.48
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:32:48 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 22/76] python3-pyasn1: upgrade 0.6.4 -> 0.6.5
Date: Wed,  9 Dec 2026 23:31:23 +0100
Message-ID: <2830e30bcdcb407d10f0527f8283de315af8fbdc.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:32:58 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252428
Content-Type: text/plain; charset="utf-8"

From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>

ChangeLog: https://github.com/pyasn1/pyasn1/blob/v0.6/CHANGES.rst#revision-065-released-26-10-2026

Revision 0.6.5, released 26-10-2026
---------------------------------------

- GHSA-mm57-4v3p-rchx: Decoded binary REAL mantissas in linear time
  instead of repeatedly shifting a growing integer and slicing the
  remaining bytes (thanks for reporting, manus-use, manus-pi, ucsurf,
  adriank31)
- GHSA-2qm8-x737-gmw5: Reassembled constructed BIT STRING fragments
  in linear time while preserving their decoded bit values, including
  intermediate fragment padding (thanks for reporting, manus-use)
- GHSA-9m75-vc3g-4x39: Reassembled constructed OCTET STRING and
  character-string fragments and indefinite-length ANY content in
  linear time. Nested constructed OCTET STRING fragments now contribute
  their decoded octets (thanks for reporting, alimony, manus-pi, adriank31)
- GHSA-fm9c-5rcf-2q5p: Bounded schemaless container type tracking
  after two distinct tag sets to prevent quadratic CPU use from
  colliding long tag IDs (thanks for reporting, droideck)

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(From OE-Core rev: 3be99337f4195aa4d005342f3098caeba78e02fc)
Signed-off-by: Peter Marko <peter.marko@siemens.com>
Signed-off-by: Bastien Jauny <bastien.jauny@smile.fr>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../python/{python3-pyasn1_0.6.4.bb => python3-pyasn1_0.6.5.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-pyasn1_0.6.4.bb => python3-pyasn1_0.6.5.bb} (83%)

diff --git a/meta/recipes-devtools/python/python3-pyasn1_0.6.4.bb b/meta/recipes-devtools/python/python3-pyasn1_0.6.5.bb
similarity index 83%
rename from meta/recipes-devtools/python/python3-pyasn1_0.6.4.bb
rename to meta/recipes-devtools/python/python3-pyasn1_0.6.5.bb
index 086a21ffe87..08b8255a8ff 100644
--- a/meta/recipes-devtools/python/python3-pyasn1_0.6.4.bb
+++ b/meta/recipes-devtools/python/python3-pyasn1_0.6.5.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "http://pyasn1.sourceforge.net/"
 LICENSE = "BSD-2-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE.rst;md5=190f79253908c986e6cacf380c3a5f6d"
 
-SRC_URI[sha256sum] = "9c447d8431c947fe4c8febc4ed9e760bc29011a5b01e5c74b67025bd9fb8ce81"
+SRC_URI[sha256sum] = "6b11616a6bcf3a40e635f082bb232fa57b5e0dd7f517bd7ddd69ec3794508a47"
 
 inherit pypi python_setuptools_build_meta ptest-python-pytest
 
