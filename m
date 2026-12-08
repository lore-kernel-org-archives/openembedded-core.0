Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.15382.1796745400820785327
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 07:56:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=he00FHZt;
 spf=pass (domain: smile.fr, ip: 209.85.128.53, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc08ef4666so7130645e9.0
        for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 07:56:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796745399; x=1797350199; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zk79BXl00HOXMIoG44NFDQFB6MFohkXAub18PotoEdU=;
        b=he00FHZt3aWbwRDEtdMem/zoeMsE0WVnM3mGxvnsXapDQx3D+Bx5QfnxdeSiOa0r/d
         cUFxKha8vEpl2ap9khzgBacpCU5BNT1twPte6JjXULKY9osjn44TG9koKrjJBnTXCpNx
         pje8KXgBJw5Q8Gp4Y2PM7Xw/xxbCCaCKnZbQT4DRjIeOsGDBo7MZ456RIWYGa/e9nFbD
         u0QYu92TeFzfz9MnIq2izi7D7scEG0kaC1DvxPLCTSQqJov8Jjhd3hvCSlfNOkWNZryf
         h23s6InhjC8poYYjsQTp2vDX8pY53xgKIREPU9E/APk4uxhrl+qvf2AMuveoG6p3k6K5
         r7iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796745399; x=1797350199;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zk79BXl00HOXMIoG44NFDQFB6MFohkXAub18PotoEdU=;
        b=UmdbG9h17KID+l7YOCPSSkSjiod/27gpH2ni7KeKNxWBVXpX5gTwbcfjflxnqSfCaQ
         6mcOE8DK8oivJyEEvI1P6kAHF7KuL7f9M/nNAzgpmRUFfqIRxHs+T7bneCDUOpEhxbXh
         Q1WGBG/l+CSKT5Ha134wLm/kLaglamEVucojvWUQcAH8YQLphxE66bXWm3MPiQwMS4ic
         Uwe8lFBWL6oRIQdzEnJUTAeRM0qCdXJPzrZnZ/hqvTkRTj2VrEROYJ/8DHmzqLk3nI9D
         0HlEauxQePOnspNtWLkkWa6dW22Uhoa1EcXk9nYzzWm2azmyROQUQspOBYzwDzjJD4nJ
         4+hA==
X-Forwarded-Encrypted: i=1; AL+hErE/NWuP7/83837HrJ+pcpVqzALZ4alpNTCzLIzBk0FfhjF99scoCaltm+5BDVfgmI4FRNAbbkxHkNHoZ8BT/wnvyA==@lists.openembedded.org
X-Gm-Message-State: APuU4Z9qpH/bez35lhpAWU6CK571oul2kLM0UkK+EnyucKpJ2dL0MPvy
	zKS71t+O003GL7tWnMWCypLVC/vKukvYstcqE4PRuo3pi5rUleoGNCinciIAtLGrtQc=
X-Gm-Gg: AZFdTZfPMNPdA+cS4dY6O1oqpiqSfLncZySV/TqjNMHnu72OgDMrrlWY+JkMIqQpstX
	j2RnxyR+xc1CBJaRsMqJJv42UPksNzM/7OxJr3gwGY7D0HD/ExTf1C7Wd26h+uMZt2pHBjohkh2
	aaCO1QVFCk+MyhDgpLYyJUueJ3CA9A4u6qMPqK8w4nOreRPnIYa9qSwSF6X2IoL+F98yKJBP7cR
	QYuFLtYHN+0dbcKNTu29jrO3LW8DiqM5KRrDYq1tz77ZfRli+xvF7zSBsEdGcvhT01l9BgMYmW1
	bSLrNc8P4pzv265G/R9tmfMl8rHFQLthHUfINMcrizmq8dziEUfBWJeoKZyVgGGEOTnqYL1ZTbQ
	84UjZZQ3RkPukQP6j2RgYt2opo/FC7S1rngA+zAnywdO2IFUXabDi1g1iIOgRX31jzYF7tmTxr1
	T/NuCMuuG1ETtUb318OYAo2KpEOScKscPOSmroGYqgapSvVJ4zU0FjPIu/lDePMwe9AjN5y3Pqd
	uMqcWkimQHThyomSsNjqEHH9cpuiGOH4wCWk4+vLi0wHU18OSxZ0vRMCEXxXWR+xvG3mReRAs1W
	w6pnaFWgcCdAcyxioaMZAU9sZZWbyvKjML7nXTbteKXIrSf9xfpDQRheB4XRlnzvHdbhFaeAe14
	EzL62GsiAzOhbErFvQA==
X-Received: by 2002:a05:600c:3b07:b0:4bb:b796:66f5 with SMTP id 5b1f17b1804b1-4bc06bae0b7mr69340395e9.6.1796745399155;
        Tue, 08 Dec 2026 07:56:39 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa006114273eb6a3e102.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:6114:273e:b6a3:e102])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc088759bfsm71108275e9.12.2026.12.08.07.56.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 07:56:38 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 16:56:38 +0100
Message-Id: <DNFH350L5KC3.2UM5688XDIGKK@smile.fr>
Subject: Re: [OE-core][blacksail][PATCH 1/2] perl: fix CVE-2026-15534
From: "Yoann Congal" <yoann.congal@smile.fr>
To: <dkelaiya@cisco.com>, <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261124172341.1626772-1-dkelaiya@cisco.com>
In-Reply-To: <20261124172341.1626772-1-dkelaiya@cisco.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 15:56:49 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252297

On Tue Nov 24, 2026 at 6:23 PM CET, Darsh Kelaiya -X (dkelaiya - E INFOCHIP=
S PRIVATE LIMITED at Cisco) via openembedded-core wrote:
> From: Darsh Kelaiya <dkelaiya@cisco.com>
>
> Backport the two upstream regex cache changes [1,2] identified in the
> CVE announcement [3]. The first adjusts the countdown states so the
> second can use STRLEN counters and guard cache allocation arithmetic.
> The follow-up discussion clarifies the affected version range [4].
>
> Include local corrections for gaps retained by the upstream fixes:
> compute and save cache indexes as STRLEN, cast the pointer difference
> before multiplication, and skip cache processing when the allocation
> guard rejects the requested size.
>
> [1] https://github.com/Perl/perl5/commit/568e6fd238867bb9e99fa3f47cba3169=
009239e0
> [2] https://github.com/Perl/perl5/commit/54cf3d44cbbedd17d774e9a37921963e=
8fd5d0cb
> [3] https://www.openwall.com/lists/oss-security/2026/08/09/12
> [4] https://www.openwall.com/lists/oss-security/2026/08/09/13
>
> Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
> ---
>  .../perl/files/CVE-2026-15534_p1.patch        |  79 +++++++++++
>  .../perl/files/CVE-2026-15534_p2.patch        | 132 ++++++++++++++++++
>  meta/recipes-devtools/perl/perl_5.44.0.bb     |   2 +
>  3 files changed, 213 insertions(+)
>  create mode 100644 meta/recipes-devtools/perl/files/CVE-2026-15534_p1.pa=
tch
>  create mode 100644 meta/recipes-devtools/perl/files/CVE-2026-15534_p2.pa=
tch
>
> diff --git a/meta/recipes-devtools/perl/files/CVE-2026-15534_p2.patch b/m=
eta/recipes-devtools/perl/files/CVE-2026-15534_p2.patch
> new file mode 100644
> index 0000000..bfbbb36
> --- /dev/null
> +++ b/meta/recipes-devtools/perl/files/CVE-2026-15534_p2.patch
> @@ -0,0 +1,132 @@
> +From 54cf3d44cbbedd17d774e9a37921963e8fd5d0cb Mon Sep 17 00:00:00 2001
> +From: David Mitchell <davem@iabyn.com>
> +Date: Tue, 30 Jun 2026 12:14:52 +0100
> +Subject: [PATCH] regex: make superlinear cache 64-bit clean
> +
> +(See the previous commit for an explanation of what the SLC is).
> +
> +The iter and maxiter variables associated with the SLC are currently
> +declared as I32. This causes various possible issues, including
> +potential out of bounds reads and writes of the cache in the presence of
> +very large strings and many WHILEM nodes: for example when the string is
> +over 128Mb and there are 16 nodes (the max).
> +
> +Following on from the previous commit which made iter never be negative,
> +this commit changes the variables' type to STRLEN (typically equal to
> +U64 on 64-bit systems) and does calculations in a way to avoid potential
> +overflows. If an overflow *could* occur, the cache isn't enabled.
> +
> +Previously, a -ve overflow was "fixed" by setting maxiter to I32_MAX, an=
d
> ++ve overflows weren't detected.
> +
> +No tests are added, since this code only affects very large strings
> +using lots of memory and iterations, and such tests would crash on small
> +memory machines.
> +
> +CVE: CVE-2026-15534
> +Upstream-Status: Backport [https://github.com/Perl/perl5/commit/54cf3d44=
cbbedd17d774e9a37921963e8fd5d0cb]
> +
> +Backport Changes:
> +- Correct upstream index-width gaps: use STRLEN for computed and
> +  saved cache indexes, and cast the pointer difference before
> +  multiplication.
> +- Skip cache processing when the allocation guard rejects caching,
> +  before reading or decrementing an uninitialized or stale countdown.
> +
> +Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
> +---
> + regexec.c | 31 ++++++++++++++++++++-----------
> + regexp.h  |  6 +++---
> + 2 files changed, 23 insertions(+), 14 deletions(-)
> +
> +diff --git a/regexec.c b/regexec.c
> +index 53987b7..e265e95 100644
> +--- a/regexec.c
> ++++ b/regexec.c
> +@@ -9133,22 +9133,29 @@ NULL
> +                 if (!reginfo->poscache_maxiter) {
> +                     /* start the countdown: Postpone detection until we
> +                      * know the match is not *that* much linear. */
> +-                    reginfo->poscache_maxiter
> +-                        =3D    (reginfo->strend - reginfo->strbeg + 1)
> +-                           * (FLAGS(scan)>>4);
> +-                    /* possible overflow for long strings and many CURL=
YX's */
> +-                    if (reginfo->poscache_maxiter < 0)
> +-                        reginfo->poscache_maxiter =3D I32_MAX;
> +-                    reginfo->poscache_iter =3D reginfo->poscache_maxite=
r;
> ++                    STRLEN len =3D reginfo->strend - reginfo->strbeg;
> ++                    /* number of participating WHILEMs */
> ++                    U8 n =3D (FLAGS(scan)>>4);
> ++
> ++                    /* Only do the calculations and enable the cache if=
 it
> ++                     * won't overflow. This test is equivalent to:
> ++                     *    ((len + 1) * n  + 7) <=3D max(STRLEN)
> ++                     */
> ++                    if (len < ((~(STRLEN)0) - 7)/n) {
> ++                        reginfo->poscache_maxiter =3D (len + 1) * n;
> ++                        reginfo->poscache_iter =3D reginfo->poscache_ma=
xiter;
> ++                    }
> ++                    else
> ++                        goto whilem_no_cache;
Hello,

This "else goto ..." is new code. While it is *described* in the=20
"Backport Changes:" section, it is not *justified*. I need to understand
why you did this change to judge if I can accept it or not.

> +                 }
> +=20
> +                 if (reginfo->poscache_iter =3D=3D 1) {
> +                     reginfo->poscache_iter--;
> +                     /* initialise cache */
> +-                    const SSize_t size =3D (reginfo->poscache_maxiter +=
 7)/8;
> ++                    const STRLEN size =3D (reginfo->poscache_maxiter + =
7)/8;
> +                     regmatch_info_aux *const aux =3D reginfo->info_aux;
> +                     if (aux->poscache) {
> +-                        if ((SSize_t)reginfo->poscache_size < size) {
> ++                        if (reginfo->poscache_size < size) {
> +                             Renew(aux->poscache, size, char);
> +                             reginfo->poscache_size =3D size;
> +                         }
> +@@ -9166,10 +9173,11 @@ NULL
> +=20
> +                 if (reginfo->poscache_iter =3D=3D 0) {
> +                     /* have we already failed at this position? */
> +-                    SSize_t offset, mask;
> ++                    STRLEN offset;
> ++                    SSize_t mask;
   ^ Same here
> +=20
> +                     offset  =3D (FLAGS(scan) & 0xf) - 1
> +-                                +   (locinput - reginfo->strbeg)
> ++                                +   (STRLEN)(locinput - reginfo->strbeg=
)
   ^ Same here
> +                                   * (FLAGS(scan)>>4);
> +                     mask    =3D 1 << (offset % 8);
> +                     offset /=3D 8;
> +@@ -9187,6 +9195,7 @@ NULL
> +                     reginfo->poscache_iter--;
> +             }
> +=20
> ++          whilem_no_cache:
   ^ Same here
> +             /* Prefer B over A for minimal matching. */
> +=20
> +             if (cur_curlyx->u.curlyx.minmod) {
> +diff --git a/regexp.h b/regexp.h
> +index fbe89eb..6d8fc6f 100644
> +--- a/regexp.h
> ++++ b/regexp.h
> +@@ -830,8 +830,8 @@ typedef struct {
> +     char *cutpoint;      /* (*COMMIT) position (if any) */
> +     regmatch_info_aux      *info_aux; /* extra fields that need cleanup=
 */
> +     regmatch_info_aux_eval *info_aux_eval; /* extra saved state for (?{=
}) */
> +-    I32  poscache_maxiter; /* how many whilems todo before S-L cache ki=
cks in */
> +-    I32  poscache_iter;    /* current countdown from _maxiter to zero *=
/
> ++    STRLEN poscache_maxiter; /* how many whilems todo before S-L cache =
kicks in */
> ++    STRLEN poscache_iter;    /* current countdown from _maxiter to zero=
 */
> +     STRLEN poscache_size;  /* size of regmatch_info_aux.poscache */
> +     bool intuit;    /* re_intuit_start() is the top-level caller */
> +     bool is_utf8_pat;    /* regex is utf8 */
> +@@ -1044,7 +1044,7 @@ typedef struct regmatch_state {
> +             CHECKPOINT  cp;             /* see note above "struct branc=
hlike" */
> +             CHECKPOINT  lastcp;         /* see note above "struct branc=
hlike" */
> +             char        *save_lastloc;  /* previous curlyx.lastloc */
> +-            I32		cache_offset;
> ++            STRLEN      cache_offset;
   ^ Same here
> +             I32		cache_mask;
> +         } whilem;
> +=20
> +--=20
> +2.35.6

Can you send a v2 with either the new code removed, handled differently
(by backporting another followup patch) or justified.

Thanks!
--=20
Yoann Congal
Smile ECS

