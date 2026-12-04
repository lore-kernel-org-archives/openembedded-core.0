Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2292.1796365201310835505
 for <openembedded-core@lists.openembedded.org>;
 Thu, 03 Dec 2026 22:20:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=GWX0r8t0;
 spf=pass (domain: gmail.com, ip: 74.125.224.46, mailfrom: raj.khem@gmail.com)
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-67ede48c826so297643d50.2
        for <openembedded-core@lists.openembedded.org>; Thu, 03 Dec 2026 22:20:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796365200; cv=none;
        d=google.com; s=arc-20260327;
        b=nM/liD0wavyaXtK0bguNZdB1ehbn1Rc6PLB2+lGKfwVAPHEtQ2TFMYfMDxq9NfYolO
         RE/SMKGzKC2lHxvXwBiM0V7EjGuw/LVVFQHbpRrZQJcWCIsq5xjvSilvNvtawiQ++Arl
         /OpBXW8g8OkCG6/XhfWBg2nW0T/3TINBUialdVTxnmk6eIKxE3rLttuWr0Mr2bItCWfU
         WbQWDQfN+ajdiSAKXth1Vb6ji15Lryvs94wVyql/I/xlaOyaJ7ER7YdZoLjSvP9G57P5
         Y05PfoniU+L892WEalgolkUj5N5Z9E4e1EaV66BrX3jKj++3rVxI9LGWl2PoUSOai2lh
         gfUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=CJa+4R8riO68hxlHAnr5+A35DjH9wVv6MUJMkBJSLXY=;
        fh=Ab5QchtAs08eZNSFiBl6MfJNprT6k/vVQ8w3IX57Q1U=;
        b=sxV2arVil1yXjy0UiDmJW0oIN7HbPcmOmZCvo8lNSLnaihKVDjq7sYViPNX9HW+v+D
         jUiOWiLfZ/Gxwc6hHS5bJVaTasH9pqiaxMkSZWBMZjRb17slra4O0+InXB+2gKErZomq
         8r4xLPrhxLXjk6ipnHdBPqTEMaJxqh8cQKVFtErgRafhqkPnJC6f3Bq5R+HIX/1LLcE+
         ctKq6V+xPmlBTENkteS8w907vNOL1bFyAxbpRnKmpOsyIVCkyMloU1H4UXWt5HXUBmCi
         BJkk45H7ZHUHvLsg1/kgnG6eR8O5AnOPQ1btxZ37CcBS7UFfxQHxZtKCFBbbF7nltxMP
         oIOQ==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796365200; x=1796970000; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CJa+4R8riO68hxlHAnr5+A35DjH9wVv6MUJMkBJSLXY=;
        b=GWX0r8t0ATg8LvCGAIqjg0TcNF6bT59z1UXApGC6tI2AWUJtF1GfhWCkmQKkkEXlfh
         LR1X6N8+NRL5nZCBPavigrGKJdEP0TlGzYOL2VeTocLwJj/ACUFQkuwZ4yj+osJU0uc1
         bbm0bWU+wGPXyxDODXHzzsSAQhF3Sgzq2kjctv4mtUAFMlkSi7CblUzxcsK5HO0Xb/bJ
         +yOGQJV0s4Vr6TPC09x0gGSE6WHX32PKo/Cngi1w1iDHJQkNRBMoKa8tqQBf3YBcKmZM
         MsrAAzIfr0zFUE5wpfK4OzEO7rXoX9YkSVSBzxQF2YYT9Kuq4IZmAifF0DphJb76Molx
         ER3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796365200; x=1796970000;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CJa+4R8riO68hxlHAnr5+A35DjH9wVv6MUJMkBJSLXY=;
        b=bLotiQYJxh50j4718+beJMlpxXVVfP84W1ozcbG0n3S/FI+X9VmG6T2e/uXmyM/z7/
         mjsi3HewawQezwi+5ow55SKcwnkc5xxo1Qmh0la1JjmQSSy7qjEYxS3EDx7D1zNNKooV
         QpqfhHPV8eots7Fusihop/69QIJXDVvA7uxIjljFevj9vGXfggmoUaTDXt4MOTDoSQYx
         y10tShCUu2cxrqDQ5hO8pRXnKv6enGKDQFBPaGX7hH9+D+KUNAqFIj9Y62YSfbMWJh8f
         BWvTVzF5SBjKglGAFNkMtx7jRzUSgjAleRKkvH69srXudnl0MZTS4ltKDREpJzg5jACp
         Ymlg==
X-Gm-Message-State: AB4q+uHuxpcNeHFrQw6RDYO/fXCWYey6RJJ9YkX/bcf7+ZddmzoNvbl/
	UbkXXohIx5ZoKH6on6NECzfSfiGGjzbsf/CkgkftOL9bDIY04Jbc1rg6Q5qKZknOYgBi3Jwbs9T
	svpD+doO6rLDVe5EytHiqhrQaVgQ97uAR/A==
X-Gm-Gg: AZFdTZfm1gwZd4qewBNRMHGSxKl8cdR6KTSwB6j4Gs7dtPdHbZRHRZLi2yacmKqK6XN
	zfRBOJCiLg/u4kCH8Fr4YCL6Ny7e0HDNohDQA0ycv+EbqRhkBns9sYjhAccUXvjJg5grT4LbhFU
	t60lYV/25ZxNwgnWhj/rt4OGr/UbCLiB2VICMPzk21Hv356l9Supln1wFEDxf6ouQRNll5rGPQF
	/Z0rtlXaR1w/QfwIouMQZLgXbj7uz795V0b3/zBszWVGWX7YN7SnNduSeKqPMOX0eGt49EGxGmn
	dMQyyP7Wd0eS32Dk1oqmVwCv4TJDH3PDZZNy04QbYrFgduUAHCMOydbuWphApWmgLMqQiwwO1n5
	7hGWx3zhVdhcgw8NK3hl1CclBhwartMx8VAeSXBS3hDCOFJaj3FbbzY4MJP7WxzQnRjoA5qFBJs
	GKsdKZX8x4DZZbkMr41BWvob3ZGtt3opS0aGi7Wc302SyFVzG6CTCjApJVuGpCVpuHeP6P0dRgq
	3F6ASFVv1ujGNikdqHRzJk5NqLWjjjc82jxacU1t29Yd47jna1i+D42dARkC7lTUNAayRDB5YqG
	wKgZpsXHFxBjzg7AX24fRgxtdAPFMUty31BlZWM0yJLLxP4XoVQGsRr9vRQl7bCPSwe/i57NdiH
	hHa9gEfDyt/HiQO7CvgzekQ==
X-Received: by 2002:a05:690e:11cd:b0:67c:efb:636c with SMTP id
 956f58d0204a3-67f7243649cmr509563d50.51.1796365199312; Thu, 03 Dec 2026
 22:19:59 -0800 (PST)
MIME-Version: 1.0
References: <20261203130128.3389153-1-ross.burton@arm.com>
In-Reply-To: <20261203130128.3389153-1-ross.burton@arm.com>
From: Khem Raj <raj.khem@gmail.com>
Date: Thu, 3 Dec 2026 22:19:33 -0800
X-Gm-Features: Aa3M54olWQIORDcWOpC4XE2eLnbQhvoNGeSR4lcgxPoKf0S59vsGO08l1Jg3R5Y
Message-ID: <CAMKF1sqceD-Rdpob1-3QD7aZTy_N+Wt0Un+YE2Vh_8N7smp9Og@mail.gmail.com>
Subject: Re: [OE-core] [PATCH] python3-unittest-automake-output: upgrade 0.4
 -> 0.5
To: ross.burton@arm.com
Cc: openembedded-core@lists.openembedded.org
Content-Type: multipart/alternative; boundary="000000000000978ac30661c8dd96"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 06:20:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251920

--000000000000978ac30661c8dd96
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Patchfiles need to be deleted as well.

On Thu, Dec 3, 2026 at 5:01=E2=80=AFAM Ross Burton via openembedded-core
<ross.burton=3Darm.com@lists.openembedded.org> wrote:

> Upstream changelog:
>
> - pyproject.toml: raise flit-core dependency to <5
> - tests: handle new dict comparison output in pytest 9.2.0
> - pytest: use hookimpl(trylast=3DTrue) instead of mark.trylast
> - Rewrite the PyTest plugin
>
> Drop now-redundant patches.
>
> Signed-off-by: Ross Burton <ross.burton@arm.com>
> ---
>  ...tput_0.4.bb =3D> python3-unittest-automake-output_0.5.bb} | 7 ++-----
>  1 file changed, 2 insertions(+), 5 deletions(-)
>  rename meta/recipes-devtools/python/{
> python3-unittest-automake-output_0.4.bb =3D>
> python3-unittest-automake-output_0.5.bb} (60%)
>
> diff --git a/meta/recipes-devtools/python/
> python3-unittest-automake-output_0.4.bb b/meta/recipes-devtools/python/
> python3-unittest-automake-output_0.5.bb
> similarity index 60%
> rename from meta/recipes-devtools/python/
> python3-unittest-automake-output_0.4.bb
> rename to meta/recipes-devtools/python/
> python3-unittest-automake-output_0.5.bb
> index f16cda97c39..c75a758fd59 100644
> --- a/meta/recipes-devtools/python/python3-unittest-automake-output_0.4.b=
b
> +++ b/meta/recipes-devtools/python/python3-unittest-automake-output_0.5.b=
b
> @@ -3,12 +3,9 @@ HOMEPAGE =3D "
> https://gitlab.com/rossburton/python-unittest-automake-output"
>  LICENSE =3D "MIT"
>  LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3Df6f16008d9fb7349f06609329f1ab=
93b"
>
> -SRC_URI =3D "git://
> gitlab.com/rossburton/python-unittest-automake-output;protocol=3Dhttps;br=
anch=3Dmain;tag=3D${PV}
> <http://gitlab.com/rossburton/python-unittest-automake-output;protocol=3D=
https;branch=3Dmain;tag=3D$%7BPV%7D>
> \
> -
>  file://0001-pytest-use-hookimpl-trylast-True-instead-of-mark.try.patch \
> -
>  file://0002-pyproject.toml-allow-building-with-flit_core-4.patch \
> -           "
> +SRC_URI =3D "git://
> gitlab.com/rossburton/python-unittest-automake-output;protocol=3Dhttps;br=
anch=3Dmain;tag=3D${PV}
> <http://gitlab.com/rossburton/python-unittest-automake-output;protocol=3D=
https;branch=3Dmain;tag=3D$%7BPV%7D>
> "
>
> -SRCREV =3D "4d64324a8910ad28b3157f902c35f19fcb479bc0"
> +SRCREV =3D "b04271fdc536fb0fdc8000769123dbddbd9a76cf"
>
>  inherit python_flit_core
>
> --
> 2.43.0
>
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#251888):
> https://lists.openembedded.org/g/openembedded-core/message/251888
> Mute This Topic: https://lists.openembedded.org/mt/122572428/1997914
> Group Owner: openembedded-core+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-core/unsub [
> raj.khem@gmail.com]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>
>

--000000000000978ac30661c8dd96
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Patchfiles need to be deleted as well.=C2=A0</div><br><div=
 class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=3D"gmai=
l_attr">On Thu, Dec 3, 2026 at 5:01=E2=80=AFAM Ross Burton via openembedded=
-core &lt;ross.burton=3D<a href=3D"mailto:arm.com@lists.openembedded.org">a=
rm.com@lists.openembedded.org</a>&gt; wrote:<br></div><blockquote class=3D"=
gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(20=
4,204,204);padding-left:1ex">Upstream changelog:<br>
<br>
- pyproject.toml: raise flit-core dependency to &lt;5<br>
- tests: handle new dict comparison output in pytest 9.2.0<br>
- pytest: use hookimpl(trylast=3DTrue) instead of mark.trylast<br>
- Rewrite the PyTest plugin<br>
<br>
Drop now-redundant patches.<br>
<br>
Signed-off-by: Ross Burton &lt;<a href=3D"mailto:ross.burton@arm.com" targe=
t=3D"_blank">ross.burton@arm.com</a>&gt;<br>
---<br>
=C2=A0...<a href=3D"http://tput_0.4.bb" rel=3D"noreferrer" target=3D"_blank=
">tput_0.4.bb</a> =3D&gt; <a href=3D"http://python3-unittest-automake-outpu=
t_0.5.bb" rel=3D"noreferrer" target=3D"_blank">python3-unittest-automake-ou=
tput_0.5.bb</a>} | 7 ++-----<br>
=C2=A01 file changed, 2 insertions(+), 5 deletions(-)<br>
=C2=A0rename meta/recipes-devtools/python/{<a href=3D"http://python3-unitte=
st-automake-output_0.4.bb" rel=3D"noreferrer" target=3D"_blank">python3-uni=
ttest-automake-output_0.4.bb</a> =3D&gt; <a href=3D"http://python3-unittest=
-automake-output_0.5.bb" rel=3D"noreferrer" target=3D"_blank">python3-unitt=
est-automake-output_0.5.bb</a>} (60%)<br>
<br>
diff --git a/meta/recipes-devtools/python/<a href=3D"http://python3-unittes=
t-automake-output_0.4.bb" rel=3D"noreferrer" target=3D"_blank">python3-unit=
test-automake-output_0.4.bb</a> b/meta/recipes-devtools/python/<a href=3D"h=
ttp://python3-unittest-automake-output_0.5.bb" rel=3D"noreferrer" target=3D=
"_blank">python3-unittest-automake-output_0.5.bb</a><br>
similarity index 60%<br>
rename from meta/recipes-devtools/python/<a href=3D"http://python3-unittest=
-automake-output_0.4.bb" rel=3D"noreferrer" target=3D"_blank">python3-unitt=
est-automake-output_0.4.bb</a><br>
rename to meta/recipes-devtools/python/<a href=3D"http://python3-unittest-a=
utomake-output_0.5.bb" rel=3D"noreferrer" target=3D"_blank">python3-unittes=
t-automake-output_0.5.bb</a><br>
index f16cda97c39..c75a758fd59 100644<br>
--- a/meta/recipes-devtools/python/<a href=3D"http://python3-unittest-autom=
ake-output_0.4.bb" rel=3D"noreferrer" target=3D"_blank">python3-unittest-au=
tomake-output_0.4.bb</a><br>
+++ b/meta/recipes-devtools/python/<a href=3D"http://python3-unittest-autom=
ake-output_0.5.bb" rel=3D"noreferrer" target=3D"_blank">python3-unittest-au=
tomake-output_0.5.bb</a><br>
@@ -3,12 +3,9 @@ HOMEPAGE =3D &quot;<a href=3D"https://gitlab.com/rossburto=
n/python-unittest-automake-output" rel=3D"noreferrer" target=3D"_blank">htt=
ps://gitlab.com/rossburton/python-unittest-automake-output</a>&quot;<br>
=C2=A0LICENSE =3D &quot;MIT&quot;<br>
=C2=A0LIC_FILES_CHKSUM =3D &quot;file://LICENSE;md5=3Df6f16008d9fb7349f0660=
9329f1ab93b&quot;<br>
<br>
-SRC_URI =3D &quot;git://<a href=3D"http://gitlab.com/rossburton/python-uni=
ttest-automake-output;protocol=3Dhttps;branch=3Dmain;tag=3D$%7BPV%7D" rel=
=3D"noreferrer" target=3D"_blank">gitlab.com/rossburton/python-unittest-aut=
omake-output;protocol=3Dhttps;branch=3Dmain;tag=3D${PV}</a> \<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0file://0001-pytest-use-hookimpl-t=
rylast-True-instead-of-mark.try.patch \<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0file://0002-pyproject.toml-allow-=
building-with-flit_core-4.patch \<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;<br>
+SRC_URI =3D &quot;git://<a href=3D"http://gitlab.com/rossburton/python-uni=
ttest-automake-output;protocol=3Dhttps;branch=3Dmain;tag=3D$%7BPV%7D" rel=
=3D"noreferrer" target=3D"_blank">gitlab.com/rossburton/python-unittest-aut=
omake-output;protocol=3Dhttps;branch=3Dmain;tag=3D${PV}</a>&quot;<br>
<br>
-SRCREV =3D &quot;4d64324a8910ad28b3157f902c35f19fcb479bc0&quot;<br>
+SRCREV =3D &quot;b04271fdc536fb0fdc8000769123dbddbd9a76cf&quot;<br>
<br>
=C2=A0inherit python_flit_core<br>
<br>
-- <br>
2.43.0<br>
<br>
<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
Links: You receive all messages sent to this group.<br>
View/Reply Online (#251888): <a href=3D"https://lists.openembedded.org/g/op=
enembedded-core/message/251888" rel=3D"noreferrer" target=3D"_blank">https:=
//lists.openembedded.org/g/openembedded-core/message/251888</a><br>
Mute This Topic: <a href=3D"https://lists.openembedded.org/mt/122572428/199=
7914" rel=3D"noreferrer" target=3D"_blank">https://lists.openembedded.org/m=
t/122572428/1997914</a><br>
Group Owner: <a href=3D"mailto:openembedded-core%2Bowner@lists.openembedded=
.org" target=3D"_blank">openembedded-core+owner@lists.openembedded.org</a><=
br>
Unsubscribe: <a href=3D"https://lists.openembedded.org/g/openembedded-core/=
unsub" rel=3D"noreferrer" target=3D"_blank">https://lists.openembedded.org/=
g/openembedded-core/unsub</a> [<a href=3D"mailto:raj.khem@gmail.com" target=
=3D"_blank">raj.khem@gmail.com</a>]<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
<br>
</blockquote></div>

--000000000000978ac30661c8dd96--
