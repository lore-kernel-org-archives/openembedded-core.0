Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.20974.1795991164048926447
 for <openembedded-core@lists.openembedded.org>;
 Sun, 29 Nov 2026 14:26:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=bFBRaFuK;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=CUo3pMUJ;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: ricardo.salveti@oss.qualcomm.com)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ATKLNZn607517
	for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 22:26:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ut+wB7+Ir1Gr9bvIxGVliSuU/ZAwutj++rdtdkl8udw=; b=bFBRaFuKEGSAz6e4
	dHoEHtjTpUv0ErP+KC4rq46Kn05dFpe3F+guWaulLtgtDa22b0lfEyJWJmuCtwy0
	TYx2NQESDZ3bQuR6pqXBFPt9PgIpS+QYGvy6gO28bLZJiG9BJ9wM4PARhE/6m+dK
	bUdsBoFmDFi23dFIRvwziGQc3GWFGP8S2uCVMqs32ajI2GX9CPeEuVcfA8uhEqII
	LjUHpMb5T4p9DHPvY41UmjxXDZ4VhjyTM02s38Cv5OPQY0xhXHl4GanJJamlSMAI
	kTe3yFzf07osh0c5AIXMml6nHdinqp8ZW9rA7T7QF/hDyBjgnz3q1j8ItvIU8yRi
	YJ4zmg==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7q633tk8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 22:26:03 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd652c0385bso6618999a12.2
        for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 14:26:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795991162; cv=none;
        d=google.com; s=arc-20260327;
        b=G59r9Cw1I4fUZMBxhg8o6tSIDBePZ7vFF/vmT+HeqQcqh6ruVU6ctP6gGVSCEymdjn
         68WoyyZDTdpl/7gSbirovALzOTK8+mbVcur9cBwIR43uRpTDJGBCB15a3iaz4nFul5Sh
         2pTlbgaa4oTxAEAwAWONN0QwXAvok/hOv7aGlYjyZaXGcYBex19FLlB4J3oR6DWalS3i
         uXu3f66z/j9+wlGh5q8+mCjSjwzm0F/c48ikolGNAU7lZsDGqECtcwtMaa0nrmTT6Ofm
         P11DNG8c9uzYpfrjyhKvVwF1/KqnqyU2QHadbEIWGHuDsgGfYvSWrqzrD0oMHDuh/hcn
         reqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ut+wB7+Ir1Gr9bvIxGVliSuU/ZAwutj++rdtdkl8udw=;
        fh=E22hnrDeFOhblX6O88lo3ne3xDOhxPQXcBK1pwgmqrY=;
        b=kwDbPk09of0ysssGMzh+V2b3iFKEDoNKsBv513AZegYswq3MgG/jzWMU8GWNstj47f
         VO0mNxdVdPq/DOJohqpsdVNInXShT73N+gYeqm30auKkYDB/9yLZ/9zt/oedU5QnqPdx
         nikCcSGxXr85VTVEFrrpSGbJNWRdenBpFS37onzYySPSzJyP0pi6Vp9iI+yPf7GsLsyp
         4Kya2JE9PgOMpkcD+eYhHYV3FrgokK8MBtPvqsHk5ACBzFESN7ygwah5aQWETRE0kWv7
         VDXvES3lrMz0oofqjWj9BWfTQSM1OIfdeTRtGOw4posCoiRGUeH5TrhF1VZlau8EKsq4
         SVog==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795991162; x=1796595962; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ut+wB7+Ir1Gr9bvIxGVliSuU/ZAwutj++rdtdkl8udw=;
        b=CUo3pMUJjzo00ipcEdVXyyqS9jOB32EoAhz5KpDy+tfiHccmgOgOEOKamZjFOr0YxQ
         BvGVUF3CrjLnwmMDV/zFGXjZjSAt7sTf0BcYYxqgsxT9avOytrfydsyyV1FHk7yduPyz
         67aMi8Q9w1SbvSbHn8pz71Ghn0mjp/H2z0o4xvF97EG3rrF2R7kFGYfxoGNtzBGqFA19
         dhxYe+CIx37Yla4XX/RbukY8ZT2i0/UXl60PefXwu+vhsdgjCizvtUbLpcJ7WpSFVT1z
         332c2TkwiMKaYQr0fF6rFuTmfZizSmMDodChCc8AbYccKmRpR8Eac3BDruPheDqcSuQV
         e+0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795991162; x=1796595962;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ut+wB7+Ir1Gr9bvIxGVliSuU/ZAwutj++rdtdkl8udw=;
        b=iUuTbRrOCTRvJEMdV6zbozlzQRnw7bk9Sj4WOGuTP4canLzuU2pyzQ/fyVe5v61cvB
         dvWplUWU8gbWzuDi5RX8lzjbzo+/B14GtiT0qsvfP0uQGq1OI5nkqpzVbJm03M2tFp7a
         ++gVigXjJTny6pCipYmmzx6xF7UOKlWAiUyppTkDWYqd7cSS4OLAPK8OAYxRpPP5duHZ
         ZQVJqTrc/YkSauNtz2wVbCNjg7VzDy6rEOSQgcjHfbAfBrIE7xx6K6hGxFjQxojx79eh
         MszAkDfRIM016ooc1quuqCkxYVucdJOwOhXulXBiL/B/Op+XFToHZPhGBu290cvDXchl
         m+mQ==
X-Gm-Message-State: APuU4Z+5CxiEQekYGwYTqT57/EJtz4dKz0EnT/aVGEO8fFCOmGpTa98L
	lGWkfLhvboFv02htlOESfE4lbuGS69v4D15Ou3/asqDV3ocv3BlEgpPdf7nXvSOXIkO/mR1Msjn
	aW1BlkNowraRBnRu24HiS7gp7yYvdkXNcADjPVUSxvxjozNHm2cYJHTSYlZ1WO0cDvXdBAA+xhC
	z3FnqgUWfQdekF4SEV3MF3h5+1dPl84h4Z0bYyDeqvFka7dzfIXoZifzBkaA==
X-Gm-Gg: AZFdTZdoZrBGDk4wnQkIFDVn8MiuuAAENQvVpjcLSHL5loLnYN07WrzU4kPJuYPzgq4
	wR4RLQZ2dNlpiz5iqQgTiEYUK9OUkeJvi9YWhe737Ps8UiNOKQ2jnOgVhmIVdeQ2mmn+HFwUzjC
	k/1Skrr2+lpJfu+cQD65gC3Pi8C0S9xdavj6epinQyrVIVzPRcE4Y5vA4kxic=
X-Received: by 2002:a17:90b:4c4f:b0:3a8:a1f6:3b32 with SMTP id 98e67ed59e1d1-3b41c9541b1mr32477814a91.38.1795991162579;
        Sun, 29 Nov 2026 14:26:02 -0800 (PST)
X-Received: by 2002:a17:90b:4c4f:b0:3a8:a1f6:3b32 with SMTP id
 98e67ed59e1d1-3b41c9541b1mr32477801a91.38.1795991162032; Sun, 29 Nov 2026
 14:26:02 -0800 (PST)
MIME-Version: 1.0
References: <20261129165751.1606210-1-ricardo.salveti@oss.qualcomm.com> <DN7YY3PX9S7P.36PORXG5844CD@pbarker.dev>
In-Reply-To: <DN7YY3PX9S7P.36PORXG5844CD@pbarker.dev>
From: Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>
Date: Sun, 29 Nov 2026 19:25:24 -0300
X-Gm-Features: Aa3M54ob6tD68angbUxYjRXENMgPPg1DNP7xf19TvRU4WDlsKjsfV4iGNtnCDRw
Message-ID: <CAA_5yot1Gbi9YBVRrd05c-tbO0hBKafieSsQMn=16=7pdYdW2w@mail.gmail.com>
Subject: Re: [PATCH] uki.bbclass: allow overriding the embedded os-release
To: Paul Barker <paul@pbarker.dev>
Cc: openembedded-core@lists.openembedded.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA4OSBTYWx0ZWRfX/dfPPOFff/p0
 cEgVRXvE/LSoX0Gkkutum8QgEkeilwzj2uhmkTmX2VbUZHp/MdzMAubYrGS81FYwU+9R2aWnhkS
 LCEoLEiT/YCfBQiBO896lU+aTSt1ebk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA4OSBTYWx0ZWRfX2HbPbF8ehnvQ
 yzfNgLfGxsgVuUna5LpeLM7XKGP6Aj3YTe2BUpefqwe24n/Yuah9nEkAz+CxpNOSonfruvJVkCI
 5HJ5IJkkbiyKOQ8dm9vAoswwJON6SEq0U3ORHVvmEifQ0fEpbQ58WqACCz1K24ldLO/01Dregob
 FTDVg6VLKuJXoct23v8LJ5l9qGRFkbiNY7Si6keER7X53OZLllQQUw3CiNmrD6fk/adZMOfSOXf
 gIxxQW4S1KxTHU4Du5lc+abVZ3fl0oYy3cZN5U+VxAe877LlYSF8mom3XU0r5T8mdnyph07KX0d
 jw12zOsRKDQK2OTkLWpcIp10f5lHvRqmr4kuZYu1XxK1aAmi4f0A1XyeSGpPQxeyE5AzxBFbPCA
 JlV9CbBcSCoBSHUuj7AzyHhiO/C0BGRQfyKEXmI+jJJQppH0q4F9ffg+bUAAZYsTOmHU0LGQfuf
 4MuIvKGMUDPSxs6l9ag==
X-Proofpoint-ORIG-GUID: uIxZNFWPOkQOGBbEdhJcnsXfI6QwGhwh
X-Authority-Analysis: v=2.4 cv=WtO+otfv c=1 sm=1 tr=0 ts=6b0ca67b cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8 a=oKoV4JMC6yoHS00s-8sA:9
 a=QEXdDO2ut3YA:10 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-GUID: uIxZNFWPOkQOGBbEdhJcnsXfI6QwGhwh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611290089
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 22:26:09 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251549

Hi,

On Sun, Nov 29, 2026 at 5:15=E2=80=AFPM Paul Barker <paul@pbarker.dev> wrot=
e:
>
> On Sun Nov 29, 2026 at 4:57 PM GMT, Ricardo Salveti wrote:
> > systemd-boot orders type #2 entries by the version fields of the
> > os-release in their .osrel section before their file names. A layer
> > that names the UKIs to set the boot order therefore needs an os-release
> > without those fields in the UKI, while the rootfs keeps the full one.
> > UKI_CONFIG_FILE cannot provide it, as the class always passes
> > --os-release and ukify prefers the command line over its configuration
> > file. Add UKI_OS_RELEASE, defaulting to the os-release from the recipe
> > sysroot.
> >
> > AI-Generated: Uses Claude Code (Claude Opus 5.5)
> > Signed-off-by: Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>
>
> Hi Ricardo,
>
> Claude may understand this commit message, but sadly I don't. It's worth
> remembering that reviewers of patches to openembedded-core probably
> don't have the full context of an upstream project and aren't
> immediately familiar with what a "type #2 entry" is for example. Please
> re-work the commit message.

Sure, I can extend the commit message in a v2.

Thanks,

Ricardo
