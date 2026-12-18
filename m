Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11563.1797603696857405801
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 06:21:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=WoeWYqJ1;
 spf=pass (domain: smile.fr, ip: 209.85.221.49, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ebf0a48c3aso1174211f8f.0
        for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 06:21:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797603695; x=1798208495; darn=lists.openembedded.org;
        h=in-reply-to:references:to:cc:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ilgREFjCYB+JjWhpStyBE4uc/INdHOXoPJhND5NoufI=;
        b=WoeWYqJ1eLkA1ggo4bmG74HH5e4dyqtEJURAXnylNlYSBlI9Mbpp204v0zMPdo06QT
         bCmDqQ6r8ZEXdn4M7G7Fi3NGL6gwYyliFk2uOVjjk7TKvgRFexcxFMufjlk+2RA5Can7
         o4oi+wUk3loazl+4Fbj9uteS/bwia6MHqoxv9HhGqGYmlPaEPrb6SVhjDer3rcscziLQ
         ztvz1WcuPspN3ld7tUbzrWUsK6IB9ct4Ehl9CTYBXjm/g60dPebDMMmcN2jZCsTRHIWb
         FtmVzW4rJ60fAG4zwtD0Rd6fZ/fXs2OsmtKE0lXCyClu+hdYSHM0CvU8oAe5lfOsMRml
         fUhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797603695; x=1798208495;
        h=in-reply-to:references:to:cc:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ilgREFjCYB+JjWhpStyBE4uc/INdHOXoPJhND5NoufI=;
        b=YUwX6cwxHPw5sbyl0uo3lK0s/6VA3HxvApgrOG01pYH1b6Up/Fomujs8YpotNRyrsM
         +ARyDOH8xdmFXALmfmyIETXwOVVIuvv50VJBQcfiQSlbk7WT5HPoqdMCW7bHXZuXFUxR
         522nEWc5Kr0ZLROLfsfZHfddCxu38VRhc4GPnnnkvCCPWYUeBUIIwkIGH6cEIbQIIqxJ
         DmC6NiXH0YAnp2H2pRTl8Ycyt5KSjuYxsUn0dZ35tdlnWRT/3/bPXZp93wFBghhX5tSa
         CUVzdBgiaCkTS29Sk1po2r+M3aT50+mUFRl5HDjld5zd4KYl7I3IaUprALZP4H9rxlav
         c+9w==
X-Forwarded-Encrypted: i=1; AL+hErG8UKy/Fl3R0yKm8YIMHjg1iNTi3akoDWC26q/8UWc6/s+XdsDYjN6Myf4G3om38oB41WD0Qwkvh+IwFMCBOXZX2g==@lists.openembedded.org
X-Gm-Message-State: AB4q+uGGF9WnnO/qlsetSP40CO3dSSOnf1B91cLqy5/Lnvb7wehzxMao
	dvNHd2aSCzAoTJ0INhRy4ziqMDOw+L74MKUwzAoLAaQ23coNpOt/fG1CjVXiyz8ZFwQ=
X-Gm-Gg: AZFdTZfS2K1ClZ8tbtrvU1tjNQqzlxVTTrEhnx9+yUTZwUYXDNngrmuEoXTorxXVBeq
	FulA7v7Et0im1nWMQ/bOT6O1TOO7XRStjCR2Ydun+qLGo01MMhwsUFZ58PyV3g0++cRFfSAEQWN
	2fd8npSt0/akFAy4bOnIedPpZ6Ui+at1/bc3r1BDOzAInG1CTcsjpsHcWVyiaWAUpDCJ96y5cmN
	pO8MfYMaFyMpX4bqsddhJsGZbknJ5MdDzlzGewE8qe+cIhO6zBCFD9YG1NatUq2KN02czZMsqqi
	2OBB9RFu7InmMTD+rOO6X11vrMuQb/rf6RK24B4p8Xv6asntsQQSP9+MpVuTji+CEvWU6m6R/oT
	M3gn8XXEgYYd0DhoZe1+7uu1hqULw+srjG8nS/0xMD6Y01mGmJkEv3b7VeVPyXnDAupqQckrw+Z
	7k0CRaBw9wqpJvBXIFJ0TFmN5tl2oQUBhpJXGoOT2D9xtHZgWJLPH27S++h2LsDXipyM1eGVVMT
	KD0PRxLIbkNg9JCJPdS2du8d+WOzevJZ57kap4atmBNykBoVaYUxhRsHAXE03HZKDFPTX1/QoMi
	P/HEc6e9HJIF2bx7imPX1X3926hysrDaEwkMxgY3J2XbO2tvUWg8lowEP865e1T11+AQd7DdADT
	trVDOKbR4RUmW80vDdZ073VqjhLzwYCddEAljyQ==
X-Received: by 2002:a05:6000:490f:b0:4a4:d03b:ef34 with SMTP id ffacd0b85a97d-4ec1cb16445mr9491858f8f.17.1797603695156;
        Fri, 18 Dec 2026 06:21:35 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0ebf1e36sm9361407f8f.59.2026.12.18.06.21.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 06:21:34 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 15:21:34 +0100
Message-Id: <DNNXBSPX86WM.1CML8KVHGZPZ8@smile.fr>
Subject: Re: [PATCH 3/3] busybox: fix CVE-2026-38755
From: "Yoann Congal" <yoann.congal@smile.fr>
Cc: <thomas.petazzoni@bootlin.com>, <fabien.thomas@smile.fr>
To: =?utf-8?b?Sm/Do28gTWFyY29zIENvc3RhIChTY2huZWlkZXIgRWxlY3RyaWMp?=
 <joaomarcos.costa@bootlin.com>, <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261217164313.2858659-1-joaomarcos.costa@bootlin.com>
 <20261217164313.2858659-4-joaomarcos.costa@bootlin.com>
In-Reply-To: <20261217164313.2858659-4-joaomarcos.costa@bootlin.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 14:21:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253315

On Thu Dec 17, 2026 at 5:43 PM CET, Jo=C3=A3o Marcos Costa (Schneider Elect=
ric) wrote:
> A patch [1] to fix this vulnerability, marked as High [2], was submitted =
to
> Busybox's mailing list, but not yet merged.
>
> See 'Notes' section in Debian's Security Tracker [3].
>
> Backport the fix to busybox 1.38.0, and mark it as 'Submitted'.
>
> [1] https://lists.busybox.net/pipermail/busybox/2026-June/092354.html
> [2] https://nvd.nist.gov/vuln/detail/cve-2026-38755
> [3] https://security-tracker.debian.org/tracker/CVE-2026-38755
>
> Signed-off-by: Jo=C3=A3o Marcos Costa (Schneider Electric) <joaomarcos.co=
sta@bootlin.com>
> ---
>  .../busybox/busybox/CVE-2026-38755.patch      | 72 +++++++++++++++++++
>  meta/recipes-core/busybox/busybox_1.38.0.bb   |  1 +
>  2 files changed, 73 insertions(+)
>  create mode 100644 meta/recipes-core/busybox/busybox/CVE-2026-38755.patc=
h

Patch does match upstream submitted referenced by Debian, looks sane and
Redhat uses it: https://gitlab.com/redhat/hummingbird/rpms/-/blob/main/rpms=
/busybox/busybox-1.37.0-CVE-2026-38755-ash-evalfun-recursion-limit.patch?re=
f_type=3Dheads

Reviewed-by: Yoann Congal <yoann.congal@smile.fr>
--=20
Yoann Congal
Smile ECS

