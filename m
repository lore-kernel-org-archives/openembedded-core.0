Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6274.1796808069153863997
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 01:21:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=U+jwFAyB;
 spf=pass (domain: smile.fr, ip: 209.85.128.45, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so3208205e9.3
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 01:21:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796808067; x=1797412867; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/a4swrt4HLBn1Z7bX7YQ2FeWwb++wjFFkNBydBnRcG0=;
        b=U+jwFAyBdRgJL63an04xRr97vHABg8wwMn+l+ZR+C4yIrLVPgkkE5WTsKi16j1r5uK
         BS8sbusjD5nRb3MqoMew2ViL9UKE26yGY8q2VT/1VRJwL8/dsXl1ZLDpVfd+NLLbcLAB
         f8NFjz15YoCryfxBJov0sk+Tf1Cl4QMeJqkFwd+XrWS64AyrQCfvbnshlxqLfGCgg4g2
         bU31l4k/xVb7QftKUzqJ1eKcnGB3cvxds9/KFMha1tROzEAPTHXvaQn6nXp03IMRwwcM
         4LwILnEtEGtfI6rTRVH1FYMqJTWokqVl/ruYOaPIl96emctMtq+DheXxpBX1g+o9UDoA
         ASxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808067; x=1797412867;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/a4swrt4HLBn1Z7bX7YQ2FeWwb++wjFFkNBydBnRcG0=;
        b=urg4WcDU5cO86wy9zb7lcJujbeUg/52r0RQiFHX+CTMu2O9eO7Si4lYTblmvjI5m4n
         k0bbnaxOvZdgDMVSxLh6Nyl7mEjEcrcG5T7puVidtwlhMfdRNpKYHW3PDHfn91NQ3ed8
         vHX3lOPZ4ZVAkkUiIdD3KuBFKBQbvdovFAQ6lAa/AdNPo+ly9Mjint0OURoubaPxuILC
         Aq+DbtY41qOVy4nSNtyw+HlTV19strjaD7W0PA/H2n7h0GvbxordSjurECHP6R5piz4p
         XJbcvuNW/ETsTIIUO8lY7oIqQV9dXR6HuYcmCpc00IxB/PzmMOFGeJWnmZYDThqA5W7B
         9gsw==
X-Forwarded-Encrypted: i=1; AL+hErEfx1bxON30AsBZa91UcD2JU7PqxWr8o8OJAwxQB0UqrqZKboBkeiHLgch+3hCiWLJTWymi9fPWSY2C2PWoEJr2Fg==@lists.openembedded.org
X-Gm-Message-State: APuU4Z8JEY/01dEWZbdjSGgMjma3T5GK3qvH82lYIk7CGMBrNM41a3p4
	w5Lyy6BTv8KWptq99gS9njg0y59TIsimE/X7OOeKF8nxme6SonpUP4mvxPmjnIIazVc=
X-Gm-Gg: AZFdTZdHU+SkBa5MJPVnBbvp6MKsaMEQfda1iSDlG9no2cCS6XkXIp4r5WC89+K+xBM
	MZmMm766ziJT+7GA8ov/D6R+XqkBuSQva+FkBPd/f/ihnaqFEmTbCr5f2HqfxUnoKIIv4i6hq3F
	0Fe+2i/HqlX4Q/uue02MkNIvAKYFBHg9BbBFPqbZ6pST2y7x3tWLqbmnudunCAS/R/33bHChhWv
	hxAyeXYnLa1SgfXRr635yma9DDNB2rlXVy6XZvJDm5S4vmwutNVvzz5xbRWdYlQGvN7/sE9ueVV
	9PLh64WRWTmo4rD6gG5+qThaVa0HIwyBr7T1H7Z4f5lLpjuWuzhJT47VxOwcuJ+tGxS9+H+WpJC
	1V2OZf/c7d9Obstmmcr7KLi0S0yOYv9Gl7bp0loHgQPpc/IRU/1OYnRE0/HpP/l87hvK72NW5ZA
	zx33q9BSvuosocYfaXum+uJOa5JnIFKPhOkEoGZ7GF4+4COHWB5VsdFabSNxN/r4hF0ijylRDs4
	DW55hScF0l8a6jbaueyz7vMY6l70Exvb7Su+NaPlUz1SPd5erELWN60gOZeWKg3fKSe7akBpyCX
	sXrL71idGdt3hJEwDnYF18u2GQvlL4MuR9hGazJ7HiP/BYhDfG2OuSuXKXBUdq85AHv9EuEesNO
	mIawmDmXbiJdN6l4=
X-Received: by 2002:a05:600c:4747:b0:4bb:6d61:af7c with SMTP id 5b1f17b1804b1-4bc0ed3e106mr45164305e9.35.1796808067435;
        Wed, 09 Dec 2026 01:21:07 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (static-css-ccs-204145.business.bouyguestelecom.com. [176.157.204.145])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11ced1easm21716815e9.8.2026.12.09.01.21.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:21:07 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 10:21:06 +0100
Message-Id: <DNG3AUDONZXW.7117O7QWM7A0@smile.fr>
Subject: Re: [OE-core][blacksail][PATCH 1/1] expat: add regression test for
 CVE-2026-117610
From: "Yoann Congal" <yoann.congal@smile.fr>
To: <dkelaiya@cisco.com>, <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261206190057.584912-1-dkelaiya@cisco.com>
 <20261206190057.584912-2-dkelaiya@cisco.com>
In-Reply-To: <20261206190057.584912-2-dkelaiya@cisco.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 09:21:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252351

On Sun Dec 6, 2026 at 8:00 PM CET, Darsh Kelaiya -X (dkelaiya - E INFOCHIPS=
 PRIVATE LIMITED at Cisco) via openembedded-core wrote:
> From: Darsh Kelaiya <dkelaiya@cisco.com>
>
> Jo=C3=A3o's Blacksail backport [1] contains the parser fix but omits the
> upstream regression test [2]. Backport that test to Expat 2.8.5 using
> the XML_Char helpers available in this release.
>
> The test checks an initial empty, non-final parse of an external
> subparser followed by a processing instruction. It verifies that the
> handler runs exactly once and receives the expected data.
>
> Apply this commit after Jo=C3=A3o's CVE-2026-117610 fix [1]. All recipe
> patches applied without fuzz and the host runtests suite passed.
>
> [1] https://patchwork.yoctoproject.org/project/oe-core/patch/202611181030=
42.1825679-3-joaomarcos.costa%40bootlin.com/
> [2] https://github.com/libexpat/libexpat/commit/cedb704d2cad9d6ef77f8f172=
104d3e751eccfd2
>
> Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
> ---
>  .../expat/CVE-2026-117610-regression.patch    | 100 ++++++++++++++++++
>  meta/recipes-core/expat/expat_2.8.5.bb        |   1 +
>  2 files changed, 101 insertions(+)
>
> diff --git a/meta/recipes-core/expat/expat/CVE-2026-117610-regression.pat=
ch b/meta/recipes-core/expat/expat/CVE-2026-117610-regression.patch
> new file mode 100644
> index 0000000000..e9a13f58d0
> --- /dev/null
> +++ b/meta/recipes-core/expat/expat/CVE-2026-117610-regression.patch
> @@ -0,0 +1,100 @@
> +From cedb704d2cad9d6ef77f8f172104d3e751eccfd2 Mon Sep 17 00:00:00 2001
> +From: Sebastian Pipping <sebastian@pipping.org>
> +Date: Mon, 26 Oct 2026 17:17:57 +0100
> +Subject: [PATCH] tests: Add a test for a initial non-final empty subpars=
er
> + parse
> +
> +.. with a handler call
> +
> +CVE: CVE-2026-117610
> +Upstream-Status: Backport [https://github.com/libexpat/libexpat/commit/c=
edb704d2cad9d6ef77f8f172104d3e751eccfd2]

Hello,

> +Backport Changes:
> +- Compare handler data with the existing XCS macro and xcstrcmp test
> +  helper in Expat 2.8.5. This replaces xcsdup_str allocations,
> +  allocation assertions and frees, avoiding the newer xcs helpers.
> +- Count processing instruction callbacks and check after parsing that
> +  the handler ran exactly once.

This second point is a new test that does not exist upstream. I can't
accept it.

> +
> +Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
> +---
> + tests/misc_tests.c | 59 ++++++++++++++++++++++++++++++++++++++++++++++
> + 1 file changed, 59 insertions(+)
> +
> +diff --git a/tests/misc_tests.c b/tests/misc_tests.c
> +index 717cc2d..7fd17de 100644
> +--- a/tests/misc_tests.c
> ++++ b/tests/misc_tests.c
> +@@ -958,6 +958,64 @@ START_TEST(test_misc_input_2gb) {
> + }
> + END_TEST
> +=20
> ++static void
> ++comparingPiHandler(void *userData, const XML_Char *target,
> ++                   const XML_Char *data) {
> ++  int *const piCalls =3D (int *)userData;
> ++
> ++  assert_true(xcstrcmp(target, XCS("target")) =3D=3D 0);
> ++  assert_true(xcstrcmp(data, XCS("data")) =3D=3D 0);
> ++  ++(*piCalls);

The piCalls counter does not exist in the referenced upstream patch.

Regards,
--=20
Yoann Congal
Smile ECS

