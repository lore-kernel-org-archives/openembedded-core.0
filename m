Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.36025.1796055615698834704
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 08:20:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=FXMs+tQU;
 spf=pass (domain: gmail.com, ip: 74.125.224.44, mailfrom: raj.khem@gmail.com)
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67c6a0abc2eso11186589d50.0
        for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 08:20:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796055615; cv=none;
        d=google.com; s=arc-20260327;
        b=OitXeBYqUCJtDz5KIAXHAX0hHIzn4qzW3VPrYy0Iv01EFjCq2rW12NILKSKx3qTLTZ
         p9tS5xyekYbhlYpuLAkmtRgifDFy6kaskFjg/9GuP+pZ40p59lvRpiiuOp+ftcSXGhUE
         9SyG0MCwSerGrxVtFkNsDDVrGCwpr94BvlhC3BgYTcs1YVB753546+ymQZwUwf7GSMwf
         XUvLMbbsjffjE1cds/mEN0n6Uv5yDNpwzAhqM2a/0ZP54zKOgpPGnp9+CQRMbkH2tZ7u
         v1e7DVIbph+GGcuhGsGmPcdF4DWonNMF6EHMgGxoGTScJq4AqxkiTjFa2oL5Wc8zNHCU
         QkPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=z1vJKqVDoufpVhv83hRs6sxmSHV6KdupayXw5PzLrfU=;
        fh=/e1p8OWu9dX/A/q+nPEhA+jR5GpFuJgCwwElFgmOWTg=;
        b=FpGV5RgYc+y+6JNhmBXWQ4OK80TYcv9t7jKIJZcpcRZe2rE3vwL5+V5jJ4dvWKprsy
         QPLxU64cp7aGki0lesyXdLy+2IOvhRuFcfY75jv3OMKqOPDTmx+kcuK1eowpVVgkpXTR
         0Yyi7k7ai595CwvAPA1SAdK4Zdo6CC8Zuw8pR9UaEnX5dNuPiUsA3aaIRs48hSoG+Hzg
         +7FSJcpEfzW/yuBHeLCj8Wt/u5pSB1RQYJly4OCoMxKOJJdjDi8Y4I2FFgfA+Ga3UWiE
         NnbO2wwzuDRnyLEIeEobSzU1r6cuiBWKS+FGX00eTM1mQB0IZLfpGGdNBQaUjnBDI8Py
         8Jaw==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796055615; x=1796660415; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z1vJKqVDoufpVhv83hRs6sxmSHV6KdupayXw5PzLrfU=;
        b=FXMs+tQUOLERRHXOEhftGPu5XHXsru6Qiu8FV78J1g+l3pAN/CEceWtz0nYzZhr4WZ
         mPNyl0Zqf9Ed5Id3GvK3kQ3DEf3rNZ2Wcfs/blrXj9JyRla5WDc2n+uMqO/h1fcIuALH
         hczX2eJrtrdZHQqI9mG3moIIRsTekSEIJ55BCloeczUIoPIVxs/d40hUW8LZggueSEns
         32d/NrTmXvABo54ro+NmvLdb2FA8R2AznagEPg7QiFPOuZ75a8uQZHkzBFvGgo70XMR4
         MCPQkbzWIL120lYfvvhMq1ujSgC+pTtFhAerrPklP6jhNFIMOC7sXHceFL02SnACK+da
         dOnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055615; x=1796660415;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=z1vJKqVDoufpVhv83hRs6sxmSHV6KdupayXw5PzLrfU=;
        b=Wnm/neXuykSuKJ1x9u42ELxswvgwnBfwJF6jEPXfbClJscTJhL4gngRSSYIWWgQWWK
         m/MQQ/HXySO2VCUPf+cAFo5s8Y6jgW8PD8upGVHRxyOO4CKQbY0L0Vc3bH5Ve86zwqkA
         A/5O0V2/o0790EI5XWJx5JhkHeAnVGTU/cuyBUtPgWvKVGJU3gJ4BqZAL/iWfdt9GQ4A
         c9dG8ieztUFIN2sE0/RPaK5fYewTqstXIRLm/EFR96bXkH2+9BxWF4LijuBfGLCv8qGp
         OawVCxteMVm7flHc4qnyGxw7jv6mYvYcPCsOuYkTRsoILS11UiWwmQDbWYQBAk63ySVg
         gE2w==
X-Gm-Message-State: APuU4Z/zNWKktKKKEFH8MBYc3mJp5wRNqKKwncU5yvrWiRe53K1lMLED
	kylqDXLdXu94GiH2Udy5eCO55TXA6WpKQWsNjc3OEmwNnpi83EYe6+H9LDTkBlm6CEpXh1gd7se
	rPTV/xIV0+zAfn9NI/8IOmsjsCKKDjYU=
X-Gm-Gg: AZFdTZeeaCFiNJlwoK3yc5wZxIo7Br1iXTnESj3i+lRUd/PxLarJL50dFvgF9bN+6r+
	kk+Cs0+tfxBxoSNd78i1YK6WFZDhg8lJabkyIxk602i4eXQe2Q9W6dJ2bOCPrqaUBH5pDSJ/Zpj
	PhZsjOG/jsFPZkS+gvxYwUNxmvnwVTUVGQfuyUNd7X5fnxkam6kzq2tq1WkZtJ/1owx+Z1Epywc
	LuqvxlRvm+7bbnDZHd4Fgss7t6l04Gtw2+qF8kXdnNyHMfi6dnN+Mo7xivcOzMmHxNmR/Czpoam
	D9nX7Fft/s3Eqzbf0xu/lzWMwowuNAibrox6SUBW5XedkCMdY4X65cgqK9CgGSYusuRyXJ7ttZ+
	vwulXljYh5IIPdrdN3x2buOud/S2EcZ0F6PcL0461unMOXXjmtSF5w3qGvtMrYfpkoGt2U9thuC
	ZAW+6Uw6uPrC8J0tCmM0kos2+1EfcfOzENXp9n16zqRcS7ojl9JnHhxDZEbiIslI8ldgF4GBTek
	9n/dVDZ74ikKIYhSoEIru5Mt+QqsTlTmSGWdXdfyOFSBISqxC2rmLx7jKRD31ytZtFBZZyV0Zku
	JcjsZZjqmb/jS041pQihByM/4vjNWI1KKRs/VrxqqgGZNawKke48RHDt5EwuXnqVhW84gGzkfB6
	i1LyrvE1zGW828iDABn9M
X-Received: by 2002:a05:690e:13c6:b0:67b:fce3:45e8 with SMTP id
 956f58d0204a3-67df44e1036mr11903687d50.94.1796055614368; Mon, 30 Nov 2026
 08:20:14 -0800 (PST)
MIME-Version: 1.0
References: <20261125232959.3962552-1-khem.raj@oss.qualcomm.com> <8A28E216-E3BF-4BD5-8778-B6A9600D9FE6@arm.com>
In-Reply-To: <8A28E216-E3BF-4BD5-8778-B6A9600D9FE6@arm.com>
From: Khem Raj <raj.khem@gmail.com>
Date: Mon, 30 Nov 2026 08:20:02 -0800
X-Gm-Features: Aa3M54rWE5OYXcL8odAGKWb0kv9aNA0zzJdPYuryitNJMaFR4CCAxqONNKWaWxo
Message-ID: <CAMKF1spb-J-C7gmaVWRjX7fFZzN4e3aSY8U8gobr67fYzgfNow@mail.gmail.com>
Subject: Re: [OE-core] [PATCH] gettext: Use shared libunistring on musl
To: Ross Burton <Ross.Burton@arm.com>
Cc: Patches and discussions about the oe-core layer <openembedded-core@lists.openembedded.org>, 
	Khem Raj <khem.raj@oss.qualcomm.com>
Content-Type: multipart/alternative; boundary="000000000000e432d5066180c87b"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 16:20:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251627

--000000000000e432d5066180c87b
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026, 6:45=E2=80=AFAM Ross Burton <Ross.Burton@arm.com> wro=
te:

> On 25 Nov 2026, at 23:29, Khem Raj via openembedded-core <raj.khem=3D
> gmail.com@lists.openembedded.org> wrote:
> > Instead of patching gettext to define its own copy of the lock, which
> > upstream considers a configuration problem
> > (https://savannah.gnu.org/bugs/?62659), link against the shared
> > libunistring on musl, which exports the lock, and drop the patch.
>
> I don=E2=80=99t see any patch being dropped?
>
> First solution was patching gettext for musl which was superseded by this
> change instead. That line is bogus
> Ross

--000000000000e432d5066180c87b
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote gmail_quote_contai=
ner"><div dir=3D"ltr" class=3D"gmail_attr">On Mon, Nov 30, 2026, 6:45=E2=80=
=AFAM Ross Burton &lt;<a href=3D"mailto:Ross.Burton@arm.com">Ross.Burton@ar=
m.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"ma=
rgin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:=
1ex">On 25 Nov 2026, at 23:29, Khem Raj via openembedded-core &lt;raj.khem=
=3D<a href=3D"mailto:gmail.com@lists.openembedded.org" target=3D"_blank" re=
l=3D"noreferrer">gmail.com@lists.openembedded.org</a>&gt; wrote:<br>
&gt; Instead of patching gettext to define its own copy of the lock, which<=
br>
&gt; upstream considers a configuration problem<br>
&gt; (<a href=3D"https://savannah.gnu.org/bugs/?62659" rel=3D"noreferrer no=
referrer" target=3D"_blank">https://savannah.gnu.org/bugs/?62659</a>), link=
 against the shared<br>
&gt; libunistring on musl, which exports the lock, and drop the patch.<br>
<br>
I don=E2=80=99t see any patch being dropped?<br>
<br>First solution was patching gettext for musl which was superseded by th=
is change instead. That line is bogus<br>
Ross</blockquote></div></div></div>

--000000000000e432d5066180c87b--
