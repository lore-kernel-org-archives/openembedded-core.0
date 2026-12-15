Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.90180.1797295180521904908
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 16:39:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=zyhRKflP;
 spf=pass (domain: gmail.com, ip: 74.125.82.45, mailfrom: ragaprasanth@gmail.com)
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so204346c88.0
        for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 16:39:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797295180; x=1797899980; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JzXPtF2Lr7Y/N0Qp99k9MzCAst99VhluLp/6Tif9l+k=;
        b=zyhRKflP3ncngRe2GCsYwMjq8DBQLeHveu0EQEiT/5yUl5STXx8KmVJSY2AlNub0Qf
         K/zhOO5pKPKTKq+tY3FNViIUpcCGncA75w86ffeI8cXG1BWHlNkK21b/iFilmwvCazB5
         NFSOW82qfZ98E/s1tAno0UFAJjHuXIQadctzNkYjAvJi6eZeAatn2EZadPbzkLhb3pc2
         hNqr77cgdPc9QAFMjjJ0xRqYchun0IniBmHwdoh5ZjahlVBgjKfijXQOk/jdoO18M6rD
         UuJP+2WVyI3FEZbtPaJedcPJwHJwzxRI/ORL6J9TW0tgfnnsLd2TdfPf01ptV54VqeK7
         JdSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797295180; x=1797899980;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JzXPtF2Lr7Y/N0Qp99k9MzCAst99VhluLp/6Tif9l+k=;
        b=SrBCbcDfNteMXUR91MUA+lUAoHnOQMDOq1rsRvIu1i6Us/nOlLyNjg8wddr4BUvcxC
         1tnk3ip436E3PUoIpoaWU2Wvw+VsPw+SVbGbpmYkqXDk2+1J55z/Adn+nyok3OD1YQcd
         Pvk7H83Ur49IBjythLv22b15nGlAr+2wFg0c2kFueppth6j4ktL2r0uvrR2WINiWNNG4
         ivPV7ven5Bn3tRLD9xGX501hUGUTAs3pWRuYBPTDPPNIEmAODnPZrQMTDfl0Ci3bcfkt
         AxHlNihzFXYfVCFLIdxAb8okGq5uOsOR/806xDAeqheRkVAnlmJbqXFgYx8rSvQ4oT9D
         QIBg==
X-Gm-Message-State: APuU4Z9hobRsR438OdU7eKLmk2dmDEz1QLUeh1lxo1hckCLDsyrYjNIx
	3Qn11s3RKzD8nDZPOVMi/m6GL6nWNviBmIketJKK9zFEOs60wSshqJsyaSmdIg==
X-Gm-Gg: AZFdTZdzIUvSk+5XklPxfe++IgXygfm1Bdh1InHloTFo38AsiwpqPQxrGLEUE3JuNwB
	gQQQOPlJxkco8Ld3SZEOrx+/ctTi47QxYktrQkD6K4v1j54dcVUYHJpbhBCv7hOyZfk/VVkyQBH
	x+y7x9qm+JaB1iA3uASxzFtFN9hA4Uy9kLEXVSOJt1qZ1MyQ8XdBjSKbRrA3IgWoJjQ6An1f1xB
	VCOgPdivP46+MrwrN75L/dhcNYpklV5HnZkoawlVxzAj88sQJT0Gq8z19bYuiF8e0uTPysYUNfv
	ZCQoOnqYSAtAogZNYMzk9TsqJF4B6uc9Wwoeis4RBVsyST7K8C8uyuZ9+DrALkzyQSZndlBm1bf
	htZcbrXD6hxt1rTsIzFJI7YxTWKXkt+J0C7TgybO4CijpVvfYc5PB5SDEBMaHrFajazH2KyDMk1
	IlHSwoV1FgTs3Yud12TCeYG2IxQbE9l+scNyFtF0cmNiGo7FcSpZsM2P9q+xLWfKxvR6EcEaXMO
	LodRyCCPQp+AjrUdYkJzMHD2T0R4KplLt8o1vTB2GfasQ7o18rhVoGCflvxpFA2ZSFf9IxRKR6O
	YsoPJDI3IVzc+yxv0VscLqFJvm2dRQf5FlbCcr/oqpKm1qA6+GgioLMmwZL/eiNJ
X-Received: by 2002:a05:7022:b184:20b0:1a4:4194:fc04 with SMTP id a92af1059eb24-1b783bfad75mr283470c88.28.1797295179620;
        Mon, 14 Dec 2026 16:39:39 -0800 (PST)
Return-Path: <ragaprasanth@gmail.com>
Received: from prasanth.alps.lineo.co.jp (vpn1.lineo.co.jp. [203.141.200.204])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841c23f6sm460187c88.11.2026.12.14.16.39.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 16:39:39 -0800 (PST)
From: Prasanth R <ragaprasanth@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: richard.purdie@linuxfoundation.org,
	Prasanth R <ragaprasanth@gmail.com>,
	Bruce Ashfield <bruce.ashfield@gmail.com>
Subject: [PATCH v2] kernel-grub.bbclass: use KERNEL_PACKAGE_NAME for the image packages
Date: Tue, 15 Dec 2026 09:39:19 +0900
Message-Id: <20261215003919.337005-1-ragaprasanth@gmail.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 00:39:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252854
Content-Type: text/plain; charset="utf-8"

kernel-grub adds its scriptlets to kernel-image-<type>, but kernel.bbclass
names these packages ${KERNEL_PACKAGE_NAME}-image-<type>. With another
KERNEL_PACKAGE_NAME the scriptlets go to a package that does not exist,
so they never run and the GRUB menu is not updated on a kernel upgrade.

Use KERNEL_PACKAGE_NAME, as kernel.bbclass and linux-dummy.bbclass do.

AI-Generated: Uses Claude
Acked-by: Bruce Ashfield <bruce.ashfield@gmail.com>
Signed-off-by: Prasanth R <prasanth.r@lineo.co.jp>
---

Changes in v2:
- Drop the "kernel" fallback, so it breaks if KERNEL_PACKAGE_NAME is
  ever unset (Richard).
- Keep Bruce's Ack, as he said the fallback was not needed.

Tested with bitbake -e: the scriptlets go to
${KERNEL_PACKAGE_NAME}-image-<type> for the default and a custom name;
with KERNEL_PACKAGE_NAME undefined, parsing fails.

 meta/classes-recipe/kernel-grub.bbclass | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/meta/classes-recipe/kernel-grub.bbclass b/meta/classes-recipe/kernel-grub.bbclass
index 2325e635e1..1d05c6a7bf 100644
--- a/meta/classes-recipe/kernel-grub.bbclass
+++ b/meta/classes-recipe/kernel-grub.bbclass
@@ -98,6 +98,7 @@ python __anonymous () {
 	fi
 '''
 
+    kname = d.getVar('KERNEL_PACKAGE_NAME')
     imagetypes = d.getVar('KERNEL_IMAGETYPES')
     imagetypes = re.sub(r'\.gz$', '', imagetypes)
 
@@ -105,7 +106,7 @@ python __anonymous () {
         typelower = type.lower()
         preinst_append = preinst.replace('KERNEL_IMAGETYPE', type)
         postinst_prepend = postinst.replace('KERNEL_IMAGETYPE', type)
-        d.setVar('pkg_preinst:kernel-image-' + typelower + ':append', preinst_append)
-        d.setVar('pkg_postinst:kernel-image-' + typelower + ':prepend', postinst_prepend)
+        d.setVar('pkg_preinst:' + kname + '-image-' + typelower + ':append', preinst_append)
+        d.setVar('pkg_postinst:' + kname + '-image-' + typelower + ':prepend', postinst_prepend)
 }
 
-- 
2.43.0

