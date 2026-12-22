Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.62577.1797898958033927215
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 16:22:38 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=OXRBv1lG;
 spf=pass (domain: smile.fr, ip: 209.85.221.43, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so104174f8f.1
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 16:22:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797898956; x=1798503756; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XG8Wa9WutejncQ4shGAQkML+zaIutMZrKcMBwA8rYEs=;
        b=OXRBv1lGIpIG7pyYfs7k56yC0XfuekpdZyuyc9DyQZTEDj/SvpVDoR3O7QpvWdTsz2
         JrRCpEGqaFNkvhrvbOnadNP4qusSFh765q0LLpJF6mmtOVILGg7SHHKCTeQbQTfaOLEO
         31HiAaxtgCqlytbNYlKh2Yq1oiX2yA4CN1wFa4BzFE4sfBS7WvAZmVdaltMkgLTgFisP
         k8tD1kUm0lTSAVlF25PH1VI+UYi85Gx9Th5AGGOCa/UTmi3dzLVRrGTZXAAA6iCzWL1a
         XEZyn2s1bUluTvRlu4FtUCycoZfbel5jkyalfBHs1CkzsUjT5f7vTw3T99sjUg+1vVLa
         a/MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797898956; x=1798503756;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=XG8Wa9WutejncQ4shGAQkML+zaIutMZrKcMBwA8rYEs=;
        b=BNodSV4jUyPnJTtdXEwalfmYjB3vHqC4KAfdnC+hEC9d66mpVANtzzEIaQHdyryIaR
         Nj+qnSuFsi5MRaIDbmkpe9xMYTiAlLlTZ4gw6Sgwg5D1fTmf8SLxlOMwpFzzMFM4/D7+
         kolSc4srN222M0bXgw2M95CBhhYnTOAw0luJyb9+gMEiBXI/1G5jeJL7ziUfM3gtX+5M
         47IsolnQt+D1FgtDZWyFWutd+62PZMsWvjXt+/kOvQ4ZD8innhBDN9kUrmarOO6fMQrC
         zZKoUyUx4VEwq8ih2ZrF0Y+zojDNLFxUpttG42BHVAybRzpghb5Fe+mJ4kEzGMIAXnch
         IaXA==
X-Gm-Message-State: AB4q+uEoltJOaP+Ermq8P7zCv2BLOBfCYqN5vxx8eAC14prRB0S2hNl8
	gQGSLhha9tYlXA0oQ/HskJPl40kjL9CVfOMk2FNDBljMrQRhe9cxiQZxEua51E+MDfsTcsJOsm2
	eEKTAkZE=
X-Gm-Gg: AZFdTZeeRCb+l8BrlV86wutjvRKyD/a5xWL1CA7mcdXRjFZY1Euu3FfkW/+LJzR0LJb
	dd/v562lt5ANXn8H4mkHoxIO6paURRvI2wzce90Cz9E94E/2SgSF3d8H/RxVY/1uzgpG2JdVTSf
	KVO+7Cm2wST6e/jC0s2qeJg/beCCfy+6hKyweYwsIKqzou1O8I5Qw0AuWapet0ohIZUt8qUmy4J
	ajahmhJb1cnaQP1vKWbP5oKYPq+Vwff40tYfn2pFCPLsCk28TVT5pE3W7+/olRmOjJEy9KE2kLo
	wmc2xdVVwsxvlMDXs2kOAkGvRD3exfpM5Tvmp0MRndH6azxtyjNS5xYWBB6FD6zzmXUE/rFslUG
	sgZ39gcAY6sp3mk1n3K9F1aZws9npYW+yg6gIBEqlag4FIXMJd7pUB6kY4kkAI6+qrFJ6V2T2vj
	BQ89aSnrCWVVB4BUMoAM4Fjk36sa4AbCz+Gd72EPGCOAJyC1WMdHEjSAVNb1upL003GzqZxZ1bV
	RlOXcaf6syDCAWVWMU/aQX7X8LXNZ60C6CGkptDWbRYZznlBRqZkcXicoYYcWjhSWqfYMg549Hp
	OmDaWRMhJq96oqc6Dgh5QVJIMwtoX0RhXpX9/3iNEHWdZa0QRjdfqHgffSTKbMV9HCOodsDRyzJ
	N2uA/u03VaSJcUMsr14IDnThIas6AcKgi7TJOYZm+DfzXPOYM8A==
X-Received: by 2002:a05:600c:3b8b:b0:4bd:be32:98b2 with SMTP id 5b1f17b1804b1-4bdcf891323mr5605315e9.9.1797898956603;
        Mon, 21 Dec 2026 16:22:36 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm196721285e9.3.2026.12.21.16.22.36
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 16:22:36 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 20/34] cpio: add file to ptest RDEPENDS
Date: Tue, 22 Dec 2026 01:21:52 +0100
Message-ID: <28f9b3d8eed7cd5fc36f9e135862fd3b8279a911.1797898656.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797898656.git.yoann.congal@smile.fr>
References: <cover.1797898656.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 00:22:47 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253525
Content-Type: text/plain; charset="utf-8"

From: Paul Barker <paul@pbarker.dev>

The symlink-tar-abs test added by CVE-2026-66484-regression.patch uses
file(1) to read back the extracted symlink targets. The test is skipped
if file is missing.

AI-Generated: Claude Code (Claude Opus 5.5)
Signed-off-by: Paul Barker <paul@pbarker.dev>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 0ab29b3f1700e1f7e1d2da1392c2f3ba9b7957bb)
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/recipes-extended/cpio/cpio_2.15.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/recipes-extended/cpio/cpio_2.15.bb b/meta/recipes-extended/cpio/cpio_2.15.bb
index 27b37e620de..4dac7b46df2 100644
--- a/meta/recipes-extended/cpio/cpio_2.15.bb
+++ b/meta/recipes-extended/cpio/cpio_2.15.bb
@@ -73,7 +73,7 @@ do_install_ptest_base:append() {
 DEPENDS:append:class-target = " ${@bb.utils.contains('PTEST_ENABLED', '1', 'ptest-runner', '', d)}"
 PACKAGE_WRITE_DEPS:append:class-target = " ${@bb.utils.contains('PTEST_ENABLED', '1', 'ptest-runner', '', d)}"
 
-RDEPENDS:${PN}-ptest += "coreutils"
+RDEPENDS:${PN}-ptest += "coreutils file"
 
 PACKAGES =+ "${PN}-rmt"
 
