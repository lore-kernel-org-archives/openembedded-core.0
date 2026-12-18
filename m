Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6506.1797635888080318218
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 15:18:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=jP+zPNjE;
 spf=pass (domain: smile.fr, ip: 209.85.221.46, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ec2361c706so1501782f8f.3
        for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 15:18:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797635886; x=1798240686; darn=lists.openembedded.org;
        h=in-reply-to:references:to:cc:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lpEaoLoZ5y30YSUTwZUuQr5s1PJdoHZNg0fjrFVbljI=;
        b=jP+zPNjE5PPdbqm97ca5u0TuUJjjIf/kYVWEwgmk90kYHjVLFb7Al6u0OaMaUsyZn5
         lop42B+diYhnKVbANJJutS5VgPDLpbjz4C1aF7LtbrMsFeoERU7xWTB/s+vGgup6GVte
         D5Np+I6avK6yjK50JmTW1EPNdN5dw97Jag3utwtK/43z9IJcUvo1piyJHvk5e1lnFTHB
         yD7/NOe8HgMbzrSeedQWcPBh2QJW/zYqu5lVWKRNK6y3h8ruA2I2VKvGR24JkBmVIqxm
         9t7mg6vge7fO6YvWNnaaDcNTRzUit81nAxUV2XS4irt0STWncEB1yTpPz2owAUppWxTy
         jGPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635886; x=1798240686;
        h=in-reply-to:references:to:cc:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lpEaoLoZ5y30YSUTwZUuQr5s1PJdoHZNg0fjrFVbljI=;
        b=ClI3ANfbgpCPb4ab5K4Ch3/NH8EK7OfgmyAKnDytYfbujeH/EAp2KwZjONC8xvEPSb
         lP0B90St5RGHo2bhGO+QWYHLo866gwXcH6fmIZPmHrNEnhaZhR1Xi8DYIP6kMVB4YahZ
         SzvcaI3mbwGt+6Bw+FB/g5wGDnPCeZaUZWwuJBx2acs2MRup5IBjLRwxY9BGMZvM4CKo
         Vveu7w35C6j8/yUBePbw5Hv9sN7r9Ptt06HYAfto7gn8jRhjAg2oo6ZpAL3NytYJYheF
         AulWaEeh2Ij3CC14BQAo/hDchZesWIeyM1eVVQqM2W5bi6kcKSJvM7G+f7ENfYjU6Oem
         z4oQ==
X-Forwarded-Encrypted: i=1; AL+hErG35YMBC0D80UjuzDmm5yMlVi8wksTEbRMgZLf4kPLUgEJsI7Q63DpPZwXrDroA0C3SBbb2fFjAPefa6zCszHB/eg==@lists.openembedded.org
X-Gm-Message-State: AB4q+uFkxrdWQaWW7VEzijUILr4Qoo5LTd42EUNyv2Sk+oDwlKgdORWy
	RKHyOSW47qgu/BGr+sfw6bvKeF5VaVclFQgT0I4fgKreoaQtJN2UZYTwD0KOCN44oaM=
X-Gm-Gg: AZFdTZffkpK+IrmTcEFQ1i0sifljUAvxwbomLfdtdYGw7/Zi2gj18l9r6KUhLPqxPpr
	VHyXr62zjoncNPjMdyiaO0CTMoAp0unxDmWyviMltj02KeCEB32EUFDfKRkezbZ2DFQCeNsZvuN
	8hcMab8/QdYWojeog0b5cgs349BCj5sLQ44QXBRJgLqiuykCDy+rzCFoQgIJLtpbOcRfZ4khxhh
	47C/oF/ZY9D5wRTq4gptMY4oyhglS+EBm7UpVoiFiu9aW1/KpvvPsX+uY77v5rGqQyuCdawwg07
	1StJkM4YBZJojJ34yLyV7YjqIrlGRMYKpfiLF4h8gV1Nc00OfTPQuC2zz1LTgzOH/61KmxyuKVI
	cWVuSHIAV3WilCX178UYjH4VK5Wgweit9ZzzE7GSPCoP8n71K6bpzdL1lSLJorF13FUJE7RLqHn
	hqqkiZGJumFDCfF3sZ8JujEJTZ7LpefaTElYkuc6ghPa6cILxVePr9JOlAREu/nCBS3RP4nvVhl
	ZJ1OfHogbIlqCZMc5Kz2fMvpgCUmxNgH+6Z499l5ha5UXnWbHgVswRoBUdK0mE+g4UwIbNYmPjt
	vINgFki4+4wpEDxkzxj1CqKlBEobDqekJYqfCR7F2YKWSePfcBnyqGLto7MOwB8zX3eTxcKKb5Z
	kWOJKmhNKJgeAKG6ZiiRcKcJzuzCpzjAcslj4sQ==
X-Received: by 2002:a05:600c:3553:b0:4bd:8006:aefb with SMTP id 5b1f17b1804b1-4bd9e1262d0mr131738205e9.28.1797635886217;
        Fri, 18 Dec 2026 15:18:06 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7cesm22616734f8f.24.2026.12.18.15.18.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 15:18:05 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sat, 19 Dec 2026 00:18:05 +0100
Message-Id: <DNO8QL4V6BTM.3G5YYE9D8QTDJ@smile.fr>
Subject: Re: [OE-core][wrynose][PATCH v3 1/3] curl: fix CVE-2026-8926
From: "Yoann Congal" <yoann.congal@smile.fr>
Cc: <paul@pbarker.dev>
To: "Darsh Kelaiya -X (dkelaiya - E INFOCHIPS PRIVATE LIMITED at Cisco)"
 <dkelaiya@cisco.com>, <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261208093247.906636-1-dkelaiya@cisco.com>
In-Reply-To: <20261208093247.906636-1-dkelaiya@cisco.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 23:18:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253334

Hello,

On Tue Dec 8, 2026 at 10:32 AM CET, Darsh Kelaiya -X (dkelaiya - E INFOCHIP=
S PRIVATE LIMITED at Cisco) wrote:
> From: Darsh Kelaiya <dkelaiya@cisco.com>
>
> Backport the upstream fix [1] for [2] to curl 8.19.0.
>
> Include entry-selection changes and extended test 685 from [4].
> Keep password-only entries valid for a user supplied in the URL,
> while rejecting passwords tied to a different login. Reset login
> matching state when changing entries.
>
> Include upstream follow-up [3] to cover URL users absent from the
> netrc file, with regression test 1646.
>
> Select the final login and password at the end of each machine entry.
> Extend tests/data/test1304 and tests/unit/unit1304.c for both
> credential orders, replaced logins, account values and macros.
> Document the retained parser API and test harness separately from
> upstream's lexer/scanner rewrite. Preserve generic password-only
> entries and the old blank-password API.
>
> Configure a separate static build for the ptest unit runner and
> install it under tests/unit. curl disables unit tests for shared
> cross builds; this supplies unit1304 without changing production
> libcurl's shared-library configuration.
>
> [1] https://github.com/curl/curl/commit/4ae1d7cc2643e4773a136395f12bc02fc=
6867854
> [2] https://curl.se/docs/CVE-2026-8926.html
> [3] https://github.com/curl/curl/commit/7ca5f939c8403db7ede21e2ccb805a65d=
3329ef8
> [4] https://github.com/curl/curl/commit/a327a5bdedfad6b486bca4e0a1a4fdac9=
ab298ca
>
> Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
> ---
> Changes in v3:
> - Build libcurlu and the unit runner in a separate static ptest build.
> - Install tests/unit/units so test1304 is available to target ptest.
> - Reuse the target configure options and site cache for that build.
> - Refresh recipe context after the current Wrynose fixes.
> ---
>  .../curl/curl/CVE-2026-8926-dependent.patch   | 139 ++++++++++
>  .../curl/curl/CVE-2026-8926_p1.patch          | 257 ++++++++++++++++++
>  .../curl/curl/CVE-2026-8926_p2.patch          |  83 ++++++
>  meta/recipes-support/curl/curl_8.19.0.bb      |  23 ++
>  4 files changed, 502 insertions(+)
>  create mode 100644 meta/recipes-support/curl/curl/CVE-2026-8926-dependen=
t.patch
>  create mode 100644 meta/recipes-support/curl/curl/CVE-2026-8926_p1.patch
>  create mode 100644 meta/recipes-support/curl/curl/CVE-2026-8926_p2.patch
>
> diff --git a/meta/recipes-support/curl/curl/CVE-2026-8926-dependent.patch=
 b/meta/recipes-support/curl/curl/CVE-2026-8926-dependent.patch
> new file mode 100644
> index 0000000000..f497ce4bdf
> --- /dev/null
> +++ b/meta/recipes-support/curl/curl/CVE-2026-8926-dependent.patch
> @@ -0,0 +1,139 @@
> +From a327a5bdedfad6b486bca4e0a1a4fdac9ab298ca Mon Sep 17 00:00:00 2001
> +From: Daniel Stenberg <daniel@haxx.se>
> +Date: Mon, 9 Mar 2026 08:38:14 +0100
> +Subject: [PATCH] netrc: refactor into smaller sub functions
> +
> +Fixes #20950 - test 685 is extended for this
> +Closes #20932
> +
> +CVE: CVE-2026-8926
> +Upstream-Status: Backport [https://github.com/curl/curl/commit/a327a5bde=
dfad6b486bca4e0a1a4fdac9ab298ca]
> +
> +Backport Changes:
> +- Kept the curl 8.19.0 parser and login/password API instead of
> +  extracting netrc_state, token, state, and finalization helpers.
> +- Applied the password-presence check, generic-entry selection and
> +  entry-state resets in the existing parser, without the helper moves.
> +- Omitted netrc_finalize's password-return comment because the CVE
> +  fix must reject entries with an explicitly mismatched login.
> +
> +Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
> +---
> + docs/cmdline-opts/netrc.md         | 12 ++++++++++--
> + docs/libcurl/opts/CURLOPT_NETRC.md |  5 +++++
> + lib/netrc.c                        | 17 ++++++++++++++---
> + tests/data/test685                 |  4 +++-
> + 4 files changed, 32 insertions(+), 6 deletions(-)
> +
> diff --git a/meta/recipes-support/curl/curl/CVE-2026-8926_p1.patch b/meta=
/recipes-support/curl/curl/CVE-2026-8926_p1.patch
> new file mode 100644
> index 0000000000..4f187cf472
> --- /dev/null
> +++ b/meta/recipes-support/curl/curl/CVE-2026-8926_p1.patch
> @@ -0,0 +1,257 @@
> +From 4ae1d7cc2643e4773a136395f12bc02fc6867854 Mon Sep 17 00:00:00 2001
> +From: Stefan Eissing <stefan@eissing.org>
> +Date: Fri, 15 May 2026 11:45:49 +0200
> +Subject: [PATCH] netrc: scanner refactor
> +
> +Refactor the netrc scanner. Add test case for checking that the last
> +matched machine with unmatched login does not return the password as
> +success (unit1304).
> +
> +Closes #21624
> +
> +CVE: CVE-2026-8926
> +Upstream-Status: Backport [https://github.com/curl/curl/commit/4ae1d7cc2=
643e4773a136395f12bc02fc6867854]
> +
> +Backport Changes:
> +- Kept curl 8.19.0's parsenetrc() state machine and tokenizer;
> +  applied the selection rules from upstream netrc_scan_end_entry()
> +  without importing the lexer/scanner replacement.
> +- Kept Curl_parsenetrc() and its char **loginp / char **passwordp
> +  interface. Omitted the netrc.h and url.c API/credential plumbing
> +  changes for Curl_netrc_scan() and Curl_creds.
> +- Kept the existing file-loading helpers; omitted upstream's grammar
> +  documentation, debug tracing and helper reordering.
> +- In the old parser, replaced the early login/password return with
> +  selection at machine, default, macdef and EOF boundaries. Reject
> +  an explicitly mismatched final login; keep password-only entries.
> +- Retained the old API's blank-password result for a matching login
> +  without a password, rather than importing Curl_creds handling.
> +- Consume account values and skip macro-body lines in the retained
> +  tokenizer instead of using upstream's literal-token/macro helpers.
> +- Adapted tests/unit/unit1304.c to the old API. Kept
> +  UNITTEST_BEGIN_SIMPLE and string cleanup instead of upstream's
> +  easy-handle setup. Retained the old assertion style and substring/
> +  superstring inputs. Updated the three unmatched-login results and
> +  ported the final host/unmatched-login regression.
> +- Extended the existing tests/data/test1304 fixture, which upstream
> +  does not modify, and added unit1304 assertions for both credential
> +  orders, replaced logins, account values and macro bodies.
> +
> +Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
> +---
> + lib/netrc.c           | 53 +++++++++++++++++++++++++-------------------=
-------
> + tests/data/test1304   |  8 ++++++++
> + tests/unit/unit1304.c | 52 ++++++++++++++++++++++++++++++++++++++++++++=
+++---
> + 3 files changed, 83 insertions(+), 30 deletions(-)

Both first patches are refactoring upstream that mixed refactoring and
fixes (yikes!), you extracted the fix from that. That's a good intention bu=
t as
of now, the resulting patches look nothing like upstream's. To
illustrate this, look at interdiff of stat:

CVE-2026-8926-dependent:
- docs/cmdline-opts/netrc.md         |  12 +-
- docs/libcurl/opts/CURLOPT_NETRC.md |   5 +
- lib/netrc.c                        | 534 +++++++++++++++++------------
- tests/data/test685                 |   4 +-
- 4 files changed, 334 insertions(+), 221 deletions(-)
+ docs/cmdline-opts/netrc.md         | 12 ++++++++++--
+ docs/libcurl/opts/CURLOPT_NETRC.md |  5 +++++
+ lib/netrc.c                        | 17 ++++++++++++++---
+ tests/data/test685                 |  4 +++-

CVE-2026-8926_p1:
- lib/netrc.c           | 823 +++++++++++++++++++++++-------------------
- lib/netrc.h           |  14 +-
- lib/url.c             | 155 ++++----
- tests/unit/unit1304.c | 117 +++---
- 4 files changed, 581 insertions(+), 528 deletions(-)
+ lib/netrc.c           | 53 +++++++++++++++++++++++++---------------------=
-----
+ tests/data/test1304   |  8 ++++++++
+ tests/unit/unit1304.c | 52 ++++++++++++++++++++++++++++++++++++++++++++++=
+---
+ 3 files changed, 83 insertions(+), 30 deletions(-)

That sounds like we - sadly - can't backport the upstream patch. And
yet, this vulnerability sounds critical enough for us wanting to fix it
anyway.
I've looked around: Ubuntu did fix by keeping only 5 lines from the
upstream patch: https://launchpadlibrarian.net/866908796/curl_8.18.0-1ubunt=
u2.1_8.18.0-1ubuntu2.2.diff.gz
Can you look around and find out what other LTS distros did? If we can
copy one there patch, this would help having more confidence.

> diff --git a/meta/recipes-support/curl/curl_8.19.0.bb b/meta/recipes-supp=
ort/curl/curl_8.19.0.bb
> index 734f9c37b6..2934ef0957 100644
> --- a/meta/recipes-support/curl/curl_8.19.0.bb
> +++ b/meta/recipes-support/curl/curl_8.19.0.bb
> @@ -46,6 +46,9 @@ SRC_URI =3D "https://curl.se/download/${BP}.tar.xz \
>             file://CVE-2026-92388-2.patch \
>             file://CVE-2026-92389.patch \
>             file://CVE-2026-86409.patch \
> +           file://CVE-2026-8926-dependent.patch \
> +           file://CVE-2026-8926_p1.patch \
> +           file://CVE-2026-8926_p2.patch \
>             "
> =20
>  SRC_URI:append:class-nativesdk =3D " \
> @@ -152,8 +155,23 @@ do_install:append:class-nativesdk() {
>  	install -m 644 ${UNPACKDIR}/environment.d-curl.sh ${D}${SDKPATHNATIVE}/=
environment-setup.d/curl.sh
>  }


This hunk below is new code that does not exist in master/blacksail so I
can't accept it by policy (none of these 2 branches run unit-tests as
part of the ptests).
> +PTEST_UNIT_BUILD =3D "${B}/ptest-unit"
> +
> +# Shared cross builds disable unit tests. Build their private static
> +# library separately, keeping the production libcurl configuration.
> +do_configure_ptest_base[prefuncs] +=3D "autotools_sitefiles"
> +do_configure_ptest_base[cleandirs] +=3D "${PTEST_UNIT_BUILD}"
> +
> +do_configure_ptest() {
> +	install -d ${PTEST_UNIT_BUILD}
> +	cd ${PTEST_UNIT_BUILD}
> +	oe_runconf --disable-shared --enable-static
> +}
> +
>  do_compile_ptest() {
>  	oe_runmake -C ${B}/tests
> +	oe_runmake -C ${PTEST_UNIT_BUILD}/lib libcurlu.la
> +	oe_runmake -C ${PTEST_UNIT_BUILD}/tests/unit units
>  }
> =20
>  do_install_ptest() {
> @@ -166,6 +184,11 @@ do_install_ptest() {
>  	done
>  	rm -f ${D}${PTEST_PATH}/tests/libtest/libhostname.la
> =20
> +	install -d ${D}${PTEST_PATH}/tests/unit
> +	${PTEST_UNIT_BUILD}/libtool --mode=3Dinstall install -m 0755 \
> +		${PTEST_UNIT_BUILD}/tests/unit/units \
> +		${D}${PTEST_PATH}/tests/unit/
> +
>  	install -d ${D}${PTEST_PATH}/tests/server
>  	for name in $(makefile-getvar ${B}/tests/server/Makefile noinst_PROGRAM=
S); do
>  		${B}/libtool --mode=3Dinstall install ${B}/tests/server/$name ${D}${PT=
EST_PATH}/tests/server

Note that I've asked *how* did you test the code, not to integrate it in
the patch. Seeing this I'm not sure we can integrate this into the
recipe at the moment.

Now, you can either discuss the next step here or send a new version if
that is clear enough for you.

Regards,
--=20
Yoann Congal
Smile ECS
