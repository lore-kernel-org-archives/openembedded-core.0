Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.18444.1796656616039470797
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 07:16:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=M7ahj3/S;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=FGsYEdeM;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: jose.quaresma@oss.qualcomm.com)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQE4P2404968
	for <openembedded-core@lists.openembedded.org>; Mon, 7 Dec 2026 15:16:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=XVq9OL3/q5590WadWrzYu3Qw
	fdeNGnCc0Hy8d5pgQ/Y=; b=M7ahj3/SGXxySp0738yeZT6VLGG33sFrFpl5wXIC
	Z+OzxJKORDaF1gDVpbV8dDi//gWsqzxpO6qPXzgZI/jotqU4g5jRtfXX+naiAujJ
	tQmwGMctPo36HVEVhYwBgjNlFSpxrK0QC2GCYg+PnF5o3szJwt63CnEYW/Uzcsj/
	Zm41cJ97XWzJhDK6/u1UiJowNKdG7vlgNO98lNHJzwyBTDcTWWjYct2eCjkCdPmv
	IRYdCSY20RwBGP+HlWzJ1tK++Rbvy4DTcD1UAZuPW2z5ej2xu4l8nA4AlqzCiTLn
	3vHwYS6huQQrM61wKrxQGBIzHdXuyHSnGvD0fpmd1nsvNw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdpk0tcqn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 15:16:55 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94a7d3639f5so542873285a.0
        for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 07:16:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796656614; cv=none;
        d=google.com; s=arc-20260327;
        b=lyM06LYBaanrkCRzakhPp0GWt7wcfoI9WFe37eWQWeGLlCXTzhOACdNp/Ap8XZK837
         ieMn0K8shp55qhgGpAZzBnpqj00h6ETz6K8G6XZlu9hhIaxD18JCZz77DzOtvxd4ajFj
         l6geytQu2DGMOAEuKyadIFLxHf9KSopY/RyAmyKkr8kjd9NprTE3iNADxjUzA9DNzTxQ
         qApK3YdpH9dbSZ/EYfuyspc4U0lJpbGkD/Ye6DTa+439aHu6xbzBTsBflwYvOEtLz6yv
         kCLkP2Cys0qjZdc1WBaGgjesoFGXfac/GAg7bqXEou5ARo7YKYT9wxAnhHPoZiiO3zr2
         7tow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=XVq9OL3/q5590WadWrzYu3QwfdeNGnCc0Hy8d5pgQ/Y=;
        fh=5VpxgiaFCw99hmUxvV+/er63fRX0UWM338mat0ljUv0=;
        b=e4XFewR/yQjatgORhVSpIyjkiyPcKmrPBZNvrZS8vDfnKEAbf4c0BSIJbCzlohp1VW
         8dEsNZ/OYHsFOiQvtJYoOp7ktMpQ2tsVIBOnecwqNQaWPUQ5+nOwAnhfYhsscFihvEV5
         wlb08CPD8eICXseRJQioC70Y6Vc337aJHYJcoLnr3l95/rpMPG+GDKvXvYE6dzijJWlV
         clEmx2dm4iCl2NPRhGrIj8i9ovD1sx0KnZ/ls75+cXcGpapYNzwY4D6oj12II5QgCdzc
         DD37/Va9H3dYEEyUcl51qUQf9b1xrcXD5oXuP3zxmamtMfJrEneT1TlZDe+ku+0u476E
         vBMQ==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796656614; x=1797261414; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XVq9OL3/q5590WadWrzYu3QwfdeNGnCc0Hy8d5pgQ/Y=;
        b=FGsYEdeMxkI7RtovEVBv5aBMFdfWpdKRrzuuxN9+DAVRBngkjLmbfaom6YqBsuB8Mh
         gAQfFMZEtHaExJWdINmSyfxTCB/XTgG3Y7/+yk1BGktmCpfxI81RPfJnfNGkeT8KqFvK
         jIqjmafSPygSSfpKnTgFUVqr2RP1eagTl7pE4fp62syCSxhbnVJitEI2+AfbRprbEvAM
         /uZL2Ad7H99ikL3UP1wpkiRadFQ0zlkHGFZt4Ue232hdyzM9RUw7H9SFnzh2Stpp7E05
         WI4Al1CLsJUwV9cIp13439zxsHF0jug4qEkBG5EteQQ5AYE1xElvIopneuFrlPsVY7ij
         i4QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796656614; x=1797261414;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XVq9OL3/q5590WadWrzYu3QwfdeNGnCc0Hy8d5pgQ/Y=;
        b=PKjMpAVHQ3AvJhM9Sbe5Y4+WqiaxSIEfViTpUDAznJXOSjq/YxyPtlN7Otl7Qfa22d
         zAHER8h9zXCJN/cFOHZfdfOzK2d4y12/93VvveoO9IcE5pBbkrP2QJmOMp4VMyb/FvLF
         N0MTmobBC66JpLlMWjJ+NpUb2jP4MdF36P/6EJ9YY4p1tdn4QQ/ByaW+0h21HholeR0B
         /XNlUbfIHE2TigMVOMa44WuEGLTEs7xLQ+s2t8pY2r4DYQcYOH/J5AaNddDC5E7TInva
         Slf+lz2i/b7EfVY0IbshRHeODSNqt58pj5q/n7RsYYT2LNKw1d4z+o3YkuP8RMbhSpKX
         ejCw==
X-Gm-Message-State: APuU4Z/72VW1mX0dnMaJKRdbI03Qd5NrgVJDa1lxBP6YJ4L1FRgGRcDZ
	eZL215oLYJHUXQZPsx1ub8b6jzYaiApa0249Z/Xnw5ZyixYKT8V3+VkvNy0O+pq2/HN74VGuH+m
	GQUPdafzLTeiHHh+rxTUKcPHdZ2mB4MLyfBgmEzymjKSKV2c3+x6L/3fMUfijt3PkwQiu13w/GV
	5pZE9NffjST3bg1CMKjCpwJGshaHBYvtHLt7WLs2UAcSwcwm+s10iWM+KqppsjdoReTymW
X-Gm-Gg: AZFdTZdYrEnLKnfs4g3fdQ35h5xrcQf74ZzOyoy4of6koOp4tZqyr1bkiPMBm8erNoP
	se8yCHPAQcBEOJ7Ynhd1HxH0nTLfOwDO8vhXoaHpr66x+BYtmbxBx+An9EftZgDk6F3e2BiHis2
	ISpAoyln2xw24u9r5/EXPTLgPZeKsupRFr627F9cfraR34L+Fxv+qNPX8AHZw=
X-Received: by 2002:ac8:5d4d:0:b0:533:31b5:bec5 with SMTP id d75a77b69052e-55e3895f039mr161154641cf.17.1796656614331;
        Mon, 07 Dec 2026 07:16:54 -0800 (PST)
X-Received: by 2002:ac8:5d4d:0:b0:533:31b5:bec5 with SMTP id
 d75a77b69052e-55e3895f039mr161153911cf.17.1796656613609; Mon, 07 Dec 2026
 07:16:53 -0800 (PST)
MIME-Version: 1.0
References: <20261124171356.951415-1-jose.quaresma@oss.qualcomm.com> <DN9JV07LOADU.ZNFZ8JAPAQ3@smile.fr>
In-Reply-To: <DN9JV07LOADU.ZNFZ8JAPAQ3@smile.fr>
From: Jose Quaresma <jose.quaresma@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 15:16:42 +0000
X-Gm-Features: Aa3M54qKhR3XTe-3OOduQKQgp_nPoi48miF3HNtR1DluGiM-NxACfQO-6WX7mPM
Message-ID: <CADWMC-YQYXrvZwtzabyQP-E8a=KZXoV-Ov+FbqFjXOEYwX83hw@mail.gmail.com>
Subject: Re: [OE-core] [RFC wrynose][PATCH 0/5] yocto-check-layer runtime improvements
To: Yoann Congal <yoann.congal@smile.fr>
Cc: openembedded-core@lists.openembedded.org
Content-Type: multipart/alternative; boundary="0000000000003cea8f06620cb760"
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1MCBTYWx0ZWRfX5QHrOfnIqkEu
 NsZIIcMJez35HbYU+AhX0h3raz+zz/m2PnClpLRcLPPz2Sdbu8+u2LbgYzfmw1kK29Pe9eSX3j2
 tUH73D57Qlkf8hZcJBBTtImHhmNUMwcLSY29X+xtrLgnwVFe8yRNNPuooQaJvAAgBUHTsLZowxd
 /2XSfnpDoTTbxTsuGYwF+5SCU7K5l/KNMcbXBqRZfxKdStNP0lguslhdSeLxo1xhzh2K+g2i/GA
 xJQtcxr2vwUMtt73tLq6R9wdHM/uk7svS2LaMaBKPm+rNddGKPg2KUrIl3IIojTWTxzMf3y5z8t
 1Hz+b5GYkSok9EuwDOdKDsGRgIt8ipO7gk0x9/thDiSGuHq1WGCCnLxKG8PVrS3XbaH5QENsv8l
 mwVBtnrjhx5atJA4NnWx6AS7MAV/sxDbqbJxmk0GDiAyRkcHQKZ18hGl6UQbTEHy7Tiplfhq7hr
 kpYxP0i20/2qYA9XtPg==
X-Proofpoint-ORIG-GUID: YVA-zZ_QGQ9cB1P8OWjj24QoIkB8yQHk
X-Proofpoint-GUID: YVA-zZ_QGQ9cB1P8OWjj24QoIkB8yQHk
X-Authority-Analysis: v=2.4 cv=SvIFe/O0 c=1 sm=1 tr=0 ts=6b16cde7 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=UBVeJ2UMmRwCtuE3zVIA:9 a=QEXdDO2ut3YA:10
 a=QxewNnKHVKJ7mf7Dlr4A:9 a=tYxD16CzEVEp4ZYw:21 a=lqcHg5cX4UMA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1MCBTYWx0ZWRfX/NlAl8eqMu0Y
 8UFNsbxAiIFtO/HlCY79os9aUsl70hdqirTcD5XW5bbe/IocrqXL5rEAM+Ml0M+C20Rq9+OPVzp
 WEmf7wze7dPHlxWNyyeinO9acMQELqY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 spamscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070050
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 15:17:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252212

--0000000000003cea8f06620cb760
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 4:51=E2=80=AFPM Yoann Congal <yoann.congal@smile.fr>=
 wrote:

> On Tue Nov 24, 2026 at 6:13 PM CET, Jose Quaresma via openembedded-core
> wrote:
> > Recently, features have been introduced that significantly reduce the
> > execution time of the yocto-check-layer on master.
> >
> > This is done using the new argument "--run-tests" which can take the
> > values of: "bsp common distro" to achieve the same results as without
> > the argument at all. In my tests, using the argument reduces the time
> > required by half in a layer with 25 machines.
> >
> > Otavio Salvador (3):
> >   yocto-check-layer: Add --run-tests to select the tests to run
> >   yocto-check-layer: Skip initial signatures unless test_signatures run=
s
> >   checklayer: Share each world signature dump between the tests needing
> >     it
> >
> > Richard Purdie (1):
> >   checklayer: Improve debug output
> >
> > Vinicius Pedrosa (1):
> >   yocto-check-layer: don't skip entries when dropping invalid layers
> >
> >  scripts/lib/checklayer/__init__.py     | 31 +++++++++--------
> >  scripts/lib/checklayer/cases/bsp.py    | 15 +++++---
> >  scripts/lib/checklayer/cases/common.py | 20 +++++++----
> >  scripts/yocto-check-layer              | 47 ++++++++++++++++----------
> >  4 files changed, 70 insertions(+), 43 deletions(-)
>
> Hello Jose,
>
> The exception for feature inclusion aside, this must also be in
> blacksail before being considered for wrynose.
>
> Specificaly, commit a72b58e99fc (yocto-check-layer: Add --run-tests to
> select the tests to run, 2026-10-19) is not on blacksail.
>
> Could you send the equivalent series for blacksail? (some patches are
> already there)
>

HI Yoann,

I sent the same series [1] to blacksail; out of the 5 patches, only the
first one already existed.

[1]
https://lore.kernel.org/openembedded-core/20261207151158.1782-1-jose.quares=
ma@oss.qualcomm.com/T/#t

I will resend this series again after the [1] integration.

Thanks

Jose


>
> Regards,
> --
> Yoann Congal
> Smile ECS
>
>

--0000000000003cea8f06620cb760
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Tue, Dec 1, =
2026 at 4:51=E2=80=AFPM Yoann Congal &lt;<a href=3D"mailto:yoann.congal@smi=
le.fr">yoann.congal@smile.fr</a>&gt; wrote:<br></div><blockquote class=3D"g=
mail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204=
,204,204);padding-left:1ex">On Tue Nov 24, 2026 at 6:13 PM CET, Jose Quares=
ma via openembedded-core wrote:<br>
&gt; Recently, features have been introduced that significantly reduce the<=
br>
&gt; execution time of the yocto-check-layer on master.<br>
&gt;<br>
&gt; This is done using the new argument &quot;--run-tests&quot; which can =
take the<br>
&gt; values of: &quot;bsp common distro&quot; to achieve the same results a=
s without<br>
&gt; the argument at all. In my tests, using the argument reduces the time<=
br>
&gt; required by half in a layer with 25 machines.<br>
&gt;<br>
&gt; Otavio Salvador (3):<br>
&gt;=C2=A0 =C2=A0yocto-check-layer: Add --run-tests to select the tests to =
run<br>
&gt;=C2=A0 =C2=A0yocto-check-layer: Skip initial signatures unless test_sig=
natures runs<br>
&gt;=C2=A0 =C2=A0checklayer: Share each world signature dump between the te=
sts needing<br>
&gt;=C2=A0 =C2=A0 =C2=A0it<br>
&gt;<br>
&gt; Richard Purdie (1):<br>
&gt;=C2=A0 =C2=A0checklayer: Improve debug output<br>
&gt;<br>
&gt; Vinicius Pedrosa (1):<br>
&gt;=C2=A0 =C2=A0yocto-check-layer: don&#39;t skip entries when dropping in=
valid layers<br>
&gt;<br>
&gt;=C2=A0 scripts/lib/checklayer/__init__.py=C2=A0 =C2=A0 =C2=A0| 31 +++++=
++++--------<br>
&gt;=C2=A0 scripts/lib/checklayer/cases/bsp.py=C2=A0 =C2=A0 | 15 +++++---<b=
r>
&gt;=C2=A0 scripts/lib/checklayer/cases/common.py | 20 +++++++----<br>
&gt;=C2=A0 scripts/yocto-check-layer=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 | 47 ++++++++++++++++----------<br>
&gt;=C2=A0 4 files changed, 70 insertions(+), 43 deletions(-)<br>
<br>
Hello Jose,<br>
<br>
The exception for feature inclusion aside, this must also be in<br>
blacksail before being considered for wrynose.<br>
<br>
Specificaly, commit a72b58e99fc (yocto-check-layer: Add --run-tests to<br>
select the tests to run, 2026-10-19) is not on blacksail.<br>
<br>
Could you send the equivalent series for blacksail? (some patches are<br>
already there)<br></blockquote><div><br></div><div>HI=C2=A0<span style=3D"b=
ackground-color:transparent">Yoann,</span></div><div><br></div><div>I sent =
the same series [1] to blacksail; out of the 5 patches, only the first one =
already existed.</div><div><br></div><div>[1] <a href=3D"https://lore.kerne=
l.org/openembedded-core/20261207151158.1782-1-jose.quaresma@oss.qualcomm.co=
m/T/#t">https://lore.kernel.org/openembedded-core/20261207151158.1782-1-jos=
e.quaresma@oss.qualcomm.com/T/#t</a></div><div><br></div><div>I will resend=
 this series again after the [1] integration.</div><div><br></div><div>Than=
ks</div><div><br>Jose</div><div>=C2=A0</div><blockquote class=3D"gmail_quot=
e" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204)=
;padding-left:1ex">
<br>
Regards,<br>
-- <br>
Yoann Congal<br>
Smile ECS<br>
<br>
</blockquote></div></div>

--0000000000003cea8f06620cb760--
