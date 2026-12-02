Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.34824.1796215998983202970
 for <openembedded-core@lists.openembedded.org>;
 Wed, 02 Dec 2026 04:53:19 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=ay3mdd7W;
 spf=pass (domain: smile.fr, ip: 209.85.128.50, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-49d05d51553so89089405e9.2
        for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 04:53:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796215997; x=1796820797; darn=lists.openembedded.org;
        h=in-reply-to:references:from:subject:to:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=84HfWOYM6JVEl7WnasS7XH0/G24GN2FYGHuCEh8MTL4=;
        b=ay3mdd7WYBKrq8HVMmjy8OHOoU+trIjFZv6lGJ1Xdb2EjlkJJUUnXmqxComIuNArQA
         St3KnlT07WkNhD1sSgL0RlU2S3yZUsloskGymUBTvTeiRsiu2UZsFexPCnh6efdSKJdH
         knkGX+SuV43ESv2p60jeX1JyY2OVvHX+yhLViCQvjUPhzHjvZvuqh97rbw+jEtYA0vYJ
         fFFWUacIE27/QqU2Z9FGDfXQXoy6VOX3PsTaaWVKHstBwm2kyLZPVpoc5DPFwbjsj8mw
         gsZk90RnZmdQLzkNZtBn2M3ubBnklOja+GANi8hUrCkWCyXJPGLGp+stfSFWuvqqctdY
         4Gsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796215997; x=1796820797;
        h=in-reply-to:references:from:subject:to:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=84HfWOYM6JVEl7WnasS7XH0/G24GN2FYGHuCEh8MTL4=;
        b=LodEnBKrX7uFKR8Uis4uc0MODIDjhx2lrTvKBWh3pLc+w3nSb0Jpn3BrTzLLDZY6Cd
         QzqzGhO1gGKUxna4/x0BJaXvrhdSEK/axE6Ykt57YGKZCXYjTDDz2tAxKZqCI/5JSm5X
         v8pSVn9oaX7kUBwRucAy4h+LZcmeZ5kbTaj9RgZvk+kA1KWQa0C+9I7NHv4Xm25nlYp/
         wkY9dWAMXauBa/icABqtk79FRlwlhp8nFmQuz/9eRy5nS9fGIxxhPpRto6H5lZOvkMym
         3Ts9wnmKHWPTs2DQMhePh2kTvkz4WVD4Ca+ldIQSvKNql++RBl7zqfi1XEgvQA43SOrd
         prGA==
X-Forwarded-Encrypted: i=1; AL+hErFsR2z1TzdgdY5LcPlzJ9D0u21vJe21p+GXNCF8wETzh7MBlwVMnj6Q2NE3HWPZNJm00Qkn9inRQq57VlGUri54NQ==@lists.openembedded.org
X-Gm-Message-State: APuU4Z+yBORC5eOBPsw9v5K7qFraWHTTLVvLJrdpYGeCBpLQ2IWgKnc5
	e+FmUI7D9N8vOGJhd9q6tnurr8ygBU/15+s670wUceM5g+omyuv9TM6O1A5hokgmDfg=
X-Gm-Gg: AZFdTZeKeI7woQeAo9MK1cg7/psVHoiCCDpqCeQ1MkKDrN3Bz28sX94mHDv+FvEQDxG
	tzJrUAPn2YjYdmAIoZjrGT4/bv4NLfgtn4nTc6cZnCIZRamQYPEEY87GNITGytVaTvHXwgSxLYP
	zHsI6dJrk2mQCi/zLOyL3n9W2I0lSnKIr5lDrw1sdjaka8Fajueqges8qDKN/3cDsijUMkMr3H+
	SqqxlocI58+c56GSo+dJopXyWERWi56qgp72xyfQ47mMYbmLuJlH/l5JFXT/MHv16qp0jfo6Hnk
	sir5YQOniOEz8Y5gRmordFt8iqbYY3rfe9fipUWfoeuRjubNQmm9W10K/xwLYKVvwJwGTIH+dZV
	pm4uGGNFaMVCodCZhyGCx70wBU/7EFPMAN3Y6/7ZhLnlr6tTGV29tkzAns8Sjt5VveneaXI/eII
	XvI4vsxtaCGAsJgQ/mzNCf2tBttPP6QZC9bbf/TlXfIrK9l5X8yaTLxEeR7tLyIhZ8MsiMqIHRx
	wZg+aBfA1t+sGeohqA4HqNiEBWKc97NvGh8vBi5BDtK2Kk0thJcEcWm5UoXnZliE2/5SK0xKvf4
	bDeR7CInka3/2LGUDK734naE9folySmULlv45TViovRpXdYMm4WeZC0wsACNYHjVr5QdM/Mrz0A
	y8b3BV1BZD/ME9CO7FA==
X-Received: by 2002:a05:600c:530f:b0:4bb:68b9:f615 with SMTP id 5b1f17b1804b1-4bb88810b22mr787751825e9.17.1796215997023;
        Wed, 02 Dec 2026 04:53:17 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00f9b2b638fc091846.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:f9b2:b638:fc09:1846])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b3a7sm1214219185e9.3.2026.12.02.04.53.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 04:53:16 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 13:53:16 +0100
Message-Id: <DNA9FH3ONJDV.3HW22GGBPLKM5@smile.fr>
To: "Yoann Congal" <yoann.congal@smile.fr>,
 <openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core][scarthgap 04/37] sqlite3: fix CVE-2026-119373
From: "Yoann Congal" <yoann.congal@smile.fr>
X-Mailer: aerc 0.20.0
References: <cover.1795798718.git.yoann.congal@smile.fr>
 <107ffa6bb98cbb394bb881f60ebafdffee797922.1795798718.git.yoann.congal@smile.fr>
In-Reply-To: <107ffa6bb98cbb394bb881f60ebafdffee797922.1795798718.git.yoann.congal@smile.fr>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 12:53:22 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251827

On Fri Nov 27, 2026 at 6:48 PM CET, Yoann Congal wrote:
> From: Jo=C3=A3o Marcos Costa (Schneider Electric) <joaomarcos.costa@bootl=
in.com>
>
> This vulnerability, marked as High [1], was fixed upstream [2] since
> 3.54.0.
>
> Backport the fix to sqlite v3.45.3.
>
> [1] https://nvd.nist.gov/vuln/detail/cve-2026-119373
> [2] https://github.com/sqlite/sqlite/commit/e1c9934f9f11a499029abb020ea71=
5a08970da80
>
> Signed-off-by: Jo=C3=A3o Marcos Costa (Schneider Electric) <joaomarcos.co=
sta@bootlin.com>
> Signed-off-by: Bastien Jauny <bastien.jauny@smile.fr>
> Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
> ---
>  .../sqlite/sqlite3/CVE-2026-119373.patch      | 48 +++++++++++++++++++
>  meta/recipes-support/sqlite/sqlite3_3.45.3.bb |  3 +-
>  2 files changed, 50 insertions(+), 1 deletion(-)
>  create mode 100644 meta/recipes-support/sqlite/sqlite3/CVE-2026-119373.p=
atch

For my own tracking, there was review on this patch:
https://lore.kernel.org/openembedded-core/PH0PR11MB7616D086D123CA668099DA27=
D3422@PH0PR11MB7616.namprd11.prod.outlook.com/#t
and a new version sent here:
https://lore.kernel.org/openembedded-core/20261201135422.739530-2-joaomarco=
s.costa@bootlin.com/
--=20
Yoann Congal
Smile ECS

