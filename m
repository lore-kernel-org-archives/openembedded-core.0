Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9293.1798028041973335594
 for <openembedded-core@lists.openembedded.org>;
 Wed, 23 Dec 2026 04:14:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=HSs7Dd9o;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.50, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4eeeb4fbd5aso1088496f8f.0
        for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 04:14:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1798028040; x=1798632840; darn=lists.openembedded.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:to:from:subject:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=N+M7qQgdw4Ou60Y8105PZHO7kbJKVjrUhHUOYmHZK14=;
        b=HSs7Dd9oGavoEafUF7cfQ8hZ8do4Xq5KISyYD1fiAfbcdi6kmOD4GNbcu4SsnaAyZV
         0AlnQFsAquMTvSzV1RvQziMijOpAITtHz6GDsUpxDutvEA5uMYfwcrNxCIQhxWqtJlcN
         rSo8FhV+frbU1bDJdZMD32Epsabj94xjTJqjQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028040; x=1798632840;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N+M7qQgdw4Ou60Y8105PZHO7kbJKVjrUhHUOYmHZK14=;
        b=Ax22Ej/uRoXygormdmCG4HypaWgmnsnjIrz/Jquzzrg5/QD8UKtkFXjVDZNTUdsgSn
         1ZPBQnXsC9+ldi9AGrTiqk9NFuQGivyHjv44WNxMIkooz+VUjXav9gk4P7talKhAA/07
         kUjHFU164RT8R/c727+ocr5C8hmFxe8eUtQ78DG0e8sdeBswzWXjC0gBg4srcIV7c+3U
         VdwMarTnXHHCCXw8yyzdPQ0Uo7UbGkP5kGSCgnaiz9PRtDDTbbTGX6D88HPUwu8f3j92
         yPbJqvseqKAHp8z/LTbW5jPk8ScTckzp7x5RCIYnbTBW5YQvMbnKkxuJWTy6VHxcm1mf
         mZ1Q==
X-Forwarded-Encrypted: i=1; AL+hErEk1r1bKoCR6haH1KJIISdxCiGFutlAWNyappgSKhjgmOl0PV3GOdnpVyfv936oqWTKVe11bTA4yERNY8jU9hNsuQ==@lists.openembedded.org
X-Gm-Message-State: AB4q+uGo8dAPkR4hEeho7e1QBaFdfD+j5YKZvVUuR8d+PKFPbySvSM92
	XLw1LWaf9STo/RSFzcfFQuQaMwOGSVXLY68MtEy3nYA6BQ1kUjYkfP0NIIvz6r8VN9Q=
X-Gm-Gg: AZFdTZfOthsp8FZPTOYVvUxkTXS6T663hbDfyjTx9NRti8rcRWf2TPDWthyjSH8EBbb
	WoSlRN+xuddAhd5k3bgV0Y94S5SF1i+HcXbCAAxxgiKqvzEzmTEBpq3H+ljAMLiZKMfIHSH+fxt
	teXyUWX5OffkXNUmqK5shuOyR4niPoc+7hufpr72lA5pQbPtRUHVIvZ+SFpkrGIkzHMH3I12gFx
	3Bng6GSstAXobbyxMy2zGAqKu6hF1eUruQQTf1cfZ20TSri8x8FkfPEI+Yfy7lQ9WXy8p0j5K3L
	/4i9HZ/wKGlMijj0N9/1cts95EHR70fc4Ba0lpm8Scl5ZDI2jM3kFK5VtlzTGGJjIYXSWl7Z3qB
	GU4IG7d4TjxFm60MgLjWsNNHy+F4FqwljLDLdELMHHfgnicYBPo94/Gdb7o+CPZEJ8HpEJO/wuL
	nChhwPsP0NCqdaRKj6gJAuddGMj2RmNH/K0MPBNt2zTwbxmx+hStRO3YHVZCXEam0U5PDYUlTbl
	7pfj9badWaKD7j9wq/k9AawavFvrDRzaWZnAaSDe1U2Xw3QxevfhxiDN5MXQKwHytRI8BcJFO2s
	4fy4/feUrAbUmKcApInJoZqNPv8i61E0LmioKfbdGlB4frj8C7lBwieRCGPmDSX4b+ndNyQGiqc
	XQ7yNfTeqRK9+5aEKqUj1Ldl7Z+K16fk7mHXd0jcw
X-Received: by 2002:a05:6000:1a85:b0:4f1:496d:795b with SMTP id ffacd0b85a97d-4f1496d7ab7mr1431955f8f.20.1798028040141;
        Wed, 23 Dec 2026 04:14:00 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from ?IPv6:2001:8b0:aba:5f3c:73a1:885c:d4f0:8166? ([2001:8b0:aba:5f3c:73a1:885c:d4f0:8166])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff9fd21dasm13117661f8f.47.2026.12.23.04.13.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:13:59 -0800 (PST)
Message-ID: <6abbdb5e25d94f3b224561c85538fbbfa0e18fce.camel@linuxfoundation.org>
Subject: Re: [OE-core] [PATCH RESEND RFC] bitbake.conf: Make serial
 do_compile part of the task hash
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: thomas@roosesweb.de, openembedded-core@lists.openembedded.org
Date: Wed, 23 Dec 2026 12:13:58 +0000
In-Reply-To: <20261223-b4-serial-compile-hash-v1-1-994cc856d0ee@roosesweb.de>
References: <20261223-b4-serial-compile-hash-v1-1-994cc856d0ee@roosesweb.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-10build1 
MIME-Version: 1.0
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 12:14:10 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253596

On Wed, 2026-12-23 at 02:30 +0100, Thomas Roos via B4 Relay via openembedde=
d-core wrote:
> From: Thomas Roos <thomas@roosesweb.de>
>=20
> PARALLEL_MAKE is excluded from the task hashes, so that machines with a
> different number of cores can share sstate. This also hides a recipe
> being switched to PARALLEL_MAKE =3D "", which is the usual workaround for
> races in a parallel build. The hash stays the same and an object from
> the earlier parallel build is reused, even if that build was affected
> by the race.
>=20
> For example, after building python3-cython-native 3.3.1 in parallel and
> then adding PARALLEL_MAKE =3D "" to the recipe, a build with an empty
> TMPDIR takes everything from sstate and does not run do_compile.
>=20
> Add a marker to the do_compile dependencies if PARALLEL_MAKE is empty.
> The number of jobs still does not matter, and "-j 1" is treated like
> any other number of jobs.
>=20
> This changes the hashes of the recipes which set PARALLEL_MAKE =3D "" and
> of everything depending on them, for "bitbake world" in nodistro that is
> do_compile of 181 out of 1085 recipes. Builds with an empty PARALLEL_MAKE
> in local.conf no longer share sstate with parallel builds. Only
> do_compile is covered.
>=20
> Add a selftest for this.
>=20
> AI-Generated: Claude Code, Claude Opus 5.6
> Signed-off-by: Thomas Roos <thomas@roosesweb.de>
> Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>
> ---
> =C2=A0meta/conf/bitbake.conf=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0 |=C2=A0 5 +++++
> =C2=A0meta/lib/oeqa/selftest/cases/sstatetests.py | 29 ++++++++++++++++++=
+++++++++++
> =C2=A02 files changed, 34 insertions(+)
>=20
> diff --git a/meta/conf/bitbake.conf b/meta/conf/bitbake.conf
> index c46e97247c..5196dfe4ec 100644
> --- a/meta/conf/bitbake.conf
> +++ b/meta/conf/bitbake.conf
> @@ -850,6 +850,11 @@ BB_NUMBER_THREADS ?=3D "${@oe.utils.cpu_count()}"
> =C2=A0
> =C2=A0# Default to setting automatically based on cpu count
> =C2=A0PARALLEL_MAKE ?=3D "-j ${@oe.utils.cpu_count()}"
> +# PARALLEL_MAKE is not part of the task hashes, as the number of jobs mu=
st not
> +# matter. Building serially can change the output though, e.g. when it a=
voids a
> +# race, so add a marker to the hash of the recipes which do that.
> +SERIAL_COMPILE_MARKER =3D "1"
> +do_compile[vardeps] +=3D "${@'' if d.getVar('PARALLEL_MAKE') else 'SERIA=
L_COMPILE_MARKER'}"

Does this fix a common real world problem?

Adding inline python to variables, whilst sometimes necessary, does
carry a performance cost which does add up over many different usages.
We therefore try and keep key variables clear of it where we can.

If such an issue was found in a recipe and we wanted to ensure a
rebuild, wouldn't we just change PR or something else instead?

I'm not sure the extra code complexity is worth it here.

Cheers,

Richard

