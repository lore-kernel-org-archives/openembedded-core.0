Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.15667.1796143487384633164
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 08:44:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=XPBXiANA;
 spf=pass (domain: smile.fr, ip: 209.85.128.47, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so99754905e9.1
        for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 08:44:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796143485; x=1796748285; darn=lists.openembedded.org;
        h=in-reply-to:references:to:cc:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9WGIEUsc+kjw87XEbG3RPzcbA8uXWC3BktxU275s3ok=;
        b=XPBXiANAPDuCMPWU/VeX94TipcNakEPudJSmsxYSIqtSKohyscuNz4r8Jqh4ZwlJzc
         TgPR8jHRxDJB3KsR2dxCryJPWlOetjcSsoDDsneDDq5oCo2pWqhfNHwhKzDyKtScAkRk
         aaA79HLmp37fgYpyyBIYp1aN1SJnOlirpSY5CaJ0vkXiXWC2i5q10460CUDwUAkZwXU2
         S+a+Hlz3h9Zck5val9YJYZiCxjMAU6S/tdF11S9OBxEhtr5eN/1XYAXuN8TFTGJ3Vraq
         uoloMB/Fq9cEsrVhNsEgO4RkAMp9Jtl0MRMOaEM+/+DbqsaUUCnRX+U71Ua6rfAcSHAI
         702w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143485; x=1796748285;
        h=in-reply-to:references:to:cc:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9WGIEUsc+kjw87XEbG3RPzcbA8uXWC3BktxU275s3ok=;
        b=vyxEJk0fCRo6jShho5IznJZXoPYMzeRU5L9X2Pep7s3fE3Wtzmg+HoCbiEl48KD20i
         A+JL0qlqhPcyih+OiJrYAZ2Jr9zlUO3UaxuwOxZutMDIaj+9mExuMXRtAGzOaQW5rRuP
         eRItCNwwwH+GVb6NZqZlKzz0I6Ke0SJvlVKoaV1Om9FOFOTOuE0X8kDuHIkKpfjc13mS
         w7FRNk8SflPHHNWW+F7wcNzu/k8y5kzOnF9v6lgltrIkWFLmqO6/78ZBhKSwhPi3SDpY
         VnPTAxQKvGukR7YYN8WpCmeShd4JEz6eBKvZ8buobrCBY+8ALwCe83W528Kyz0tOJXf6
         I4hw==
X-Gm-Message-State: APuU4Z8pLnykiIN7U/UZ4RCl/fBF4CSu1gfjIfm6BKjucNL4g+1vrYRp
	0JdpIzlQyOiu9WKqr4GdcSIGmx/Pl0x1BQXmOpElM0SQcjk6rnntqenh/gwtplQDNMD7zrWPqBd
	jPe1RZVc=
X-Gm-Gg: AZFdTZdG5osmbfkmseu/6kEH7zeXBDCuFgjNVVNoyHCXIEKr8bSuNHOAKD3isJggPiS
	ZMAFRSnIudOAt1rPF8cFy3/toY3leKkgfykNSzCKE8PFcOI6ZUNvAo5pdsRcPls8M0FY6PKScC1
	Hn10vYUIDpW/erKmg2BPeVz557uaK9j2UODzd1XkSWVPMVnwPu+byFeW4IQdB7h50rVxQ8b+4XG
	6IO+UapZeLi8ChwUQ7GOCgpn/sR5psd+pIfngoqh5KWjpLOK33JaEuDBOPqfgfXl6cpVTIdA3pK
	p8NszBnRuFUEkyaeOGtWrrBEwSMHRTPWBR0lN6wUmXXHTkPaxgdguDZR8UUz+6RKzv9RS7kWP45
	VmpEu1D1tvCLWXzVpT1BXFXxrNBY5NhG0PbySKLSKw3zcyBQ8jtctJCt5STRSfAuoVs0FbYJWv8
	T/kb3AM5rUBcDI3r7lv21eHOy+A1QkddSzCO5/OfhHptAOvLichzx2u9/32FPQkX8fA8UkIHGWh
	KklXZlMLrsAt2xJ3XYp9xmUG27zxOlBEm9sxS8/vTUnkP/VQhrdF3FbYsnYPENRgyIQgtp7F8hk
	Mjnb/ZQJIWrkvBRlIQI7fQ0/NubzujPEmQ12XuNjsvYu1lCPmBnOQFzuJhAmHfa9eZTYZ3e1g1L
	kAZ+4wzIF+IyVHEywgw==
X-Received: by 2002:a05:600c:a086:b0:4af:c210:5b3f with SMTP id 5b1f17b1804b1-4bb88817ef1mr780192575e9.24.1796143485667;
        Tue, 01 Dec 2026 08:44:45 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa0020b0c7d5d76130ef.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:20b0:c7d5:d761:30ef])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbc98e876asm131908275e9.7.2026.12.01.08.44.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 08:44:45 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 17:44:45 +0100
Message-Id: <DN9JQ5W84WAH.132CX8RLFW2A7@smile.fr>
Subject: Re: [OE-core] [wrynose][PATCH] multilib: make preferred_provider
 mirroring deterministic
From: "Yoann Congal" <yoann.congal@smile.fr>
Cc: <openembedded-core@lists.openembedded.org>, <efe.canicoz@atlascopco.com>
To: "Otavio Salvador" <otavio.salvador@gmail.com>, "Robert P. J. Day"
 <rpjday@crashcourse.ca>
X-Mailer: aerc 0.20.0
References: <20261125142111.2917748-1-otavio@ossystems.tech>
 <42370a30-cfea-4c13-7eec-90d4a13bf0ac@crashcourse.ca>
 <CAP9ODKp=FuALjtzhWTb65Ckhoa7GZFjbXa-LAAtnvAi1Qw0Fpg@mail.gmail.com>
In-Reply-To: <CAP9ODKp=FuALjtzhWTb65Ckhoa7GZFjbXa-LAAtnvAi1Qw0Fpg@mail.gmail.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 16:44:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251760

On Wed Nov 25, 2026 at 3:35 PM CET, Otavio Salvador wrote:
> Hello Robert,
>
> Em qua., 25 de nov. de 2026 =C3=A0s 11:25, Robert P. J. Day
> <rpjday@crashcourse.ca> escreveu:
>>
>> On Wed, 25 Nov 2026, Otavio Salvador via openembedded-core wrote:
>>
>> > From: Efe Can Icoz <efecanicoz@gmail.com>
>> >
>> > Sort PREFERRED_PROVIDER_ and PREFERRED_RPROVIDER_ lists before iterati=
ng over
>> > them to make multilib mirroring deterministic. Otherwise ordering beco=
mes
>> > random and if base version comes after overriden version, new created
>> > multilib-base version is wiping previously created multilib-overriden =
versions
>> > in setVar function.
>>
>> ... snip ...
>>
>>   pedantically speaking, proper spelling is "overridden".
>
> I fully agree, however, this is a cherry-pick from the patch that has
> been applied in master, so I'd rather prefer to not change it.

FWIW, I agree with Otavio here.
Meaning does not change with the typo =3D> let's keep it that way.

Regards,
--=20
Yoann Congal
Smile ECS

