Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7253.1797586679256778354
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 01:37:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@wkennington.com header.s=google header.b=ORggzFXH;
 spf=pass (domain: wkennington.com, ip: 74.125.82.178, mailfrom: william@wkennington.com)
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38a456f1491so4944538eec.1
        for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 01:37:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797586679; x=1798191479; darn=lists.openembedded.org;
        h=content-type:message-id:date:content-transfer-encoding:mime-version
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r6s6BCQTaSB8DSp4oS/ag1PF0ga7KR8fN+663Ib2oIg=;
        b=ORggzFXHX2F+uG2w9C68gGIkvnJq5LY4T/mgvAtuYI7rScSGmSrXLJ035dX6W18h7z
         eTomgTmPnMzMSQplPnhzvg0Q4MXdeW/xbOd6rreY5wuqshMRV9ApexbIgZeqr6JdpE8z
         2K/6UUleXwjAbThEnmFcxIRi4ekG8iirgSswnHCAPxVcxGJd/FHEf2i0LyXKjqbpMqde
         WV4EsCy5UaXs5UGxKM3mdxRtLuv05lf28rUXLdTdadzeyOJ9NbR4QjuF4z1tY0EE/fMN
         O7TzspvOHpXqF95JKXEMGaHEsgaP3YKTcY7Wova72VF+99IaiBOAU6M8mVyRulDYSQxR
         ZNkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797586679; x=1798191479;
        h=content-type:message-id:date:content-transfer-encoding:mime-version
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r6s6BCQTaSB8DSp4oS/ag1PF0ga7KR8fN+663Ib2oIg=;
        b=0CYID0Gz2BneDZ52hkzD1A4kU0ipSN+Ky7gCJXdxBn8ld11JDMHCAyuFeYvGvPSTIQ
         flM/5PGha1+c2G1AgeOPfoB9OR/i4ovo1HMAp7yiVlDRkZh2NSD7mmCRPzL4+eBWScKD
         JA9Q3CINP/Mzr99JIHICsXYWmDs+9klZ7y4Bl6At2uNo+dywuZcWBmp8B5yS7/QgE+D9
         5UmIUurkQy4fFHJdZsuehUsobAOAqoDBIllQ5TXysnF6F4IdBPHA5/k/98+mapMIjhKs
         4BzhmwVxZi0LGILHJjEaft4Hx9tFozBd0ZJliQ02TqsqOh/lPjt9At9/YA+aXjvtF0aX
         VppQ==
X-Gm-Message-State: AB4q+uEtuWrh4qoC/YW+AvT1qRpA2h9M4Ju8olnxeU0b2/jmXDi2Ubhn
	kAG/Lxv7OzV4h0VXNIl1ZsjetIXC1b7rNNXtYVQ2KKIWDXvJcNsxjl05NjSCbsvM9Ek=
X-Gm-Gg: AZFdTZcT8lIb24cYT7IHsNzQhq0SIKQrxOV3eRaLUB8hueo9jZ3SfHomm1FkizISE1K
	ncA3grR3akR7WTH05Cjj+ioaoq1VUxGF/lHg+WRDzRKpYt19f5yo8DPnt7+Ybh9/sjoCjNFB5u4
	dAI+EHTCTgWeVS/s90OjBzm+rRB7DXHLVzNkDOazZXmiVDFb4B/kg9ziuq0A+1D+UmIL4UG/6gZ
	lYo/xjUL4a6/AQhZt5v2X8PNZODQLj52SpM1kgPCWP8zQbx8GZNyN7TORJzWWm/EJqMMVpodNqU
	9srqSbA+Cx2VWU2OAa+2oygp0fhEaoQx8rynq11hpq3g4ff6nvV5XoyDWLjMxuLcb3X5HYnl/su
	I+td4AhFQMXIH/Xeu5yIMdSZkd/SA8zulacuHV6VhmVvnkGEPm+GoqkzkMSIYJNku4ShOafC3oS
	ytxBA7fl9PTeN7Niq82RGFTnDyCY80jhuZ1KApcIjXe/6FMlwPsjUoeNsQFV6Ny2YICnBOIAG0m
	tTLF7HCuLAbE9dSCRzn8GsAbU1RNMg12r6x1/uNiIiyenkZo0nk2f0eaJ+BklaBu6xMj7p3GoEv
	RufrOGnLBK/q+skimlW36hM9/5BozZ1EkmvmLI5aGQ+nnghJqgnras35GXFd1eXaGZ8QEP+W/iv
	hOLo1dljoaxcOvy32qYaOXLBnDc2XKKlvTeX6A/fESenPSLdFl2hO
X-Received: by 2002:a05:7300:7fac:b0:38a:43eb:5cfd with SMTP id 5a478bee46e88-38a72598f19mr6925295eec.10.1797586678331;
        Fri, 18 Dec 2026 01:37:58 -0800 (PST)
Return-Path: <william@wkennington.com>
Received: from wak.svl.corp.google.com ([2a00:79e0:2ed2:c:2a63:9bf5:f32f:6d03])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a003basm26187812eec.14.2026.12.18.01.37.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:37:57 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Richard Purdie <richard.purdie@linuxfoundation.org>
Cc: openembedded-core@lists.openembedded.org
Subject: Re: [PATCH] sstate: Skip reinstall when matching stamp and
 manifest exist
In-Reply-To: <4d4d8b23db044280a5be38fbaca530de72ba2af0.camel@linuxfoundation.org>
References: <179722600360.2834412.9894922236445165296.sstate-skip-reinstall-v1@wkennington.com>
 <4d4d8b23db044280a5be38fbaca530de72ba2af0.camel@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Date: Fri, 18 Dec 2026 01:37:56 -0800
Message-ID: <179758667672.4100772.5321805702614639692.sstate-skip-reinstall-v1-reply@wkennington.com>
X-Mailer: b4 0.15.2
Content-Type: text/plain; charset="utf-8"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 09:38:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253271

On Mon, 2026-12-14 at 11:00 +0000, Richard Purdie wrote:
> There is something that I'm still missing here. You have two
> multiconfigs in the same TMPDIR and presumably two different MACHINE
> values that both share a TUNE_PKGARCH.
>
> For these two different machines, MACHINE_ARCH should differ since they
> are different machines?
>
> If MACHINE_ARCH differs, they have different manifest file paths, so
> you need two different sstate installs. Your patch won't work since one
> of the installs would end up skipped.
>
> Alternatively, if MACHINE_ARCH is the same, how is that actually
> happening?

MACHINE_ARCH does differ (for example qemux86 vs qemux86copy in the
selftest, both with TUNE_PKGARCH = core2-32). The key detail is that
only do_packagedata uses MACHINE_ARCH; do_package_write_ipk uses
TUNE_PKGARCH.

For a normal TUNE_PKGARCH recipe:

- do_packagedata sets stamp-extra-info = "${MACHINE_ARCH}"
  (package.bbclass), so each machine has its own manifest and stamp:
    manifest-qemux86-<pn>.packagedata
    manifest-qemux86copy-<pn>.packagedata
    ...do_packagedata.<hash>.qemux86
    ...do_packagedata.<hash>.qemux86copy
  Because sstate_get_manifest_filename() and stampfile_mcfn() both
  include stamp-extra-info, sstate_installed() returns False for mc2
  and mc2's do_packagedata sstate install is NOT skipped.

- do_package_write_ipk does NOT set stamp-extra-info, so SSTATE_PKGARCH
  stays PACKAGE_ARCH (core2-32). Both machines share one manifest and
  one stamp path:
    manifest-core2-32-<pn>.package_write_ipk
    stamps/core2-32-.../<pn>/<pv>.do_package_write_ipk.<hash>

When mc1 runs do_package_write_ipk as a real task, it writes the shared
core2-32 manifest, deployed .ipk, and normal stamp. When mc2 then runs,
mc2's do_packagedata.<hash>.qemux86copy stamp is missing, and because
do_package_write_ipk is ordered after do_packagedata, BitBake schedules
mc2's do_package_write_ipk_setscene for the exact same hash.

Without this patch, mc2's sstate_installpkg() runs sstate_clean() and
removes that shared manifest-core2-32-<pn>.package_write_ipk and its
deployed .ipk files while mc1's do_rootfs is reading them, only to
unpack the same archive back into the same paths. With this patch,
sstate_installed() only skips when both that task's own manifest path
and matching stamp path already exist, so per-machine MACHINE_ARCH
tasks still install for mc2 while shared TUNE_PKGARCH tasks avoid
clobbering the live manifest.

Best,
William

