Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.76544.1797953022803176783
 for <openembedded-core@lists.openembedded.org>;
 Tue, 22 Dec 2026 07:23:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=faZ4XDPE;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.44, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so7867795e9.0
        for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 07:23:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797953021; x=1798557821; darn=lists.openembedded.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+qZURYM5aXrgaAaC0UT2FaHDk5TwNzYFBo5fnKNSsr8=;
        b=faZ4XDPEa1JNjvnjslWdpE4DT6v8Re303cDIuJA9zzpjsx8fBGNcAV8+Co0xqsGRJM
         PKU6ntx0ynyE+Jxw3TfzL7LuYr5G8nMy3AlbNrgQtHXc/kbpKsLNk5MQ4NKocBCalKOp
         ZO4MV96SHUMcmju6YhgrlwF5U3uQ3iN/vJQAQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797953021; x=1798557821;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+qZURYM5aXrgaAaC0UT2FaHDk5TwNzYFBo5fnKNSsr8=;
        b=XJnVK/DnJBm7XgAHUG9fNpi4cTcDnKrd+47+WnLDZbrGIL8riZhX7CHKeG24Q+hA4h
         SulqIkvrGgQCqxONygHynwDyUj9twXi9NpaFSyeTAmW1FqkkuYRBj1K/HyxWQSEg29ZK
         cGDlYULEB34oID4eHvGdREYdXX25uGNeKQDVKGhWbZfn8MgzkRENmzR1B0qTnm0/uBe8
         Hi4HQCOODC1tggaCE6lLtE5q3b4GG6jwp1n9oMVCTl5reIyrwDL3inbFRp3pa7T4nx3J
         iaXmBfQU5VabvERxeZF3pZ0LLXpfHyFPN3e/ET36Agms8VD0IqRf03c8IK/62ioZyidQ
         +TkQ==
X-Forwarded-Encrypted: i=1; AL+hErFTq5mtL4KFt+9x7H1VDd5ZbmZg/DBVBtt0P7bVikKh9JT07HoAIfmIbNL7DE6DsBjSLpaLUmvfuvn2XwxM76dkYA==@lists.openembedded.org
X-Gm-Message-State: AB4q+uFSbVnCIm6Iu5AABhg5i8k+U/VET6+BouZ3d9JltVCeMem0zroc
	O6KW5WXZQvBfVBZtCGqY7PsTWUjIz3ppS93HrNzY8P5Kh7xzyowUE4l5+pmQ0AUCHOk=
X-Gm-Gg: AZFdTZdMqXvWejmVrtEqCdJgesqudEmM4IgU9ceoPjfDJPiVopfw8tWYg1DbRygg9ie
	87JucPhMDStsk0kBQ7gVsdVXmbMqO+6+wW1OzHJNgNprJgVqmENZ5E7XF63mL3jkO5fIfvbfSM0
	7cdiID+LepCB7K3UEpRxA78hN8vA6fO1dDk16a9nEidz+EN+4bp01e7uNVRuY2PbRnAQEsJL5+U
	1ncwmK4vkwy9WhHYqzHGKL6HefDfMl56E6kd1AHk2tJM7Lrn2hAU6ehQ7+DXmk8ZdM9IUzbj3BF
	NNUrFwvkMeue8lVmGgqRMrgCd6qxPDXsJpUisCnTVibOR6vAlmClNw8aP87AedbqzNdVs9DOFj9
	8y8jLPEIEE8Mgp/mrGQVabiQuKANqMkki4LhrYKqjGUVu5MCOo1ezlHezqpjwiwoblf+PG1xcOw
	OLDAsjkaj6u8fsl+NLw4y+Nt/6svRx2KJ77jyIvtObhAxyERh5xYHZoyef3h7NRlhNYsjMsj6U2
	Kzm4RPqoa7c6pcBHUAeqe8mA+fLiU7FuWKZqqReupSZr9aNvVHNktkaYGtazthTFtpIWxDK0Dgg
	79WmDdx3TGiFENqzPLIUXu/c4B1dp3GsT3x/s3a0kjndDLDqd9MFvUUdNvzBoQQmU4J+N/tlUuc
	LsU0EuAONzf0EgmyaMsqXhVPGoOIxZHGQdZ+ijho=
X-Received: by 2002:a05:600c:c107:b0:4bd:828c:2304 with SMTP id 5b1f17b1804b1-4bdcf85bd45mr40423785e9.1.1797953021060;
        Tue, 22 Dec 2026 07:23:41 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from ?IPv6:2001:8b0:aba:5f3c:5cab:2b3d:778d:ce18? ([2001:8b0:aba:5f3c:5cab:2b3d:778d:ce18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm102300315e9.1.2026.12.22.07.23.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:23:40 -0800 (PST)
Message-ID: <b92668fa46bb5f7d4b39857972904a58c381ba14.camel@linuxfoundation.org>
Subject: Re: [OE-core] [PATCH v2 3/3] llvm-project-source.inc: Record
 ORIG_TARGET_VENDOR
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: michalwsieron@gmail.com, openembedded-core@lists.openembedded.org
Cc: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Date: Tue, 22 Dec 2026 15:23:39 +0000
In-Reply-To: <20261216-allarch-case-v2-3-3f66fbbf79d9@nokia.com>
References: <20261216-allarch-case-v2-0-3f66fbbf79d9@nokia.com>
	 <20261216-allarch-case-v2-3-3f66fbbf79d9@nokia.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-10build1 
MIME-Version: 1.0
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 15:23:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253566

On Wed, 2026-12-16 at 09:42 +0100, Michal Sieron via openembedded-core wrot=
e:
> After clearing TARGET_VENDOR in oe.utils.make_arch_independent,
> multiconfig libcxx build started failing.
>=20
> Turns out llvm-project-source (an allarch recipe) wasn't generating
> enough vendor/triple cases in do_preconfigure, because of the cleared
> TARGET_VENDOR.
>=20
> Recording ORIG_TARGET_VENDOR, preserves CLANG_EXTRA_OE_VENDORS content,
> which fixes the build.
> ---
> =C2=A0meta/recipes-devtools/clang/llvm-project-source.inc | 4 +++-
> =C2=A01 file changed, 3 insertions(+), 1 deletion(-)
>=20
> diff --git a/meta/recipes-devtools/clang/llvm-project-source.inc b/meta/r=
ecipes-devtools/clang/llvm-project-source.inc
> index 370fbc493d..a922956478 100644
> --- a/meta/recipes-devtools/clang/llvm-project-source.inc
> +++ b/meta/recipes-devtools/clang/llvm-project-source.inc
> @@ -21,9 +21,11 @@ PACKAGE_ARCH =3D "all"
> =C2=A0
> =C2=A0B =3D "${WORKDIR}/build"
> =C2=A0
> +# record original vendor before it gets cleared by oe.utils.make_arch_in=
dependent()
> +ORIG_TARGET_VENDOR :=3D "${TARGET_VENDOR}"
> =C2=A0# space separated list of additional distro vendor values we want t=
o support e.g.
> =C2=A0# "yoe webos" or "-yoe -webos" '-' is optional
> -CLANG_EXTRA_OE_VENDORS ?=3D "${TARGET_VENDOR} ${SDK_VENDOR}"
> +CLANG_EXTRA_OE_VENDORS ?=3D "${ORIG_TARGET_VENDOR} ${SDK_VENDOR}"
> =C2=A0# Extra OE DISTRO that want to support as build host. space separat=
ed list of additional distro.
> =C2=A0# ":" separated the ID in "/etc/os-release" and the triple for find=
ing gcc on this OE DISTRO.
> =C2=A0# eg: "poky:poky wrlinux:wrs"

The trouble is you can't zero it as in the previous patch *and* use the
value in an allarch recipe like here. We can do one, or the other but
not both :/

I don't doubt the issue and having a test case helps a lot, we need to
work out a different solution though...

Cheers,

Richard
