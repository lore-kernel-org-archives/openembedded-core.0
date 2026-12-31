Received: from fhigh-a5-smtp.messagingengine.com (fhigh-a5-smtp.messagingengine.com [103.168.172.156])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.34474.1798721962027577714
 for <openembedded-core@lists.openembedded.org>;
 Thu, 31 Dec 2026 04:59:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pbarker.dev header.s=fm3 header.b=bEXE9YsP;
 dkim=pass header.i=@messagingengine.com header.s=fm1 header.b=Ed2dPfFa;
 spf=pass (domain: pbarker.dev, ip: 103.168.172.156, mailfrom: paul@pbarker.dev)
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 2CE321400204
	for <openembedded-core@lists.openembedded.org>; Thu, 31 Dec 2026 07:59:21 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Thu, 31 Dec 2026 07:59:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pbarker.dev; h=
	cc:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1798721961;
	 x=1798808361; bh=iPHvzdPNWzSiLpZ0H8GjyiFXeYZNsAvXGEqwwSiMQcs=; b=
	bEXE9YsPcRjbAoRV4HT3TrJuDc6vQNwA6WCav6j35g2Y+AnADRPkgHBZfmHFa1fT
	zclAvIdVgtqSXiowr0vau8W5wDv+Q+mxwg1I2BD7xMBjIl6D0vMHEZ5M9gl+QQ3N
	CFBgdqiYSzsFFJzjiT7jvR4cWPfFNOc4QtdDAbMncJMB/B9W3lAT9MidoyOT+DtT
	ORF97B9Qe5JkK0K9PpUBuPuBQEDYKC1NEJ5jH2Pb8pFaY22elCIXeYlUqIyiqndO
	uVOcMsnQRATDj6iDdn0KSmpfBNucUdegypPJr3oVOEqIQHECCkFAW+t4nFPzC/OP
	DuMKqOtJWgigct2HI80fUQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798721961; x=1798808361; bh=i
	PHvzdPNWzSiLpZ0H8GjyiFXeYZNsAvXGEqwwSiMQcs=; b=Ed2dPfFaLcqvtwZIa
	H8WpSSwiv1OvOSu2cEKwg9Masi43vAJi+6/lqkZGjr+43d5myQrPMT3Za1nLYJaA
	vXNf3oILEKNEEnvaJg8OAqfa12dgN7pEPGUCao/qmJ2guzMV+p4foeq6Ba2zGSCQ
	9x0ljdnYXS1SX83ap0JBPiJ9A79a4Wg2i72YaeX2IgXYzID4+VDKWdX1OeCyB0eN
	MBtlt3worVRa0Q0P1TuMNgYlV95KwSSb6izPTva15NnEwb5/y5IOy8QIYvd6s31X
	rwZM1fs1nwGm7dA+KiM0RWFgXGtq0QD6UHdqdSWJCsaQGou6suu2/CuW1EBikvyY
	aii/Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pbarker.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798721961; d=pbarker.dev;
	mf=PHBhdWxAcGJhcmtlci5kZXY+;
	rt=PG9wZW5lbWJlZGRlZC1jb3JlQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+;
	s=fm3:rsa-sha256:iNm9qOmU5mDMBbrYsAriDEPNqsUHKXi8WbcPFxVf7414ryd
	4gMVERgR7HG8sEDBF3rhWkHDEsmE/XdZ5OryXjb9/WDsw+ES61j3s5HkozdyC7Kk
	rGP3wasXCnq5ufGMTfSkpV3il0pKoQ74kAd1NCao3FvptEcahAua+7epArYpExID
	byeqsuU3+VjqZXFxLWDlOkDlIWXckRmypNw2LBviJmayplZioRBt0NmuiIzFb70P
	6dY00TDdTJmDeQQ/apWP8EuLiNAgc9moTXA0cTawmjMDziE2M9PdsnKVw+VVEWCG
	7dgJZaKLU6yIlbK94UcA5iq/T3aiv0jLiPeOm5Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=content-transfer-encoding,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:IIS9Pd1b2bM/lPr8r3yPyl7T2trg41/xsoiYbxcdYPQ=:grFP2xgE2v9wpAksmfYwIF9oZYZ5wbJhqI8MjGNyFKU=;
X-ME-Sender: <xms:qFE2a5n4O5wevR2MUcibuDG3O6R0A96fL8i-dCq4s5OM3n7iMOIkSQ>
    <xme:qFE2a63ugRpO6WGK64w1phMLf_Dcf0JIZpEYXV-9-v1h7l-DyLojH5B_x_1vbgCwz
    NsWQuUvdtG24dJ2sOIcVVxNwNDGRCQJEtmLwb-5BymCrajg0jKA_N09>
X-ME-Received: <xmr:qFE2a9QDh0dFV35cXzUK_wHWxA9emaQAkTkbvABk5Uby1tp_WHjzF3hHBHDueNUxaFJ0BDkxWhHTEW8_Zjel3B1O5FuA>
X-ME-Proxy-Cause: dmFkZTGc2inXujfgDYbM/EDUdAsVJ7P3253bGgaFwqaHQAIz3Py0T4WNs3MGMqeCKqXGI8
    m7RIW/68Tiu12hFDBSrvasJ5tim80bMelpauIbHHm02r4q9Q5MaY3BiKBtuN1SF2FQ70Id
    Q3yRCOrXi1Pg99QmqDiaBqS4doDy0VbnFrakZlte0MSWIR6YNtyOAVvzKChqmrvOCdajsP
    V/WXuVe5jbn6AfSS/eVc5SMLHS92IKfb7IP2odOKCGxDjgsHK5gO6lWpgAtnSn86Iub1il
    jsePbfpm0e7EvqKIIT7eWfhGRRCZTUe4k1BxMNsTfcg3kmx9QTgR5VZ4m2mr2oWno+pptS
    2ntdm80Of7X1m5gegh5v9VUF3G09wQolYRxs6J2aQNzbgYl39NMVT+1sIcjZdWrZZpUIe/
    vMna8OSwNLME6ikkjgLOvrHZOL5y+5Lfeo8HpN51hsZHbSjdk28QZmfdrVKa76qR0iNtNz
    wEzc+lGgJmCUMcqEYX3KdPTAoEzuGqkGbCxvdi9lNpcsiGCMdRoeb26w3Wdz9Pg6+SuMGw
    aUd488nVCcPap3wwrm2Alu8lbIyx9JJlTRZKtWGs2abZ7DXxWN0MXyQ+oOb7KN5urtllFZ
    4KMPDZLs+EKtXwlOoUhJ8FdNKcTE67I5kSjBPr1MuAN6oV9Z52NRdaTLKGCQ
X-ME-Proxy: <xmx:qFE2a0tiN0nx6xAUDwUahY3wq72KKfn0nD1wTGbhvaQAeuOl9V9xVg>
    <xmx:qFE2a6a5zn_CLVlVzhxHy5Z8FJM8gK2auPfAxtPJfBfsT6Hw8veJcw>
    <xmx:qFE2axsbcNzcsXPyBVFS37TOSkxuAKIOLUh_2hsEiNZTXNERro0b4w>
    <xmx:qFE2a0F_jtbrjVLttlLtvE6_Yj6Cbfq7GzUlDdS4adnzgPtyQlvzyg>
    <xmx:qVE2ax-Fs08GRCu7XlVGyS5z1hWLAxCUrnel4dRH_8WAczNGIk-xSSxQ>
Feedback-ID: i51494658:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 31 Dec 2026 07:59:20 -0500 (EST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 31 Dec 2026 12:59:19 +0000
Message-Id: <DNYXPWHRIYC6.3CBPLAB461BBL@pbarker.dev>
Subject: Re: [PATCH 5/7] sqlite3: fix five FTS5 CVEs
From: "Paul Barker" <paul@pbarker.dev>
To: "Tim Orling" <tim.orling@konsulko.com>,
 <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.22.0
References: <20261229010820.1002351-1-tim.orling@konsulko.com>
 <20261229010820.1002351-5-tim.orling@konsulko.com>
In-Reply-To: <20261229010820.1002351-5-tim.orling@konsulko.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 31 Dec 2026 12:59:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253877

On Tue Dec 29, 2026 at 1:08 AM GMT, Tim Orling wrote:
> Backport the upstream fixes for CVE-2026-152923, CVE-2026-154739,
> CVE-2026-154740, CVE-2026-154741 and CVE-2026-154742, as 3.55.0 is still
> the latest release. FTS5 is enabled in the default PACKAGECONFIG.
>
> The upstream commits change ext/fts5, so the patches apply the same
> changes to the sqlite3.c amalgamation. One commit fixes both
> CVE-2026-154740 and CVE-2026-154742.
>
> Tested on qemuarm64 with tests based on the upstream ones for all five
> CVEs, which fail without the patches. Build tested on qemux86-64.
>
> AI-Generated: Uses Claude Code (Claude Opus 5.6)
> Signed-off-by: Tim Orling <tim.orling@konsulko.com>

Hi Tim,

I think we can take this patch as-is but there are two follow-ups which
would be good:

- Could you check if we need to also backport this commit?
  https://github.com/sqlite/sqlite/commit/ba0c2b9d4a8f3a74f72b5b6ba05bfc3b7=
11740ed

- We should merge the SRC_URI assignments into one multi-line string:

>  SRC_URI =3D "https://www.sqlite.org/2026/sqlite-autoconf-${SQLITE_PV}.ta=
r.gz"
>  SRC_URI +=3D "file://0001-Add-option-to-disable-zlib.patch"
> +SRC_URI +=3D "file://CVE-2026-152923.patch"
> +SRC_URI +=3D "file://CVE-2026-154741.patch"
> +SRC_URI +=3D "file://CVE-2026-154740_CVE-2026-154742.patch"
> +SRC_URI +=3D "file://CVE-2026-154739.patch"

Best regards,

--=20
Paul Barker

