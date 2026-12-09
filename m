Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8410.1796855595133880618
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:33:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=QShlNcxh;
 spf=pass (domain: smile.fr, ip: 209.85.221.51, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so1042292f8f.0
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:33:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855594; x=1797460394; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9tcpN0wt1nUBH9dDs/R97p1yO06Nvqo94btGU0yYgFU=;
        b=QShlNcxh7U1rfo3wB48O31RkD/iyCYxnOOA1ykW3V4HE1aHiSRN0Hq/Rrx5nHfgPBE
         vyLRz46IaEUYrLHTnI1P7EACP2vP+AXdAQdYfi3fdyHcLZxMq0hLbPclz8HEHYUB86nb
         M3XJ5WHB+24TmPBzdhj4ZPeRRZIQMAeDAipvad0RXuF7FrXjzjXS/zMLnhUCtP6zOPoV
         ZbyzGH1wAp672FGT64DzIeahJ8Wx/pGSMlRlgjHx2z4cNOuChdiFQDVw3Ud+3SP4jkjK
         ZxRd+baIPRWn+zpSKg66qTkg6CLXRYErCA97BuBpAAn6Oqsidk8Gd8BAwj6sM+4zYg3x
         eAWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855594; x=1797460394;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=9tcpN0wt1nUBH9dDs/R97p1yO06Nvqo94btGU0yYgFU=;
        b=WW1cLnbdG8IA2LqQ79AdKff3OvcrXrYQoqgvBYFvULaSWq5Q5DruDMTx+Anm9BfK/H
         lnr2PoMekmzLchLhC2xB7PbfqhQpVuv6IWbRd4PndudlPetZjdX/xNHBx7lxTZjYO6YT
         NycshW9opT5wIATyBFSyc6wZ9dEROQjWEE0t7dQBzBTcadWlXtAU3Ig5MM0wFsJ1eavA
         Fs4f5XzW6EFImKDnOfnyhJXRVZ6HacGos2JWDCcHb4ZzYlRklq3Sn6uTVLykrKKIFv/E
         6TrpomBsHCAMk5BfnGUzBY8lbnTzgHGYXMZ+w+oFnPYhMGp0Pf2FoUemxRG61dB4VgG+
         A0Nw==
X-Gm-Message-State: APuU4Z9fomJCgexUQh+/GEpDKelctZl7l7YFGU6mUripNlzz5uOd8SUT
	omNPJzHR3Cy3LBdegEOrZzW+z1UAeUqyp+rKhcW7mqlCzchRf6aArzy4mYsMI/31IfUTrBEW3YM
	9Oub8Y8g=
X-Gm-Gg: AZFdTZeN09O2dXrq4A9WtTThe9xlpEblfNywaxACwt0kOi9tWthBaF6QonuO6v/vSC0
	9N91lMta4ES18xsgXD0ilq2NHiKmZEm8mdG6E0d1/8Szvfn8VJEhBcEPtjj6dV2uF88CElW24AA
	DeRidOQqNpL9BG/VDFBQKl+D++Ors5IU4fLk5zy5IAukbdz8ZLqAGWCSCzqSrhL7LFtIpe3gNxz
	e/KH/1kpjv9AKNgRs6o1Ad8ssEqs+tbhlb9Qb2c3OEFtnOarQHQ73eq0gTGS/wmL+olJ0dFCaOe
	/bUrG4d7cSbyTRRNjqQE+QKKOD/KX8qDUCW5Flh/S0A61smAPNEGj2rVRx8fqgQX2bWmZkirrUV
	Fc4T1SINjL8SGNh8kOcfz8nJKVtARSazbBWVpAtnuzvt/mxQJmM3iUgV1+KnHUndmRov2DV5G5Q
	vnJl3umUAh0Y8Y8kzW866gNN+2BIQsIivl9VzeouyvMvDIodBzA0Vi+RRDDfKIX7KhK+RPObyz5
	NiV1/vvlxZExmxdfTSI+3kuSP0F6R2q8vnU+vzzNWpH0jBbXlJnn74aZfuqP/1s7IafBxHTiLoZ
	6U6wwXkmY4LYAHBpXV1OsC62Ma5bF/rHRXvM/UoYNUzylucxGxxLkxR3lFgrvMqFHvJIGySjXEe
	0bighIURZnrJC5BRQcamu659wsMSL
X-Received: by 2002:a05:600c:8b46:b0:4bb:fb24:c507 with SMTP id 5b1f17b1804b1-4bc0ed59e36mr80678725e9.30.1796855593685;
        Wed, 09 Dec 2026 14:33:13 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.33.13
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:33:13 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 66/76] yocto-check-layer: Skip initial signatures unless test_signatures runs
Date: Wed,  9 Dec 2026 23:32:07 +0100
Message-ID: <2be0846d0ce9256f09d39ebe98f35c67e2a15e80.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:33:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252472
Content-Type: text/plain; charset="utf-8"

From: Otavio Salvador <otavio@ossystems.com.br>

Only test_signatures compares against the world signatures dumped before
the layer is added, so a run without it, such as "--run-tests bsp", spent
a world parse on a dump it never used. Dump them only when --run-tests
selects common tests, as it does by default.

Tested on meta-freescale with "--run-tests bsp": no initial dump, same
results.

Suggested-by: Luciano Dittgen <luciano.dittgen@ossystems.com.br>
AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Otavio Salvador <otavio@ossystems.com.br>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 34c0e63b2d14ca1eeb30cf6cd087d5cb5327e19f)
Signed-off-by: Jose Quaresma <jose.quaresma@oss.qualcomm.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 scripts/yocto-check-layer | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/scripts/yocto-check-layer b/scripts/yocto-check-layer
index 4634672162d..4017b3a2516 100755
--- a/scripts/yocto-check-layer
+++ b/scripts/yocto-check-layer
@@ -221,7 +221,9 @@ def main():
         logger.info('Getting initial signatures ...')
         td['builddir'] = builddir
         try:
-            td['sigs'], td['tunetasks'] = get_signatures(td['builddir'])
+            # Only test_signatures, a common test, compares against them
+            if not args.run_tests or 'common' in [t.split('.')[0] for t in args.run_tests]:
+                td['sigs'], td['tunetasks'] = get_signatures(td['builddir'])
         except RuntimeError as e:
             logger.info(str(e))
             results[layer['name']] = None
