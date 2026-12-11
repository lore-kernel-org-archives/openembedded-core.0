Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.15983.1797006982844070330
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 08:36:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=HaxjcgHR;
 spf=pass (domain: smile.fr, ip: 209.85.221.41, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a358881793so691553f8f.0
        for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 08:36:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797006981; x=1797611781; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T+EaZI/rBUPAHRIejACWkeOtdUgdww6ZYyOTHgKCkyU=;
        b=HaxjcgHRpS2r+AOAzXSVVJffAS9CaMZygRbiFay7u40SoO5tsKiNq867jQo3L4u6cr
         jbcSwpJjBo0qQ2MpFdYINJt02X+fw+wMWFGzeXBytcy/qhMYB6d3eI9B4iWVrs9ql80w
         YoiOhF9f/1QtjpQWxKHxAlxUBbFKbIgmjS5zPoMz9rAwz6Jc5FO3KBUluGs5Z332zUSU
         InWcni/RRiWqeoUPWYIeMJUY3/wggo3HDL93B505/BULEAGznbKUVwE1VVgOFVHRxPrJ
         ap/NJATTLJYYtEt0peGiTGkPQ48TvKvQMyyfnzQyIIPDlEm/cz7fgNg4IGUuqrBNJi/9
         xOBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006981; x=1797611781;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=T+EaZI/rBUPAHRIejACWkeOtdUgdww6ZYyOTHgKCkyU=;
        b=kMV29F20EmVvjdXP5Bjewhw7FyrLrK0/ySBvR6Rm3uyq30HrqRbh/kEHMxsJtmXrZN
         7IbIAAXkX+6TM7YVMQnnt7le3f21txhvsP3+kMERJuKnl/DMlSPY3ssGt3BFfQ3uZzad
         DpK94yVXE8wBO8+Q1Gsfx2f/W4lER/sygagaqga60VcLVPtj2Hu7KzbfQaaWyviaQdZt
         khC42oJlWDuRA6nUNtE7X+/zWYhrFScQkFPkW6D/Bh9O7IJAveoKiZxd2cSdBoipG/Bl
         MdaC08n20TqlYpLcUltOEqR8iLOj6AFyUVJjnJ64fulc7RcRkZASpFlK5+12ioSnzffJ
         ycCQ==
X-Forwarded-Encrypted: i=1; AL+hErGu+WN79Oba4th1G2qwTxl5qeskKaU5fbp5voC9MQPGCrHuTZmUrNTow/egJEfPLvDh2O0rKuY+3Vl1gtS8aYL5Hw==@lists.openembedded.org
X-Gm-Message-State: AB4q+uGxTnopseMKwQSAvy5zlxu4Njr+oWbJhTgsKfdvVmq3Zb+mJzIA
	gNFjtvwOz+yTHXIxXjV1f+r2ukknF722SPIWWJLxj+o90WFeB9FZYWgHvT6ZkRISVb4=
X-Gm-Gg: AZFdTZeVrVzcERY3CDe+jM7AfCy6j+jEfS0cvTn/P1Zfmj9JeAFxwJuf95j03wYL8WO
	k9oWOQZR3HB9sv1h6GpSu8h1vKnJ8+ptoLrxJzUDvaMEWvb+3VmzrJboN+J/qLbouqA0EwVrNlH
	IR4HMkvXdNElOdqF/aXqI6S2ZGauAJ6R6aH3BDm0ZBnFIHrqKodFJX06iE2CpEWcDaiYDkxzb24
	4LviLUP0+WSEzXvpzYu2rigaI2nBNy+raVRco+7qtDnj0NSEBH7fTyc4ttY2FKyqOisU+F/wcYg
	TvtG6b6f5R16gBLxrnbpx/47xSfbdvzsyLCGfdnSKHY1yQTCkFV0jIJlIcWk67UVxUgHAfknqGu
	AyNaNwQ0Acj/AQE2v3FrAy5l1sqq7FLR9csIsDFs6yWaciU/dy8gkbuSXJtgLgc0oala8h1Y+ZG
	LvVGF00R41ih6cl1ToUpGHUksq8yt53OcXdzGZSw9cNKSr5q+yo5P+bLfJGndsWTXYr3p0q5EDm
	G6c5GuoAnp9aLD/ymDR0Ko5pDpM/OjMLNPN425qcmnXebYuR7z1Kf+4lEHIKdY/AR/56+M9ZTgW
	G3lkOv9JitUL82eYxgoXm2FmYtEJql1Y7CzyCJ9KMB83nEu672JukJgu3tLFmjJekw447QJ9EFP
	Q/zq1jFOL4pv30+3qBh4K0GnkJj55FSBrouFlhA==
X-Received: by 2002:a05:6000:4311:b0:4ce:4963:cbd8 with SMTP id ffacd0b85a97d-4e33add29bemr5546635f8f.1.1797006981319;
        Fri, 11 Dec 2026 08:36:21 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm6947386f8f.49.2026.12.11.08.36.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 08:36:21 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 17:36:20 +0100
Message-Id: <DNI1T65NKH5J.3DFBWW20PCDX8@smile.fr>
Subject: Re: [OE-core][wrynose][PATCH] ruby: upgrade 4.0.5 -> 4.0.9
From: "Yoann Congal" <yoann.congal@smile.fr>
To: <deeratho@cisco.com>, <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261111110251.3301210-1-deeratho@cisco.com>
In-Reply-To: <20261111110251.3301210-1-deeratho@cisco.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 16:36:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252670

On Wed Nov 11, 2026 at 12:02 PM CET, Deepak Rathore via openembedded-core w=
rote:
> From: Deepak Rathore <deeratho@cisco.com>
>
> Release notes:
> * https://www.ruby-lang.org/en/news/2026/07/14/ruby-4-0-6-released/
> * This is a routine update that includes bugfixes.
> * https://www.ruby-lang.org/en/news/2026/09/15/ruby-4-0-7-released/
> * This is a routine update that includes bugfixes.
> * https://www.ruby-lang.org/en/news/2026/10/22/ruby-4-0-8-released/
> * This release includes the regexp fix for CVE-2026-97229.
> * https://www.ruby-lang.org/en/news/2026/10/23/ruby-4-0-9-released/
> * This release includes a fix for a regexp compilation bug related to
>   CVE-2026-110264.
>
> Signed-off-by: Deepak Rathore <deeratho@cisco.com>
> ---
>  .../0001-Don-t-save-the-original-name-and-timestamp.patch   | 2 +-
>  .../0001-extmk-fix-cross-compilation-of-external-gems.patch | 2 +-
>  ...-vm_dump.c-Define-REG_S1-and-REG_S2-for-musl-riscv.patch | 4 ++--
>  .../ruby/0002-Obey-LDFLAGS-for-the-link-of-libruby.patch    | 2 +-
>  .../ruby/0003-rdoc-build-reproducible-documentation.patch   | 2 +-
>  ...b-mkmf.rb-sort-list-of-object-files-in-generated-M.patch | 2 +-
>  ...Mark-Gemspec-reproducible-change-fixing-784225-too.patch | 6 +++---
>  .../ruby/ruby/0006-Make-gemspecs-reproducible.patch         | 2 +-
>  ...0007-Skip-test_rm_r_no_permissions-test-under-root.patch | 2 +-
>  meta/recipes-devtools/ruby/{ruby_4.0.5.bb =3D> ruby_4.0.9.bb} | 2 +-
>  10 files changed, 13 insertions(+), 13 deletions(-)
>  rename meta/recipes-devtools/ruby/{ruby_4.0.5.bb =3D> ruby_4.0.9.bb} (98=
%)

Hello,

I received this upgrade twice and I'll keep Peter's from [0]. I prefer
to have clear, split cherry-pick when possible.

[0]: https://lore.kernel.org/all/20261115213944.1653468-7-peter.marko@sieme=
ns.com/T/#u

Thanks!
--=20
Yoann Congal
Smile ECS

