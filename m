Received: from fhigh-a3-smtp.messagingengine.com (fhigh-a3-smtp.messagingengine.com [103.168.172.154])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8129.1796390817128155831
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 05:26:57 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pbarker.dev header.s=fm2 header.b=jM9Mf1Je;
 dkim=pass header.i=@messagingengine.com header.s=fm1 header.b=r36+1BCL;
 spf=pass (domain: pbarker.dev, ip: 103.168.172.154, mailfrom: paul@pbarker.dev)
Received: from phl-compute-07.internal (phl-compute-07.internal [10.202.2.47])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 5E9DB140019C
	for <openembedded-core@lists.openembedded.org>; Fri,  4 Dec 2026 08:26:56 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-07.internal (MEProxy); Fri, 04 Dec 2026 08:26:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pbarker.dev; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796390816;
	 x=1796477216; bh=lsDDtKzkhWAC7jX2Uf7NtemcHZLX+i4E74GOEYTi/+o=; b=
	jM9Mf1JemrDfZZrBElN1B79S5YRCIaAVenYbkZoZxVEa+lQ+x2mzfNxpV4hJgZ50
	MgcTO4B/ysh4tjd4Z6DEorQPNx07ChVzlYvWiDyvAyCOJzi2PalJWuty2xR+l4AG
	VCP/Psqb5EXMiZ6umYcHMeDzrASAOS3/POb8TCsjqNcmG9A8FWmT+QahBXEB1fWV
	o3bDRcwLuonVhn+m3qtLXrgzQxNreXeay16kz3obzqxlAALwR5b3fNJZ5aH8NOww
	10WsUklVJuVsDTjEOKZvIFx9PdgUAUQKpe1N6Odv1/0O2CGXzVNAKlH80DbeS7wv
	GBqeCEP0ZddPH8dCAAG01w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796390816; x=
	1796477216; bh=lsDDtKzkhWAC7jX2Uf7NtemcHZLX+i4E74GOEYTi/+o=; b=r
	36+1BCLy7X6l9TgNb1/KYcktaELK+4qslgVNsdfdD39LjmUmc5qd5CI9pjGWPhPP
	MV+kwME6B100jqhqk515GKcSa4SQr0G1he1GhGFvjJhKAN0+37YSCy+N010jhEQo
	iz45ZldkjJaylJkSd7T5aiYGTaUUGEw1jIVT/2wbpkYzImiDZRJWPQhsN1pxTo4I
	31F7qRXrlUIbQV+Pxa/UKONUgC8gzDkgIOt5k08xfAU1KWDWbHiDhzVolpuEiT0S
	hDbLWC4LqP3gLt+SdWdPjb5HY+8KwqoeSxiUxd5W0YdHEYjXqcyKujTJupZo5Z3L
	c7I0IbZoqOBLPR/zqGHkg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pbarker.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796390816; d=pbarker.dev;
	mf=PHBhdWxAcGJhcmtlci5kZXY+;
	rt=PG9wZW5lbWJlZGRlZC1jb3JlQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+;
	s=fm2:rsa-sha256:YbSZuvBbWjj2vI+rN+OAde0Gg77DHAzthieIWGDcB6yDiFg
	AAcpO8ALa7qbbZF/NpV24R/O/0yhiP3CuH6+UfWpk7946pj5/y2fkmz84yLqdJ/E
	cEcOFJ4Bug8EbELQZMlZZ1bRM5I8ZBTCngZTW6u6pPXMxSA/dmn8MbqJP3C5H15G
	35U9RgUgJBWz8lKyCkzdA+LTpF8635qPHU+WwelvwbO8KbhoRwpJjoDplSn5Trh7
	W18hg4czDU1/Erl1VCbwLkrHKi1OKhyqoji1RoZvyi+rl9mzXnP5M5oHLH5TIgaQ
	keb8LfhKtBrbU02Dyt0dmadnyjbrFCoYO7ZvnXw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:XPNVRVDeiL0ACpni+zUCNsJLkc7MmXW3q9eRYKVYNVQ=:lsDDtKzkhWAC7jX2Uf7NtemcHZLX+i4E74GOEYTi/+o=;
X-ME-Sender: <xms:oL8Sa4oZtIT7Bw9-uQxEeaK8ktzZxq3lj4B_7wnlGVPZbV8XTPslQg>
    <xme:oL8Sa2HTqjjM_BQbs88AeGGRjp3KszJMegztTNF_hLyrL_fLku5ixcL8tCnSvSgx4
    L8nTDdH5KqhU2KPIce0S51R2N5X3T2tXBD_aPtbW6IrKn6ZbdKAPg>
X-ME-Received: <xmr:oL8Sa6kuj8r0AjSW0eSTnKoQlC1vnFoTTY5UEfGMeRG7soJsiZYopYm1mb99ftZ1geksevGntxnJ4dm8mwnwl3KF_Wc7>
X-ME-Proxy-Cause: dmFkZTEQ7xHos9Fc34p38s6GX+AhW5SkdwGu9p/09cvJV0KtoTe9dYtQDvsWrBJ3nLOKNu
    Fy0YXOxUckHtvN0D/rgCtgroirr5FRyhuMxQW7BgZ5Hih/ZEP/82nVd5VCBD57QXC3gVa5
    c39P/S3G8X3lqlFmmj5v6YR8nzXfxQiDhis1K+f78UBVAW3dL3n5MN48hgVXnwx2OA6lTo
    8Z8NN1yliSadoXuBVIqP+HkVeIZEnndw4j2MqOBYh0klBOQ2nXyy9c+qNt2OAvW2HSLPA9
    LotcyZbGcRk/IaBzcx3BQAl6El1pRP3N6rzUpsc7/3y6x8PoAahEc1tnNUfZ7u695tPjsW
    xshb96ecTidRQxyX0Qe9brbL5AudxJ+ZFWr+AFcZw80D49FB78KEyo0u8CwLqIkh0zCgW3
    nrTJy8Munxl3fz74zDUkYj7K+5v/ww+EZ8uxN5uQkWsReRjQEWCTBwmA9z2HELn8ir3WQP
    ULMvnpCLx+ydZMB4JsK0JN349qn214uRxJDuJXkb1EbKu0b5gQdn88/Xeao6HtzV5wEOGW
    YLas//QHIhs51q/+TdGBu9Do9Dop4jMsRE/rsc+OcTS4IuUm9wnuMbDDAcrnIbwnfSZfkp
    +R0DWohS5YpFiGWBVlZzzYrMBYT/Rfy6O/8ljZec+dpIfb7w+lobifIPRiqw
X-ME-Proxy: <xmx:oL8Sa5k3eV2gquSnsAu7Gcab5-fZ6-si-PvUqPmz7XtRYkKDKS9QYA>
    <xmx:oL8Sa7ud_Q1jjyrSCQs3PFz3fIOBZ40Ow04EcPtSq8_A0clNxqpsgg>
    <xmx:oL8Sa8mrp20Y8Q6ZXCBB2O1HXSTSzkcG3y1S3vpJZiVElAoi_DXzwg>
    <xmx:oL8Sa2vE2W1QeQNpO5WtBsIERQZAwpX0PhLOkZvx3Qis5pMVgGmdBg>
    <xmx:oL8Sa3hS-7Oc1CVL88DBSmpQeRYAWhLh2KeSCJcOaXJ1HXUpAnEKjhUF>
Feedback-ID: i51494658:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 08:26:55 -0500 (EST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 13:26:54 +0000
Message-Id: <DNBZEBKREKF5.RCLVL1Q0GSCP@pbarker.dev>
From: "Paul Barker" <paul@pbarker.dev>
To: "Prasanth R" <ragaprasanth@gmail.com>,
 <openembedded-core@lists.openembedded.org>
Cc: "Daniel Turull" <daniel.turull@ericsson.com>
Subject: Re: [PATCH 2/2] improve_kernel_cve_report: use the zstd tool if
 zstandard is missing
X-Mailer: aerc 0.22.0
References: <20261203053348.4024389-1-ragaprasanth@gmail.com>
 <20261203053348.4024389-2-ragaprasanth@gmail.com>
In-Reply-To: <20261203053348.4024389-2-ragaprasanth@gmail.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 13:27:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251978

On Thu Dec 3, 2026 at 5:33 AM GMT, Prasanth R wrote:
> The python zstandard module is not installed on all build hosts, but the
> zstd tool is a Yocto host requirement. Fall back to 'zstd -dc' when the
> module is not available.
>
> AI-Generated: Uses Claude
> Signed-off-by: Prasanth R <prasanth.r@lineo.co.jp>

Hi Prasanth,

Having two ways of decompressing data here gives us two code paths which
may fail in different ways, and which aren't both covered by testing. I
don't expect the Python zstandard module to be any faster/better than
the external command, so there's no good justification for having both.

Should we always run zstd as an external command? That would give us one
way of doing things that should always work.

Best regards,

--=20
Paul Barker

