Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1163.1796667114639358910
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 10:11:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=dZEzowqL;
 spf=pass (domain: smile.fr, ip: 209.85.221.43, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so3084829f8f.1
        for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 10:11:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796667113; x=1797271913; darn=lists.openembedded.org;
        h=in-reply-to:references:to:cc:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yg5Mul5sES9z7qnR6oQlQ92fGo5B3yelkj71j9Y0zmU=;
        b=dZEzowqLVWBlfOLaQIC55oj0io3aqpm4GtclVjXbJIpnt5cx+eKCAHg32mvRa91uS9
         btz6TMiRsu6zTAYvO+Qy2p4hmpOeUaxNKYrSCpVtpzqTpLQ6NlU7MpefgdKGZ/Zsr1Z/
         KbPjnnwb/iy/+iD+XYJpIRLm1NQRlJFNnbnDlpXWw8alfm39Fz7zVuBR/+91zl4kb4/S
         qy/cSQ46QBpFVG9fwuXdZr5cUcirVW2sG6vF8P+JnkCptov1zjRz8wB2MH4JEoyu2p5r
         +hVZvcC1pkzTJASVScZDRiX0Rgsre8EdeT4uiSU7mU0QSwKoJvtFcChdej8HL/U1Rw7u
         /pTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667113; x=1797271913;
        h=in-reply-to:references:to:cc:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yg5Mul5sES9z7qnR6oQlQ92fGo5B3yelkj71j9Y0zmU=;
        b=BQGbqQcYd/Sie67aVdCoo7qEhrkwRUAcJ97Miw0svhHhWRoZB3CqDCJlB5TSI3eK0K
         3YkqGJb6eczr8ioHplcJVGb07Cj8Q0kFpu+5RHGz12pVIDfrS30ccFCcTWGVs++mP1fl
         /5qIdwhQIsC0ZoPH7GqPBp3zyePgVGNY/8sbO2C7TlF+efgan0uKAx8uvmBePKU0zd3H
         wYjgx4531/Axs93L6TkYmOyc3Jftp803BRPxPoVFr6RBvbl/hTTroqJ12Lpa6deg/8e5
         CE8nY4zHqMA+824WcipXIaSnf4HA6oJNsehimFtoEZzjksDy2Z54BFsVZ3CHqKjWZWJi
         q1/w==
X-Forwarded-Encrypted: i=1; AL+hErGiom7l7P6evl/YZWhLVAHrcOdZ4G3Fmx7uS1mRw+NozySS/nfsBRtqCQ/U0WMxVTheQe21aZSHat82WopPndMSfw==@lists.openembedded.org
X-Gm-Message-State: AB4q+uHl+AsrGwSritQxr8tUyQm5KIRhD2FjJw/0eUl5Q5zmdAXq7REh
	x8kOhH4sgjNkOHWew2HNGnNoqsc14/Hak4lDHIKl1NHO8hwujqwC5V+hWT4eLANdojw=
X-Gm-Gg: AZFdTZcYv80poam+RwROeZ+S0oV5EBCMCMRwW4/oWi6BEYEZ4HLMH8YWTEEoyceP1nW
	hVd9ZK/q9flOnPhzG2/oe3FhvqCZ4zPmxcd7QteD1h7x0s3II3fJx1s8wVSjh8Qq52j65P7hRzX
	muqMQYu9I9bejr7qURLVXBagr+OHdArkXyTVko6Wwm7h5Ynm2f8hII+A1UNaPAHXDlNORltZU6p
	upnvBrJ5iCPfGh+o+PcXi5UiTT1yAXm0c1Jyf/1tOj0lArE2RsVVCnj1VMdbhWnWhPxSV4RgcR8
	wUc/Sm24sxFi3IEwFCZx1/6D44P0ErukPKvspO7rcztugrFC6uKpKuDRLn8sgjFHZlH+PNbDVrD
	V2C66/+Wl2bAxoYnGebsXphEb7cseOAI5s/s81eVuCj6fyIzfYMM6m3AN2PqgXY396fWkBvks//
	eqkKgey9iXDMpGqtC5c5HYFmsfRt7UXnGYVXYbHIgdMbtSqjWEiadskBo0wqGohxOYrMw3SDwXL
	TYwLpQCzveAG+OzA0fPoCtyr3z/d5DJYjEl1vUoNo2dOHlx9tLGYkcCsXyPwBxY1Rj16Gp4ieID
	aG0ZBWNfoBPqEuhX1wpRT3OBwUoZPNyP2IKG3VuBsc0I4ElthLym98qdl99jbbQcRi1qgI0bjhe
	Q5A6zn8nMf2ntDUSC
X-Received: by 2002:adf:fe0e:0:b0:4cb:3ddc:7742 with SMTP id ffacd0b85a97d-4d1ec53ffb2mr17840562f8f.54.1796667112956;
        Mon, 07 Dec 2026 10:11:52 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737dac8esm25733016f8f.33.2026.12.07.10.11.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:11:52 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 19:11:51 +0100
Message-Id: <DNEPC4R8UB22.24CGKM7XNPFFT@smile.fr>
Subject: Re: [OE-core] [blacksail][PATCH 1/4] toolchain-scripts: drop unused
 OECORE_TARGET_SYSROOT environment-setup.d sourcing
From: "Yoann Congal" <yoann.congal@smile.fr>
Cc: <Sundeep.Kokkonda@windriver.com>
To: <Harish.Sadineni@windriver.com>,
 <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261116083604.1926029-1-Harish.Sadineni@windriver.com>
In-Reply-To: <20261116083604.1926029-1-Harish.Sadineni@windriver.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 18:12:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252219

On Mon Nov 16, 2026 at 9:36 AM CET, Harish via openembedded-core Sadineni w=
rote:
> From: Harish Sadineni <Harish.Sadineni@windriver.com>
>
> Fixes [YOCTO #15061]
>
> The generated SDK/tree environment scripts source *.sh fragments from
> $OECORE_TARGET_SYSROOT/environment-setup.d. This target-sysroot handling
> was added in 2d9466734f0c ("toolchain-scripts: Add mechanism to add
> environment setup scripts") back in 2014, but nothing in oe-core (or the
> other core layers) has ever installed a fragment into the target
> sysroot's environment-setup.d. Every environment-setup.d producer
> (openssl, rpm, git, curl, file, babeltrace2, python3-requests, cmake,
> rust, cargo, rust-cross-canadian, ...) installs into the native sysroot
> (SDKPATHNATIVE / native base_prefix), i.e. everything is nativesdk based.
>
> The target-sysroot loop is therefore dead code that only adds confusion
> about where environment fragments are expected to live. Remove it.
>
> Suggested-by: Richard Purdie <richard.purdie@linuxfoundation.org>
> Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
> Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
> Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
> (cherry picked from commit eff3abdbd84993d2fb100a52159835e98e176f59)
> ---
>  meta/classes-recipe/toolchain-scripts.bbclass | 5 -----
>  1 file changed, 5 deletions(-)
>
> diff --git a/meta/classes-recipe/toolchain-scripts.bbclass b/meta/classes=
-recipe/toolchain-scripts.bbclass
> index e971b9a270..8bfcde55b5 100644
> --- a/meta/classes-recipe/toolchain-scripts.bbclass
> +++ b/meta/classes-recipe/toolchain-scripts.bbclass
> @@ -164,11 +164,6 @@ toolchain_shared_env_script () {
>      cat >> $script <<EOF
> =20
>  # Append environment subscripts
> -if [ -d "\$OECORE_TARGET_SYSROOT/environment-setup.d" ]; then
> -    for envfile in \$OECORE_TARGET_SYSROOT/environment-setup.d/*.sh; do
> -	    . \$envfile
> -    done
> -fi
>  if [ -d "\$OECORE_NATIVE_SYSROOT/environment-setup.d" ]; then
>      for envfile in \$OECORE_NATIVE_SYSROOT/environment-setup.d/*.sh; do
>  	    . \$envfile

Hello,

Are you sure that no downstream user can use this feature to configure
their SDK?

Also, removal of unused feature is a cleanup that is prohibited by
stable policy. From your commit message, it looks like this removal does
not fix any problem/bug.

Is this needed for the remainder of the series? Depending on what you
think about the above 2 issues, you might resend this without this 1/4.

Thanks!
--=20
Yoann Congal
Smile ECS

