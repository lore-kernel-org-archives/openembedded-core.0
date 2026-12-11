Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.13520.1797000404428444501
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 06:46:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=bTX56zYp;
 spf=pass (domain: smile.fr, ip: 209.85.221.51, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so642296f8f.0
        for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 06:46:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797000403; x=1797605203; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DbrzlCw5+iuK6O+FCItLp6vZd+eYecGTgrvIOagQbbw=;
        b=bTX56zYplz2vqSInOr3CNkZ7lZcG/R20tTmDAHiSWY8tj9kfpkNx98o622sWh4tVP/
         XdA+z8DHKoyQz2kpICjXFoPUMDoxkmO64mwjaIbKHYS8dkUdH8Jw+0wmoJousV8xAnXy
         BaqAfdHLaj564takiFbYar2/Qee5V9wZaR8zcSQjUUoL6jdqKnZEmbU1TNtA8uKaOu1U
         BIl8nS1g3cj451Q/gMABDERH9d1Z4Tc+lEUrVWLmfIddSJF5CNGfrNK/uCG/rQfK9RIJ
         Oz6AJjwSYpmTOoGtIKZWAmwcckV4RT7Nkg+OkOdNipTsRh/5DGxkr0W1A9U/E338GBXq
         9Rcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000403; x=1797605203;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DbrzlCw5+iuK6O+FCItLp6vZd+eYecGTgrvIOagQbbw=;
        b=QVQSLHELiKAShnXBNiDhsk9ei8KRFdlzKMpQen3tDiWzusPs3aZ4ZUtE+BUYT48eoq
         KLeQDb1Itd4C+Pmo7jmSOwbBoyviar2HQFM2zR3DJ6ItRWB5/eL9zNoUx3tWskOZ1/Fr
         laCM8ajP827SMVInrPoI9RFU1Nb/vQGaUinyYIk0TUk/CdD3uzoRjcENHxu2J9Sc28iL
         pxgk28PICUeNo/OXRkIsa3QfcYj0FtK09igpQDNTwosU5J9ut0rHl7nNG7Rev5bngUDa
         CVxCl/OI8h14PkDDZfuxN9a1d3jJBGGHY+h6sNfUnZ3ESoQt4MdiR40uUjg97KwruMxy
         HZQA==
X-Forwarded-Encrypted: i=1; AL+hErGifiIAU+TH2p2ZUIV0xwFtd0W6SCJ94mX26pPa4e5nqVcFR23wCwV4k3NQ3LCxS06zu/dye2C+nHLRTb5TuFam/g==@lists.openembedded.org
X-Gm-Message-State: AB4q+uEeR2vnG5YtQtCLiESU4ycnAcJEf9JoRY9TVNlfMu/5gQkzwABq
	4BNdWhf8C+2PtEuUl85MqKjNQWfsonqHu+YIqvrX/kx2S0kZeg0SeUgy5reYLoOnjMA=
X-Gm-Gg: AZFdTZfF4bbT9xRAEaBU3ZBDKdaiDxSn7FOaPj84Atl2avN3+fOpnQ9WxjhtiYmQAs6
	s3CbySCBdgihTRGXjmtJsTIhkm1rylhL4QXQuYXw9O7XofBJysuD/Hcje6WM3fJgICzsUakSrXC
	KkjV35JShf9rnzOKp3OyZok/aEo0GTCJurNegnBHrZNZMVoKlFHQdgP23AkuJWaIxEaIoZhoLJ8
	OXAofYpJUIy8HTRk6EvwCoXDmDtLfoE6qnmTFowG6IVAKr/wlo7ySnZzlOIaZY2xoouMp07O5AB
	oCB8je4PqPR6chfYYC77vndcAZpzSMFmXzHvymSrIPR32NB3wHqrjSqHOmekk9A93qV8z/QoHuh
	8vzvxYVo4p33PuHkdEFMjryv4zHWVDlrb758MIvvWQn9XdoZs2LclHK6+M8Bcvcy0f6WAjYHv1d
	fyd2UZmtCCym4KSw4WkXPKVKPVX/8VE+ZGn8VJPO4VQ/o2TLvtiqMC0ic/7QfVlRIX3xT/mTUIO
	WD7hbYgOCettTds4VrOrcYiXL/nDMIuLklj7/LA+mXIHPao0B3i60X5JBt2h37Lko2X0bcNsbi0
	SSj2PJm7+Ii/nnJG8rkU1S95E9WYbUOTL7JlXr3pqLN10uO2MSRd2bEHhsosb8RS601u8Nh+Rof
	BxB7fJVyBXDXkUQz1IAwqMS0XfW+o3CUXS4AaUw==
X-Received: by 2002:a05:6000:18a5:b0:487:b50:101c with SMTP id ffacd0b85a97d-4e33a14037fmr4878064f8f.5.1797000402733;
        Fri, 11 Dec 2026 06:46:42 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3f7dc4089sm2809112f8f.42.2026.12.11.06.46.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:46:42 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 15:46:42 +0100
Message-Id: <DNHZH84CIB8H.3TNK71R73MMM3@smile.fr>
Subject: Re: [OE-core] [wrynose][PATCH v2] ghostscript: fix CVE-2026-39919
From: "Yoann Congal" <yoann.congal@smile.fr>
To: <Poornima.Lokesh@windriver.com>,
 <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261201122606.3868406-1-Poornima.Lokesh@windriver.com>
In-Reply-To: <20261201122606.3868406-1-Poornima.Lokesh@windriver.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 14:46:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252637

On Tue Dec 1, 2026 at 1:26 PM CET, Poornima via openembedded-core Lokesh wr=
ote:
> Ghostscript before 10.08.0 contains a heap-based buffer overflow
> vulnerability in the JPEG 2000 output adapter (base/sjpx_openjpeg.c)
> that allows attackers to cause memory corruption by supplying a crafted
> PDF containing a JPEG 2000 image with mismatched component subsampling
> factors. When image components declare different subsampling values, the
> non-samescale sub-byte-depth output path allocates a row buffer sized
> for packed output but writes a full byte per output column regardless of
> bit depth, overflowing the allocation and corrupting internal
> chunk-allocator metadata to achieve code execution.

Hello,

> Fixed in 10.08.0, which master already has through the upgrade.

True, but I think blacksail is vulnerable. Can you send a fix there as
well?

Thanks!

>
> Reference:
> [https://nvd.nist.gov/vuln/detail/CVE-2026-39919]
> [https://security-tracker.debian.org/tracker/CVE-2026-39919]
>
> Backport the patch to fix CVE-2026-39919
> [https://github.com/ArtifexSoftware/ghostpdl/commit/8ddaa67d13daeca55aa13=
e9e3262172fa93b72f7]
>
> Signed-off-by: Poornima Lokesh <Poornima.Lokesh@windriver.com>
> ---
>  .../ghostscript/CVE-2026-39919.patch          | 77 +++++++++++++++++++
>  .../ghostscript/ghostscript_10.06.0.bb        |  1 +
>  2 files changed, 78 insertions(+)
>  create mode 100644 meta/recipes-extended/ghostscript/ghostscript/CVE-202=
6-39919.patch
--=20
Yoann Congal
Smile ECS

