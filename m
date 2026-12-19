Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.22736.1797716779752819798
 for <openembedded-core@lists.openembedded.org>;
 Sat, 19 Dec 2026 13:46:20 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=NNYJ9vEF;
 spf=pass (domain: smile.fr, ip: 209.85.221.43, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso361115f8f.1
        for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 13:46:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797716778; x=1798321578; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hSaFCHgKQiIwn6i5mz1OPohgLuLgPwOIVyg32C/OgPU=;
        b=NNYJ9vEF4MFlP7vFyIfjfW0t/WpJE4gTGp2OjqXDqUnMIXuHyot0Cbh5vMn+DhSYN/
         FQEhJIUvo0IxWZf3MYtoCij9Tx0x7TPIUHJ3cjGsSu0R8CQyTSxSp3We6MaC4qCUQLFP
         MfbKVHiyyVEbMe7bH3qDZsPtw5JQCeQQOsvJGq/LyxIf6He97+sG+WcRanfHq6lgaDec
         8HZgtBIGNqbD5sMW5qdVeykVGm7HzdaFH3BrfnvdLy3rf2DydCOyDQfLq4/Jn0pN0Iyw
         tNNf4NBEJngg93T2w+A+egaxeWfHAvGq5vBQiDk9tjFREpBnF2I4iQwPIvdWPEAFNzIo
         Vk9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797716778; x=1798321578;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hSaFCHgKQiIwn6i5mz1OPohgLuLgPwOIVyg32C/OgPU=;
        b=T+yQ+4UXDxYlq38ATy/azmB+nqSetw6jDcHtPFzInu8/9Azps4iDSmIgU7mKIAVgMs
         k4twG1cOkRJFj+FaIT1V9VD0FZnKIioZLHejmQ65tapY6Fiee6/ZOqfMJNqN/1hxjRHp
         EshQ1SqR7kLQkfW33HkX8R5T+WTRMe9pmCyXlaqPto/DL8dJXA6oZGzUpx3WoKt2BFDw
         VvJuqVGgxOk6VpPbQ+WZj0NUFlmvJRKEz7YUqPerWTUk8TC9wJvzJsCgcvj6HSNlTX+3
         oZZtQim9KOt1NA2ra7KjybwFXubr+fkukAUBB85PWb5HLm2fjyKRS593LNZqHp2ugl5V
         nUnw==
X-Forwarded-Encrypted: i=1; AL+hErFs+ODg2nBv7NTsMSTil7uNYv9kzpku8Xb4dbp96ujaq8dZsn+jlCYDUoYa66RNdmnENSS8x/UKj9JCMjVN5StfEA==@lists.openembedded.org
X-Gm-Message-State: AB4q+uHSSgdKPCW3M4gBDhhBFUKpinQNq4y4VlLpnmiDv+9cU/IujQRu
	e/cStfp/EIXnOybjnez7jitp+YkBFFvO8PlrGQYVGAq1WjMxWhvcyxYjnxtoxVj30ciVMH9gHcw
	mRPgxU4g=
X-Gm-Gg: AZFdTZe6fSTZAevfbgFSRumXyh9exws4N95YP8ed1nU3Un/CIKWLZETfDxYmYiF5979
	5zBv0F+2E3sImazvixT4mTu/sOoILrH1odVgImJlV0879QC06d4Bbikv+TBNlmnIINCOcATkTxV
	msKsKVqMZu+G8a2wQp9MeiB6UG1ZZ0T2o42EODRDozv2bnF3jg24nhZREI0wCBq8Q/SXQi+GNEu
	QJ1qNgMNyv2nWkIftewg0u/AMXjGzK84hxx0enL8q42hoeVbUODYnNHnRInRQ6Ux+C01O4qDqDG
	RuiEpEg5kBoyM7ogk7Nu+PX/HnE3Zb0QdpaOfKIQ4bVmAifiUducRvN+K/iA8S2M+3FiUJsFkuR
	UW9lkWGd+1Jky227d+V7ix6TbBYOZjfQcYkDm+DFFY9RAhJKofLqrukEdJy6TcIzfkzbf8Hxxi9
	fwKcUaoDK8POe7L1jE/CzG8gQBwitauka+MDQwOdqkVrN2UKONwS5C+IiSmnFZdt9OaDY46ZGbX
	L9UCW9Dv+k0LAZf/xNLh/SfQqtORpzeegVxkmSoCb0yXo07MyWn8fYvDX17ECIYXoLkGPWeSQVk
	86R3IfOj56MtjjBmTjy43CNgDBioxLCCtiNCqOtW4ZVFaaCMZNlefAVYwFJpfBRGDjI+IqO/Cb2
	z22URv0/z0Jxo9vxaVSfJ2q6TFCGcsFgeXmQZC955R7YHRrLxLzwaZHAhQ+s=
X-Received: by 2002:a5d:5847:0:b0:4ef:9836:2790 with SMTP id ffacd0b85a97d-4ef98362b13mr697191f8f.35.1797716778059;
        Sat, 19 Dec 2026 13:46:18 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1ccee78sm6116777f8f.48.2026.12.19.13.46.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 13:46:17 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sat, 19 Dec 2026 22:46:16 +0100
Message-Id: <DNP1EU08KX7P.1U5TTQRAG8SG@smile.fr>
Subject: Re: [OE-core] [blacksail][PATCH 0/8] busybox: fix 8 CVEs
From: "Yoann Congal" <yoann.congal@smile.fr>
To: <daniel.turull@ericsson.com>, <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261210-busybox-cves-v1-0-ad6613d300d8@ericsson.com>
In-Reply-To: <20261210-busybox-cves-v1-0-ad6613d300d8@ericsson.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 21:46:23 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253408

On Thu Dec 10, 2026 at 3:14 PM CET, Daniel Turull via openembedded-core wro=
te:
> Backport CVE fixes for busybox to blacksail:
>
>   busybox: fix CVE-2026-88830
>   busybox: fix CVE-2026-88832
>   busybox: fix CVE-2026-88839
>   busybox: fix CVE-2026-108119
>   busybox: fix CVE-2026-88831
>   busybox: fix CVE-2026-88840
>   busybox: fix CVE-2026-124742
>   busybox: fix CVE-2026-88834
>
> Information on where the fix was done in comming from Blackduck

Hello,

I think a few of these also impact master. Please send them to there so
I can review them on stables.

Also, I kind of need to check that the submitted patch is the right one
for the CVE and "Blackduck" is not public data. Any public & trusted
source info for the patch<->CVE link? (You could get NVD to update their
data with the patch link)

Regards,

>
> ---
> Daniel Turull (8):
>       busybox: fix CVE-2026-88830
>       busybox: fix CVE-2026-88832
>       busybox: fix CVE-2026-88839
>       busybox: fix CVE-2026-108119
>       busybox: fix CVE-2026-88831
>       busybox: fix CVE-2026-88840
>       busybox: fix CVE-2026-124742
>       busybox: fix CVE-2026-88834
>
>  .../busybox/busybox/CVE-2026-108119.patch          | 171 +++++++++++++++=
+++++
>  .../busybox/busybox/CVE-2026-124742.patch          | 172 +++++++++++++++=
++++++
>  .../busybox/busybox/CVE-2026-88830.patch           |  59 +++++++
>  .../busybox/busybox/CVE-2026-88831.patch           | 138 +++++++++++++++=
++
>  .../busybox/busybox/CVE-2026-88832.patch           |  52 +++++++
>  .../busybox/busybox/CVE-2026-88834.patch           |  56 +++++++
>  .../busybox/busybox/CVE-2026-88839.patch           |  34 ++++
>  .../busybox/busybox/CVE-2026-88840.patch           |  39 +++++
>  meta/recipes-core/busybox/busybox_1.38.0.bb        |   8 +
>  9 files changed, 729 insertions(+)
> ---
> base-commit: 0233fe4d405efeef80f8559bafd0c1f2a3b77010
> change-id: 20261209-busybox-cves-c4db988f2b2a
>
> Best regards,
> -- =20
> Daniel Turull <daniel.turull@ericsson.com>


--=20
Yoann Congal
Smile ECS

