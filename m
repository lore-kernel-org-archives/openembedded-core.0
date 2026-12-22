Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.71237.1797931587865150340
 for <openembedded-core@lists.openembedded.org>;
 Tue, 22 Dec 2026 01:26:28 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=EUfEhs/L;
 spf=pass (domain: smile.fr, ip: 209.85.221.42, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso301086f8f.3
        for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 01:26:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797931586; x=1798536386; darn=lists.openembedded.org;
        h=in-reply-to:references:from:subject:to:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/QGUdLFX7CLGCEUKgAFDCTGPtyxqYH2cZAUqYy+EwzU=;
        b=EUfEhs/LI4DoVNCP3qQ/dDFSSlleHjSDJQ6NjPt0lth97+baBPKVliFkURAh7jkh5w
         stxmS9heS0zVHAGH1oD+5qpZPZhkr8Gn0j3D+JBjzhl1UiUzqANy4nNF2xCcfaksNyf5
         I1wr2JZ8qabQaQ9Qfm2GBFQ3hv5f/NAdM8cpzZp/PVN1IRAqEK+RqnyNyB02U7fshkIO
         cyvhGSj1MMr9pUKuWuoxSd6BkmeJyKOUIA2ZvqPRDFU27PeMUAWKk7wifipJCRZgSyqU
         U9RziH8X10h+xfYBWxwYKLWpB7eOG3mTe+ZdDNoHr7Qtoq7S7hX4t23nSmUTVU9ct3Nl
         jD5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931586; x=1798536386;
        h=in-reply-to:references:from:subject:to:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/QGUdLFX7CLGCEUKgAFDCTGPtyxqYH2cZAUqYy+EwzU=;
        b=KrbSNvQdacSbbAYPFCnAr/LGfQnIz1r9N1MEClZfj91ylGePFr1dANOSXzKrPvYfOc
         1hCSc2tR5bVLBuB1y3M6TapGdWf9WIhsIQul7ubxUnJ0BwRjY0sFr6ggpj4lB7QwOBF9
         XI0otMSUuj5pu68GedesBaoPVL7lN45GJZYcGfnqpwad54ijRdgBTHO+BKTr35GYUJf7
         5UUUGQHvOyqp1zm9AEl5TF6vah+U6JCTvXa3E6mbznrALTdcvSORKX1JVPsOoTvVA67U
         4+2FQrtBUPg2mTC7jE9zPChagDkuGcDzolJxebgiegPAgBBw8i0p8v09o5eCiqllLN00
         QMnA==
X-Forwarded-Encrypted: i=1; AL+hErH8r/8rzezYZsEvuZkl+H4CnwZrrKcuuXEDvGdyI9oCxg/pEnYOZVAH45lpcXIpc5DN8pppwluZyGNfbhAFs4Nv7A==@lists.openembedded.org
X-Gm-Message-State: AB4q+uGTJRtxyHVE/FPi74ovlKJCyyD8oOCL2KHQ71waPHvPalz2O+/i
	5jkB4qRXg2zVZ+qyAFI5MmxrxuO0Ulp77O2agSYNqoZzGQSCtyTi69jHmglFoeGHV+o=
X-Gm-Gg: AZFdTZf6JtHVKeReaMg6ePnsExBJy8yltk/Nb/q1BAsWgEjLGUnHw5PLa3ChDr+Z1MJ
	5CT9KSXv5sRyQIQ9QclLOHsfyudNOd6dH7Qg6W2D78+ZNFtrN98vsrXZeV4JGmzFCQXNCglhfmK
	PfTPg/VNXQ1c5GJuc67F80lAtsNRff5KtKvDQFY/vUApvrcWHNbzvLhwr2ZauOsSxdz0ouSBrTc
	wDyTnMVa+TMVhUaTJdgIpKfvKAYrs3TIDol+bm65YZupW1QNo3LTWElmF5p0WBM/jfLOoHdI2n6
	oc3VgP+GpStpu4QeDPFSOifjdNBUl5U0O1jfVwTz6PcxNISMJ/93knuayg3Yw7O5JeRgrBGS3nh
	Z4gY4oNbLMU/f5JTL3HWqhPCslIDlLg8LD0rZfvSx9CvEyeEQCQy4YTTpQl9Mh35FJX7NSWcoGM
	WbHojVoqX2EZ/B6o99S8jdVVYs8B9tR+pIrCGepQ14dh5ovuhdeMM2VVwtbfVtv7F69Ohjdhgw8
	KYwCgnOYiPPlhBvOQEzwqVZEop6uh1XpIvO6sSkcsGvi5DS7i3U0CZEMBq50bq/X+/QfYa2tBwP
	vU8AgLXhy7wUbOttdOG0vTZPQwp6eUBWAnZk8WtHjHVUG6GKwFZgIDltSK1Rz4jDwReH1xYauqi
	IQLLrDajeJOgG1MJn4zaOnLXEQXKAoeFEVwHk5w==
X-Received: by 2002:a05:6000:1861:b0:4ef:fa42:667f with SMTP id ffacd0b85a97d-4effbcc8ffcmr2573794f8f.9.1797931586036;
        Tue, 22 Dec 2026 01:26:26 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a02-8440-2504-7b9e-877f-9b94-11f6-19ae.rev.sfr.net. [2a02:8440:2504:7b9e:877f:9b94:11f6:19ae])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f135d086desm1282612f8f.32.2026.12.22.01.26.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 01:26:25 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 10:26:23 +0100
Message-Id: <DNR5JYTR88CU.Q18E3N1NAPKC@smile.fr>
To: <paul@pbarker.dev>, <openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core] [PATCH 04/15] cpio: fix symlink regression from
 CVE-2026-66484 fix
From: "Yoann Congal" <yoann.congal@smile.fr>
X-Mailer: aerc 0.20.0
References: <20261206-patch-fixes-v1-0-e0e89182e7ae@pbarker.dev>
 <20261206-patch-fixes-v1-4-e0e89182e7ae@pbarker.dev>
In-Reply-To: <20261206-patch-fixes-v1-4-e0e89182e7ae@pbarker.dev>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 09:26:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253555

On Mon Dec 7, 2026 at 12:32 AM CET, Paul Barker via openembedded-core wrote=
:
> CVE-2026-66484 in cpio was described as:
>
>     A tar archive provided by an attacker, containing a hard-link entry
>     whose linkname is set to an absolute path outside the extraction
>     directory, can cause cpio to create a hard link to an existing file
>     outside the intended extraction directory, breaking the expected
>     guarantee of --no-absolute-filenames and allowing archive-controlled
>     linkage to external files.
>
> However, the initial upstream fix modified the targets of symlinks as
> well as hard links which was not necessary. Extracting a symlink to
> "/usr/lib/foo" would therefore produce a relative symlink to
> "usr/lib/foo" instead.
>
> Backport the upstream follow up, which restricts the sanitization to
> hard link targets.
>
> AI-Generated: Claude Code (Claude Opus 5.5)
> Signed-off-by: Paul Barker <paul@pbarker.dev>
> ---
>  meta/recipes-extended/cpio/cpio_2.15.bb            |   1 +
>  .../cpio/files/CVE-2026-66484-regression.patch     | 183 +++++++++++++++=
++++++
>  2 files changed, 184 insertions(+)
>
> diff --git a/meta/recipes-extended/cpio/files/CVE-2026-66484-regression.p=
atch b/meta/recipes-extended/cpio/files/CVE-2026-66484-regression.patch
> new file mode 100644
> index 000000000000..9ae8ebbd47c2
> --- /dev/null
> +++ b/meta/recipes-extended/cpio/files/CVE-2026-66484-regression.patch
> @@ -0,0 +1,183 @@
> +From b19a03e4c0752884c40a3fb58f61d61de8d5ab9e Mon Sep 17 00:00:00 2001
> +From: Nexory <St4yl3r30@hotmail.de>
> +Date: Mon, 10 Aug 2026 01:27:34 +0200
> +Subject: [PATCH] tar: keep symbolic link targets intact under
> + --no-absolute-filenames
> +
> +Commit e2b9cbd applies cpio_safer_name_suffix in stash_tar_linkname,
> +which read_in_tar_header calls for every type flag, SYMTYPE included.
> +A symbolic link target is stored verbatim and resolved only when the
> +link is followed, so stripping a leading slash or "../" from it makes
> +the link point somewhere else.  This is what commit 376d663 reverted
> +in copyin_link in 2023.
> +
> +* src/tar.c (stash_tar_linkname): New argument SYMLINK_TARGET.  Apply
> +cpio_safer_name_suffix only when it is false.
> +(read_in_tar_header): Update callers, passing true for SYMTYPE.
> +* tests/symlink-tar-abs.at: New file.
> +* tests/Makefile.am: Add new test case.
> +* tests/testsuite.at: Likewise.
> +
> +CVE: CVE-2026-66484
> +Upstream-Status: Backport [https://git.savannah.gnu.org/cgit/cpio.git/co=
mmit/?id=3Db19a03e4c0752884c40a3fb58f61d61de8d5ab9e]
> +---

Hello Paul,

This patch is missing your "Signed-off-by".
I'm backporting this on stables, I'll continue with the current patch
state and merge the added SoB later.

Cheers,
--=20
Yoann Congal
Smile ECS

