Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8945.1798559616459303515
 for <openembedded-core@lists.openembedded.org>;
 Tue, 29 Dec 2026 07:53:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=DckHnJY/;
 spf=pass (domain: gmail.com, ip: 209.85.222.170, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94b0803169eso646887285a.3
        for <openembedded-core@lists.openembedded.org>; Tue, 29 Dec 2026 07:53:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798559615; cv=none;
        d=google.com; s=arc-20260327;
        b=QQLUOY3f/feXlHHjEMts+qrZJpNk1+vBVAji/gLJP8g0D7NaFa5rYlbmdcX4cOKOtP
         r4s0jl9Q5kGg4sWEZz+PkZ42kuaYCERN5rmID9TGvPpk0dyrOV9/sOZL66Gyr2Xjs0PP
         5eshBkwvHG7G/I9n5ubVJYArhKuya3uEtDdQ1E3cNsXlakkk0FbmQIFZ/4GI2NApOBma
         1WzlYYrrfQlrKPORZMN5qY11iszjnQxxYbkJZl5uhSFXeIiT5CuNSroA/E87LDcA1BSo
         izjM4KSDqZcuPUYzOY/UFvkeZNei3FomLKKh44yUxK1m0u+l1YyqvwvoPudokrVQbmgx
         Fzag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=8JMSaeAKdotm9yIgNYSt8VufbGvHIhmUSLwFM2EKw0E=;
        fh=hyIDElT2qIkMbfAvfNt8SpexhWXoBfQ5TThEme1mcf0=;
        b=PCU14MERu/u5sXbgJ6i3gTQh7X97qEqEVQjsuLN6nUvV6kUkQyJDXrZgc1yRbAMaR2
         qzeYOtH41I4AWRBhy1RpPujW5relOCW/6Mhns4IpFSrNFV7vzR2RCMblWugCLYOrXbw0
         M/vgDoH2cNIjN3gmegwB8bmYCWCfwfYG5nsapQOGcRiBIO1g+nfrNqoYaVLdd6jD5J+L
         b9bDH35vm3OTBVjdhslLOVj9vKkN16/Egx1F/Fv8jEEAPXrGmltuwJszw7Wm0+QSXKI7
         GlypU+2629jW4qzy8N7V+VRNcE0yx7jk9+Z8vyx5keIqQc4YsTAXtVYm/W3afE2oYfl9
         m9ww==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798559615; x=1799164415; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8JMSaeAKdotm9yIgNYSt8VufbGvHIhmUSLwFM2EKw0E=;
        b=DckHnJY/gbta+zTq1/cZssM/naky2k6Vyz+/84qM/02HWHia03WO4jQqd8GI4MIQE8
         1GEP773nKIdXrUWIZQ+eHnanxCWwychhISikdUXgz+a6/Au8IZ4c8zkugzAD1r2bUthH
         uXet8qVGfDasv2x8WzgmBlp2QTbOVl/ou47XCGOpaRW4EItBptCHKtQjuDmWxtyTYaR9
         8zqF6gr6S53zVBEl229r5BUZx5pYHY7nqQm7y7SHme4iz+d4C4JdKSEH6xq2D2b0EGMe
         KyfYUwIBsN7syVXsFCtfR3MBZa25rWiRBRDOyWZ2lbUT0ATNWrJaTouidmNmsf7pwR1U
         uQdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798559615; x=1799164415;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8JMSaeAKdotm9yIgNYSt8VufbGvHIhmUSLwFM2EKw0E=;
        b=IguexxNHZ4bEigfrXwJEW7SmtXH1VO6wziODV0cqknuLYRBLjzAs894TdCqb1w4Gc9
         BcEOfGvpaJTI/VumnQMfqut8IpQUhQ4YUqbBEGMrhXT1cg1PTC6xKRHQHqptb2dTYnw3
         IXuuGJMsnNe0JyT8eNyRifoQryC+PaJEH6+ua90+B47Fcp17APf3Vus0WgicY+TAZnsG
         13COXAPvwxfRkiHZAPwhNBzcd3ZD2pV/AfIRaFWW7dkqIEseaASIJW/HJFvDxjYwb1L0
         C2XP7CWdEaUAdZjyvNyEktjJbdmE380Naw3C8zCROcCuJobiNc+XrXgI3xxIXglQr5Sk
         ThBg==
X-Gm-Message-State: AB4q+uEqKs2YtUwKtxZybVTUAiMWokrJNzKOniwLz5n4g9oM4t5LiHQZ
	2lJOjqoBQGx0iLzq+XVNHKlTT+RVI1SW/QHNkoZRD5sRCyfHKfvCkvJjPN7WJi7Z3BBgVO5aijC
	dFmt2uv7J1qopgj6rAm1yxEej2OdhvXU=
X-Gm-Gg: AZFdTZef8jN50s3yAopDZPoFkNf4m2TTkCR26ju4FTCfhAyFPmgJiTZ7u4A3S4ThnNz
	yECTTj1thjSUoO1Q913BfR91Zl6/+KVbIaI6dbnB8Q3Y3+i8i8JqbfyC6VH07glF3y9JP/J0p6H
	c9miAbyx/Em8DKGDT/Sh7UofYePsaVPvjmQsp8KTPgXXQJn/CAqM7Amn6Q62VYYfQZKjHryZWQR
	XIbaU9Gasbp5JzIjs+Sb8Kq3JZBOxYlmh3tpOLKwQ6Q8CmzFJlX9jjYMCseczSVEGDki6qKHjZ7
	q1GFgbThePJ70ArUeVYcy8W72nocSSQFENNx/Bx0ZITXr5q04hAq5pgeWTuPFo6f8DhxYeEt3JC
	Qab+33kfP3bQWJxN+BC71xU5jlcDfQ95FMHL5Z1W9tZVfmEV7cgkxmsBVrnQcaDIFeU6pP5lgmL
	r1Bc8a13wYlN1G87JqSSTqjW3hHyI5Qv+ZABsCKXXulKlB0fUq6sDm
X-Received: by 2002:a05:6214:2502:b0:926:606a:7e1b with SMTP id
 6a1803df08f44-926606a7f9cmr266769036d6.19.1798559615140; Tue, 29 Dec 2026
 07:53:35 -0800 (PST)
MIME-Version: 1.0
References: <20261228102700.758394-1-yamane07ynct@gmail.com> <20261228102700.758394-8-yamane07ynct@gmail.com>
In-Reply-To: <20261228102700.758394-8-yamane07ynct@gmail.com>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Tue, 29 Dec 2026 16:53:23 +0100
X-Gm-Features: Aa3M54o_vY5fQbau-5jdrh0H6wJ0z2sJY1cccoxNb7o4gfPKZH-Z0zEoWr7IHHM
Message-ID: <CANNYZj9yLjw1U7QCJ9mo5U9KtCdHGC5B7o8snRG2jqKNeXn8Vw@mail.gmail.com>
Subject: Re: [OE-core] [PATCH 7/8] gettext: do not detect libacl, libattr,
 json-c and libcurl
To: yamane07ynct@gmail.com
Cc: openembedded-core@lists.openembedded.org
Content-Type: multipart/alternative; boundary="000000000000f7c6a60663c7ca39"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 29 Dec 2026 15:53:37 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253799

--000000000000f7c6a60663c7ca39
Content-Type: text/plain; charset="UTF-8"

On Mon, 28 Dec 2026 at 11:27, Daisuke Yamane via openembedded-core
<yamane07ynct=gmail.com@lists.openembedded.org> wrote:

> +Subject: [PATCH] gettext-tools: add --disable-spit-in-c
> +
> +libjson-c and libcurl are used whenever they are found, with no option to
> +turn them off. Add one, so that the build does not depend on the host.
> +
> +Upstream-Status: Inappropriate [oe specific]
> +
> +AI-Generated: Uses Claude Code (Claude Opus 5.6)
> +Signed-off-by: Daisuke Yamane <yamane07ynct@gmail.com>
> +---
> + gettext-tools/configure.ac | 7 ++++++-
> + 1 file changed, 6 insertions(+), 1 deletion(-)
> +
> +diff --git a/gettext-tools/configure.ac b/gettext-tools/configure.ac
> +index f30f3a6..125fe78 100644
> +--- a/gettext-tools/configure.ac
> ++++ b/gettext-tools/configure.ac
> +@@ -563,7 +563,12 @@ fi
> + AC_MSG_RESULT([$gt_libcurl_found])
> +
> + dnl Check in which form to install the 'spit' program.
> +-AM_CONDITIONAL([BUILD_SPIT_IN_C], [test -n "$LIBJSON_C" && test -n
> "$LIBCURL"])
> ++AC_ARG_ENABLE([spit-in-c],
> ++  [  --disable-spit-in-c     do not build the C version of 'spit', which
> needs
> ++                          libjson-c and libcurl],
> ++  [], [enable_spit_in_c=yes])
> ++AM_CONDITIONAL([BUILD_SPIT_IN_C],
> ++  [test "$enable_spit_in_c" != no && test -n "$LIBJSON_C" && test -n
> "$LIBCURL"])


This change to gettext is not oe-specific, and can be submitted upstream.
Can you do it please?

Alex

--000000000000f7c6a60663c7ca39
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_quote gmail_quote_container"><div dir=
=3D"ltr" class=3D"gmail_attr">On Mon, 28 Dec 2026 at 11:27, Daisuke Yamane =
via openembedded-core &lt;yamane07ynct=3D<a href=3D"mailto:gmail.com@lists.=
openembedded.org">gmail.com@lists.openembedded.org</a>&gt; wrote:<br></div>=
<blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-=
left:1px solid rgb(204,204,204);padding-left:1ex">+Subject: [PATCH] gettext=
-tools: add --disable-spit-in-c<br>
+<br>
+libjson-c and libcurl are used whenever they are found, with no option to<=
br>
+turn them off. Add one, so that the build does not depend on the host.<br>
+<br>
+Upstream-Status: Inappropriate [oe specific]<br>
+<br>
+AI-Generated: Uses Claude Code (Claude Opus 5.6)<br>
+Signed-off-by: Daisuke Yamane &lt;<a href=3D"mailto:yamane07ynct@gmail.com=
" target=3D"_blank">yamane07ynct@gmail.com</a>&gt;<br>
+---<br>
+ gettext-tools/<a href=3D"http://configure.ac" rel=3D"noreferrer" target=
=3D"_blank">configure.ac</a> | 7 ++++++-<br>
+ 1 file changed, 6 insertions(+), 1 deletion(-)<br>
+<br>
+diff --git a/gettext-tools/<a href=3D"http://configure.ac" rel=3D"noreferr=
er" target=3D"_blank">configure.ac</a> b/gettext-tools/<a href=3D"http://co=
nfigure.ac" rel=3D"noreferrer" target=3D"_blank">configure.ac</a><br>
+index f30f3a6..125fe78 100644<br>
+--- a/gettext-tools/<a href=3D"http://configure.ac" rel=3D"noreferrer" tar=
get=3D"_blank">configure.ac</a><br>
++++ b/gettext-tools/<a href=3D"http://configure.ac" rel=3D"noreferrer" tar=
get=3D"_blank">configure.ac</a><br>
+@@ -563,7 +563,12 @@ fi<br>
+ AC_MSG_RESULT([$gt_libcurl_found])<br>
+ <br>
+ dnl Check in which form to install the &#39;spit&#39; program.<br>
+-AM_CONDITIONAL([BUILD_SPIT_IN_C], [test -n &quot;$LIBJSON_C&quot; &amp;&a=
mp; test -n &quot;$LIBCURL&quot;])<br>
++AC_ARG_ENABLE([spit-in-c],<br>
++=C2=A0 [=C2=A0 --disable-spit-in-c=C2=A0 =C2=A0 =C2=A0do not build the C =
version of &#39;spit&#39;, which needs<br>
++=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 libjson-c and libcurl],<br>
++=C2=A0 [], [enable_spit_in_c=3Dyes])<br>
++AM_CONDITIONAL([BUILD_SPIT_IN_C],<br>
++=C2=A0 [test &quot;$enable_spit_in_c&quot; !=3D no &amp;&amp; test -n &qu=
ot;$LIBJSON_C&quot; &amp;&amp; test -n &quot;$LIBCURL&quot;])</blockquote><=
div><br></div><div>This change to gettext is not oe-specific, and can be su=
bmitted upstream. Can you do it please?</div><div><br></div><div>Alex=C2=A0=
</div></div></div>

--000000000000f7c6a60663c7ca39--
