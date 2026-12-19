Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.19027.1797701615949316536
 for <openembedded-core@lists.openembedded.org>;
 Sat, 19 Dec 2026 09:33:35 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=z6ipKVCw;
 spf=pass (domain: gmail.com, ip: 74.125.82.48, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5d60183f9so2597407c88.1
        for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 09:33:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797701615; x=1798306415; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f+Pn4A5/c1U4lCQtfrpXOQdVDEvDc/YAEg2lZEphfRQ=;
        b=z6ipKVCw+ohTsDrni6rTDfYjPkXTirYOj4Ec5WfckKDjIuogwIjPNHQX1NM+R4FUU/
         i4H2oP07DprX2mC095eggoUSZkZxEgC3DXbP9EVmz3dc0xInReE7UEL46MCobF0l1Tal
         /tnesbUuh9OiBWuAoDv2/kuZJX7A1wkbzIFLfRN1NlbvmG3YucYb4FBxeXovX0P+Fpb5
         Vp3LERoKskoovLEf24jMSGhYVPdQz4okSXbRLryYqmPMJfVUsdgjDatbGRreeHU0ySG4
         UcEr+KrXAhjgdha/Ef7bl1XL2aCSMsLaefvDhew7RYZGoR+U5KJEfOQbi7n6ztwSwLqK
         0FXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797701615; x=1798306415;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=f+Pn4A5/c1U4lCQtfrpXOQdVDEvDc/YAEg2lZEphfRQ=;
        b=iW5ZRofWSHkdCaTyFGaWKYVCGJxHKiHhKz4Tsk1hsWpc/cjH3RmZLSc7xqaRsXiFpa
         0uWO6urraN2gluUEkod+MMSoa2XL85EavbWoeEdiIh3aJxyQvkmGiBTtdv3nG6GLerzj
         Z0BA66mtlcySYCvz/0YUfNt+LdFL/PFIOkW3p5RlmoEFtFEbISKmvwG+ynR4cDIbiIPN
         xpKTDzK2qsgnqdZliVIIqmEnF/rCR+6tJjdfhWknoroZh3/mpYf+mucvSuv7znIcamj9
         IlcjUx4MxvX61NR/X8QcQTjd1LH/LyTVprAXMhBvIg+0Fw14YT2n6MGcHMr0/P/pxH0t
         Dz5A==
X-Gm-Message-State: AB4q+uENonzMRV1o0xtASJZlgECwiUMN5G6Rp7++++nkbTrAkHsVNBJf
	qRfmchSVaHjKWa5+y1GtoriG/MNkVsbXoYkhcFqclEYI8Fw1q7GKILD1ZOoiVrvx4Dw=
X-Gm-Gg: AZFdTZcp1Ickgl8ThJ8gW6e2dCj/wiacMogzAr3PgjP3cwrcvqsIg3jRVzaV+dFks9U
	ve2rJdSpxP/Ycgnaloq8uIpgfcwWCjCjzj2Cn1NPkr6wkNYuByI13upEY07hUdhEAaCS3x9xN98
	FD3apozgg4rSV44gsRgz25uHoct4YbGnC9Sbls6KDBGAU10Y9BR1CrKLUy0+LE6fiW3i7mf4/zk
	ql4W0rykewuKsiX7XnMhEujbnpF0DM6SdddGeO6P4CAQAk0ocGoAM7J4Z9GpOTdZHd7B5kNv6JL
	lHg/WhM/zfU6J+5GOFL3dtyvnm3qCOyx6H2Xk868KS7nv1aEXqholHPql/pbzkUvlrlfFTfXqsW
	0z460vy4CPqJsT6cZNusYneG6vcHPGLRekeVnwWnIs/hZSsToljQrwghBg17EzZClFSSGLNZU1E
	uuo3SVszmKGTbgGLqqnHCrMZsMqd8TxQSVKWYP3XuatsxU4AWkJmNrnVHIRSLuQFNh820AH8WK2
	njn/KkoRRWCVVqM0BfHyhkr51PB/1fm4arpx4PuCHnCErvi15yoXKLzwgxwpTMGavn+WwMawT9p
	sK+eZKKxy9M/OH+8/1mmTBBb9wWwHpqIu5DwspfBDFFIy/7klNPWce2q2l6oJ2yNgNLPGIypJo5
	5r+CsekFN6tp3AoYcpNPMAEMgHXOrHx/OxtfQ8OwoQHJpDnJ+rOfvuFC38FSLeVd/vbSJ6BgGfw
	/UY/FUuFqEiesf0ofOL0nx8oiV8fwow3nQ/xPdovw06qPBBvV2VKXI5dppo209IuWeHkB3/hzNP
	P/wK8xjNImAO5PvVEmqlesKoCxSLoXkWJDT07fckaDBeKh0OKc7ALAKajlzb/HwNd3H+OSTwfY1
	KOuVWm79mN+xHzUaFlOpFYXWbA==
X-Received: by 2002:a05:701a:cb8b:20b0:144:fdf0:9d91 with SMTP id a92af1059eb24-1c1c351c41dmr1804767c88.24.1797701615276;
        Sat, 19 Dec 2026 09:33:35 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm7510129c88.15.2026.12.19.09.33.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:33:34 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-core@lists.openembedded.org
Cc: nylon.chen@sifive.com,
	thomas.perrot@bootlin.com,
	ross.burton@arm.com,
	quaresma.jose@gmail.com,
	meta-arm@lists.yoctoproject.org,
	peter.lin@sifive.com,
	zong.li@sifive.com,
	greentime.hu@sifive.com,
	michelangelo.desimone@sifive.com,
	mikko.rapeli@linaro.org,
	jon.mason@arm.com
Subject: Re: [RFC PATCH 0/4] Move generic OP-TEE recipes from meta-arm to oe-core
Date: Sat, 19 Dec 2026 09:33:32 -0800
Message-ID: <20261219173332.504469-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217095511.909837-1-nylon.chen@sifive.com>
References: <20261217095511.909837-1-nylon.chen@sifive.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 17:33:38 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253381
Content-Type: text/plain; charset="utf-8"

Hi Nylon,

Thanks for picking this up. I'm in favour of having these in core. Some
things for v2, on top of what's already in the thread:

Series-wide

- Please base the copy on current meta-arm master, not 79040a256b.
  meta-arm has since converted the flags to booleans (2de176a1,
  5a86e45b). With current bitbake, LDFLAGS[unexport] = "1" and friends
  in optee-os.inc raise a BoolValueError, so optee-os and everything
  that depends on the TA devkit fails to parse its tasks. Your test
  baseline (6964d42bb) predates that bitbake change.
- While both layers carry optee-*_4.11.0, meta-arm's copies and .inc
  files win, so none of the oe-core changes (RISC-V included) take
  effect in a build that has meta-arm. qemuriscv64 with meta-arm present
  gets meta-arm's optee.inc, which has no riscv mapping. Sending the
  meta-arm removal alongside v2, so both land in the same cycle, would
  avoid that window. The cover letter should spell this out.
- You offered to maintain these. Please put your name in maintainers.inc
  instead of Unassigned.
- Has this been built with TOOLCHAIN = "clang"? clang/lld are in core
  now, so the toolchain-clang overrides are live.

1/4 optee-os

- genericarm64 is a meta-yocto machine, not a meta-arm one, and Mikko
  already pointed out it enables OP-TEE in linux-yocto. Please keep its
  COMPATIBLE_MACHINE/OPTEEMACHINE lines.
- The commit message says BTI/PAuth is left out, but optee-os.inc keeps
  the arm-branch-protection line (the cover letter says it's kept).
  Please make them agree.
- optee-os-tadevkit drops meta-arm's optee-spmc-test / CFG_SPMC_TESTS
  block, which isn't mentioned anywhere. Make that its own commit with
  the reason.
- EXTRA_OEMAKE:append:riscv64 = " ARCH=riscv" sits in optee.inc, so it
  reaches optee-test and optee-examples too. Its comment says optee_os
  needs it; it belongs in optee-os.inc.
- optee_os 4.11.0 no longer links clang's compiler-rt (3d5c2dd8), so
  compiler-rt can go from DEPENDS:append:toolchain-clang. lld-native
  stays.
- Please say rv32 is not supported (no riscv32 mapping), and that the
  qemuriscv64 tee.bin has no consumer yet: plat-virt runs OP-TEE as an
  OpenSBI domain over MPXY/RPMI, and OP-TEE's own CI still uses a forked
  OpenSBI for that. That part needs OpenSBI work upstream before oe-core
  can boot it.

3/4 optee-test

- -Wno-error=unterminated-string-initialization isn't needed for 4.11.0.
  The upstream fix (758da3d) is in the 4.11.0 tag, and meta-arm's
  optee-test_4.11.0.bb doesn't carry the flag. Please drop it.
- run-ptest's awk loop never ends if xtest dies before printing the
  result line, since getline at EOF leaves $0 unchanged. Fine to keep
  verbatim now, but worth fixing with the oeqa wrapper series.

4/4 optee-examples

- optee-examples.inc assigns EXTRA_OEMAKE = "..." after require
  optee.inc, which throws away COMPILER=${TOOLCHAIN} and the export
  paths from optee.inc. With clang the examples then build differently
  from optee-os and optee-test, and there's no lld-native dependency. A
  += plus the clang DEPENDS in a follow-up commit would fix it (meta-arm
  has the same issue).

For the final version, the docs need updating too: ref-manual's
UBOOT_FIT_TEE_IMAGE entry says optee-os comes from meta-arm, and the
migration guide should list the moved recipes.

Thanks,
Khem
