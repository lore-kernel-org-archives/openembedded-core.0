Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6462.1797582121276116267
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 00:22:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linaro.org header.s=google header.b=jFtP05CZ;
 spf=pass (domain: linaro.org, ip: 209.85.167.52, mailfrom: mikko.rapeli@linaro.org)
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c3a13bd8d7so1034902e87.0
        for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 00:22:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797582119; x=1798186919; darn=lists.openembedded.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=z3avlHRbaVYIFcbPzIU1Fqem2KjTTYS0+hktSmvFeYk=;
        b=jFtP05CZhDTt/Zv+ZNfyp/itGIz4sIBQf3wIGHlCalQjt53fLke+U+nu5fC0+tduRD
         bdB6m+4sDdACurr2RF+TvcaXdsjYgreXnwZd9ixcde5o2e58g+9/szk47TR/nwpPh4hW
         k5FcSIPHpDBPnmC2eKzLGmuY1NIeomsuu+OJvZZAuKWYnZJYj6//OzbioxPrMPkCNFGM
         hD1vkXlY+8VxRWl2SjsBkQhIsMvRH30swcTIVtH2Gb8Qzm7KPWjTYk6+b8SjzjGbNCTX
         MRAplAY6WPj8SqhqGRTv0AosT4X4DHG2NAMGDh6ehLubg/XQZZb6j1X1oOxeopUiY8GG
         Lzzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582119; x=1798186919;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z3avlHRbaVYIFcbPzIU1Fqem2KjTTYS0+hktSmvFeYk=;
        b=GG3jZMi4vv3qb8Dbgn33kNLzJAzIvD8QfnH7PX8KUjNiy+2+WKmqOhuYThmXh+mCiX
         94yMVPwvjrauZWe7+xHSGcljlTPcvGzRX75lW0eQJshAxV/lHmRSWYbouueYirnz+XpP
         QMdG0ih+Pys/1lw6yoHjiACwtiuJhTL8FB96zaoqXWPPnCmd79yt5hNBV0Qo0RqyFF8i
         mlghJ8P9636zVQNCLo2UiQSZO6T1tIf430ftkJIkrlPTiR4UHlbPtVRFkenwSHTNG/nT
         aBncQqkBt7/TkeofJRcf/kwfs0Shz8J8mhVC7dBwsngMGxv6ozu2rKR/pzuiUHaFuux8
         r97A==
X-Gm-Message-State: AB4q+uHbLQUxK3x++4BUTvyyO0bl0E4N0QSTXid4WY114x3M5mFsIl/d
	YigrN4i6eYdqVuMhk9EZz/smES76nqqOO9oxR0qJU/6OQAm1Gdnuvk1LKmIqgdQtFaE=
X-Gm-Gg: AZFdTZc4LumvVTte3DvcFll+snCUWrLHKOgYvqguEcj+EJH8PPcWbFXdcXjlaMRVDeb
	2Y3MSHqGJBKlVTOa93EF4DGfn3UT/a5YP07GhlRfLhnq63IA1eG0e1WP+rDQgHTSI5+8Wd0f+3s
	VfZ8Qyl724H4nFWm/8Ey2uMqeAuYoXoRH7BRwJosNr4dO/RAuqGTq4pz7/jOdAcIMwTKn50jf2W
	oCEx7Tpkpchq4hEqKmWPA4FUaejj1WWS9v8ij/Mh2kxjhpSfIWS/CfeM4UQ2it76yDpJxsAYMGk
	pkr794DdcX7zi/N3zpUhWeLeD9kJ/JUffnlAGZ3RDpDD1lGDUwAZYMASQeThgOgK2iEqjKLuAJO
	2paThaLpLIGoJ6Yv6bl8FtU7RND6ub3o1KV1OiyoX7oLRfLrKxbsPo32ajozNbkd4dbWzhLq2r3
	qg6ado6PqfiPVPpNAZtePO+X8pAIEWCqC3Nuwx7Hzly3zo9GmVvCfM5N2JZhHZWLnk0m8s+E8Dp
	KvJXIscns95Wh3ntn02Qy1Mc82LiMp3VYq3b/QQzvUO6RlQ4s+SvbyGZIN1bAP3xUEhzVhQTzLy
	xU+PumtWT879vITquDwEtLSc3sTH8N0WNpii+ezX0bNdcxWA4qlbmNGK78ev6p9xStJ2wwe7SQ+
	moA==
X-Received: by 2002:a05:6512:1387:b0:5c3:9eb6:2c6f with SMTP id 2adb3069b0e04-5c55aeecc14mr1105935e87.19.1797582119356;
        Fri, 18 Dec 2026 00:21:59 -0800 (PST)
Return-Path: <mikko.rapeli@linaro.org>
Received: from nuoska (78-27-71-225.bb.dnainternet.fi. [78.27.71.225])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bcdd2689a8sm3231881fa.6.2026.12.18.00.21.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:21:59 -0800 (PST)
Date: Fri, 18 Dec 2026 10:21:57 +0200
From: Mikko Rapeli <mikko.rapeli@linaro.org>
To: Nylon Chen <nylon.chen@sifive.com>
Cc: openembedded-core@lists.openembedded.org, thomas.perrot@bootlin.com,
	ross.burton@arm.com, raj.khem@gmail.com, quaresma.jose@gmail.com,
	meta-arm@lists.yoctoproject.org, peter.lin@sifive.com,
	zong.li@sifive.com, greentime.hu@sifive.com,
	michelangelo.desimone@sifive.com
Subject: Re: [OE-core] [RFC PATCH 0/4] Move generic OP-TEE recipes from
 meta-arm to oe-core
Message-ID: <ayTtJUGlR0wWoaH7@nuoska>
References: <20261217095511.909837-1-nylon.chen@sifive.com>
 <ayPS_8ssrqPQLAio@nuoska>
 <CAHh=Yk-WSCvbBz0eu0Oczk0ZaSSpZTGqymtjbXwdWvNXuxTEXQ@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAHh=Yk-WSCvbBz0eu0Oczk0ZaSSpZTGqymtjbXwdWvNXuxTEXQ@mail.gmail.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 08:22:11 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253266

Hi,

On Fri, Dec 18, 2026 at 10:19:47AM +0800, Nylon Chen wrote:
> Hi Mikko,
> Thanks for the detailed suggestions. I agree these are valuable, and I
> would like to keep them out of the current series so that v2 review
> can stay focused on the restructuring Jose asked for.
> My proposal is to handle them as follow-up series after v2 lands:
> 
> - Series A: porting the oeqa runtime wrapper for optee-test, plus a
> selftest that builds the same configuration as qemuarm64-secureboot
> and runs optee-test via oeqa on qemuarm64 (with other architectures
> able to follow the same pattern).
> 
> - Series B: the optee-ftpm recipe and its matching oeqa runtime test.
> Would this work for you? I would also appreciate the meta-arm
> maintainers' view on the maintenance burden of this build and test
> setup, as it will help shape Series A and B.

Sure, these are ok for me. But I have gotten the impression that
recipes can only be added to oe-core if they are covered by active
build configurations with tests. I guess Richard decides on this.
Maybe this could also be codified in oe-core README.md.

Options are to include OP-TEE in default build configs for qemu machines,
maybe not such a good idea, or to separate the config and tests into a selftest,
though usually these are for bbclasses. Maybe this is an exception since the recipe
and its tests span from boot firmware to kernel and userspace and all of these need
to work together.

I will also just mention that many of these low level boot firmware SW components
depend and embed things like mbedtls. The code is often embedded into
sources and not really visible in LICENSE or CVE_PRODUCT recipe fields. mbedtls is
already in u-boot, trusted-firmware-a/m, OP-TEE, edk2/ovmf etc.

Cheers,

-Mikko
