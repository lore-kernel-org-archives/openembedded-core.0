Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14396.1796306468003541520
 for <openembedded-core@lists.openembedded.org>;
 Thu, 03 Dec 2026 06:01:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@foundries.io header.s=google header.b=k9wRduez;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: foundries.io, ip: 205.220.180.131, mailfrom: daiane.angolini@foundries.io)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DmmKU3803103
	for <openembedded-core@lists.openembedded.org>; Thu, 3 Dec 2026 14:01:07 GMT
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb1y7a6ju-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Thu, 03 Dec 2026 14:01:05 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8a06750c74fso10799480b3a.0
        for <openembedded-core@lists.openembedded.org>; Thu, 03 Dec 2026 06:01:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796306464; cv=none;
        d=google.com; s=arc-20260327;
        b=ZdTGMHXrj4szwUIqn/ZVJUp5ukjkeoeTOL9UsICt8GCZ96R7CXbCJULJFvosLMTWhx
         JhIKOeurRMivrFmOlXsGW6qXaAQiZe01V9moJIeRqAFApvXSc9MLWhgVK5UG3CqR6qNU
         4A2UnaT7HqGgXO4WF8cwWuXMDvFVHvaiMQZXzn/nBglUKhmC9zfSSl28aaJ80S0v+Efh
         o+rlKlG2avtaPvRiPtiYhZ3V70Zb6gYgMH/sSFTXthV4s7XvOVH98g+8U3IkZVXkQvFt
         cax9wZ3l15auBQ0HXiP9mB7np24M4YIN2+k/aIYmZLU88kLHKJZvrX0nVSd4++qL5Mm4
         x/Vw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xcp4stdX96em87jxjaTKGDLdW73TCEsY8wvCHTE4biI=;
        fh=8AKrm1FZ7V3wyFZvkiUsUtJn/M8cZaRkOG+aLQbV8Cs=;
        b=ZdDQfG3dND2CfG4PciNh7ptGlyYIeAZwymBI2tJgrXMZdPKK3ummRUPelPEQpjZoVp
         EQMnty0OupoRHWicvxaOwHtvh8YJbpqyRrm6UQx6yVK9MZAOtISpXAvipxNqkWolUkqe
         28Dn0RTww4OQ0gYmdWwCs1BEa7UIlZwPazyC2J+yb7UpjhXbvdPFD3KZOx9gthRFVKQK
         6l7cNxsHaq1AIgDp1DG+9t6DQbTKi6MTWlEClvgDFm26AG822roZzfwiGG5+i9hButB+
         DAY/ZuiFwOkEuFqJ63mIcmFWdvjHLZ2sVn5Ohx5wJ7UhqMiBcWcD/kkrUK/6zzxnskel
         4mMQ==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=foundries.io; s=google; t=1796306464; x=1796911264; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xcp4stdX96em87jxjaTKGDLdW73TCEsY8wvCHTE4biI=;
        b=k9wRduez7PpsS5AP9mUv+6tS/SECDF2Q4nEjULo0nZVlsmlfAEDGVMG3TyI0cY+S7U
         hArnAHYjI/vazSc/4fy16e9orFKmLJT6J12BBGr6mU1hNN/G0cXW7s9TmiJvkOVtLYSf
         TGGTtu2F3DSiIM6mxRL+bSE71xey58NX2ZvYsHZVCvwvYk7rDsjtYyqaFhR45TZkiHi9
         s+XGGAqkNJJQVXQvt7pBPnMrHxE3k6BWcGmUd+7pnB1cRUgY4FQuR3ntukVQmnhhf3Y0
         w8Ky8fAkdTM6N9ZdUR5zkdcFEMVvjEoTobHLqHI91ekGHUD7W5a0/pjVTwFwVXquOiy8
         rv1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306464; x=1796911264;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xcp4stdX96em87jxjaTKGDLdW73TCEsY8wvCHTE4biI=;
        b=w/DdEOluSns7//hMVyb+ZqrhSAy0M33kXLPJa4zaGVnE0/fBn+Ntc/GFu8Tb5s4Wew
         OqfPfq6fqzFUcUdrevwzMVx2oKvqF7Zws83pq69zfSr+Rv2X7ElbxJsHBEJ0OoP2ro0V
         Ev7WYKjJhD/HYPldUNqixlMFPnHzdz0KPPzEaP5umbe8rYUagvWkzbvEQVIaaRgXzkzC
         kXtyQyFq+FMiFlgIzhqw+0p/GGY2huL4N66P+Q0xtQh3JCYdjEYGN5EQKoTiVVDGIdjw
         GdWfb7/4Kz6xrYPylHWSm7nR/sIu+rgzg+bVgkWWLmlYa1a1a1w/mzeKfKMfYfaQDUBj
         WG+w==
X-Forwarded-Encrypted: i=1; AL+hErGUlNw7QcztvBBFaqUN7//ZwfzPQBdnb1cmnTM/9l2uAf86g71Fs28lyPkqMKH9708Te6LIhP/HEWcytyYBPOOO3Q==@lists.openembedded.org
X-Gm-Message-State: APuU4Z+PiMW9+VzXJ5mrsTeCB1rmNuIYAbPsnok0Uea7Rhu8GTDziVRJ
	P5+LfKfz/Q8srB8VxKSVZJIVsYZp3pnGlM4e1qOp+I0Iu/l1IHLZClFUNVe1bV6ZsopFbvPmYE6
	gVYv2801Or4bIEco7LKxdtRfIpuhJFhQ5OsfOyIlqBjP/448Ve16rBUjC0/8OcB8t6iQWupa8qg
	XPAEk2dUHIZBhU2nC94eUu/lrayWahAG557VxJ4Pvj2Wkyng38pNhAeFnB
X-Gm-Gg: AZFdTZdVKHCi9wljcKfm9ogwJujgtvWVbQODK9sajrc9dCSD/0WO1v8dyk5XVzgV+5g
	w9LKTYBZRFX48dwnQ7063gdSNaWYkp/PiWOlfts1c50DXkAolPeuC83yolwYffVKPWMxr3Pk/eC
	kEooW1WcgXJW0c7PFxNyhFHcUJdUHA3wRmNqBM6FRhbQPN6uBYgfHLQDtDF+PIVzFwIXr1u5iT0
	mfYvE2op9o2lXISc+fHm1/8hPtNWC7F0yUkTOSMdZzaK6ZepSZqtbQXkgn7yi7gPZRW9eOztT/J
	3tJRLpI=
X-Received: by 2002:a05:6a00:2451:b0:899:27b5:214e with SMTP id d2e1a72fcca58-8c87c38b7c8mr41573149b3a.30.1796306464048;
        Thu, 03 Dec 2026 06:01:04 -0800 (PST)
X-Received: by 2002:a05:6a00:2451:b0:899:27b5:214e with SMTP id
 d2e1a72fcca58-8c87c38b7c8mr41573105b3a.30.1796306463455; Thu, 03 Dec 2026
 06:01:03 -0800 (PST)
MIME-Version: 1.0
References: <20261127152712.3705004-1-daiane.angolini@oss.qualcomm.com> <DNB2D9LL2ORC.1JUWTW3G655W7@bootlin.com>
In-Reply-To: <DNB2D9LL2ORC.1JUWTW3G655W7@bootlin.com>
From: Daiane Angolini <daiane.angolini@foundries.io>
Date: Thu, 3 Dec 2026 11:00:51 -0300
X-Gm-Features: Aa3M54pqokRfwu0DmVBHHLspyGMdyiPA8Xa3nKTd5w1Z5otIAdROCF3ofN9f_Zk
Message-ID: <CA+HEL7-UCOFi6J4dcm-Q4oms4L40oGX-OHsdyC74joaHXPOjoQ@mail.gmail.com>
Subject: Re: [OE-core] [PATCH] meta/conf/fragments/yocto/rm-work.conf: add fragment
To: mathieu.dubois-briand@bootlin.com
Cc: daiane.angolini@oss.qualcomm.com, openembedded-core@lists.openembedded.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfXwitKEPW34Vwm
 PwUKx12gCJNfsTGNAfHtOjuR3YXg5qkNxrXyRe/9tOti6ONWELNVdVRGawVfbQ7bOhmjKai838p
 2Sigx0kzcYDyqTvQoFap2rl1D/DusaEPxsrxgoo3egNfxajDiI0rbOPr11RQIndZQVPcZkoKzZ4
 B5Kb+9oiDgffHbIqIJD/x26gSG+53TzhM91clQWdoCgXW4AqTJLaJWGQIWlNb0CMPtmGAoOGza9
 QIwF/2tB8NDQmxG9M/SToEuzQU217pWgyqbfpsj8dQi+ySS6im+mr1d+KdSHuJLAhnWKY5Z56ub
 p+TpLQgodDlmRItLPm/X0cjKmrnSZEQd8XtZ42bZInYBU/BIAM3DfLp5CvbGjxTft4f7zen0tRw
 UCy5w/1IB0bTycm4yL+3jdwo2hwnlGQkqkXX8igbJMcjOovtlNuihqLHsgU5STZnwwkw5gZ8hpa
 7yqEztuDAz5zkbh/vBw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfXz/6TJOgCANt2
 +aNNpINDGcRYI9Rue8o+zgpYr+eK7xasMtbDT0mzDBB39youODZ2ypTvl9vybr6iFlxzzw812OL
 R21s7M2sDsjumxWWNAVqZEuqF+nBDF8=
X-Proofpoint-ORIG-GUID: PmLpc0HjaXVKbfsj1J8695fCCaVlfszz
X-Proofpoint-GUID: PmLpc0HjaXVKbfsj1J8695fCCaVlfszz
X-Authority-Analysis: v=2.4 cv=a+elZkSF c=1 sm=1 tr=0 ts=6b117621 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=9UA2AVYIz8kA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=P-IC7800AAAA:8 a=Q4-j1AaZAAAA:8 a=EUspDBNiAAAA:8
 a=bvzbu3CTigYeIcYe9rMA:9 a=QEXdDO2ut3YA:10 a=2VI0MkxyNR6bbpdq8BZq:22
 a=d3PnA9EDa4IxuAV0gXij:22 a=9H3Qd4_ONW2Ztcrla5EB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1011 lowpriorityscore=0 adultscore=0 suspectscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030054
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 03 Dec 2026 14:01:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251890

On Thu, Dec 3, 2026 at 8:34=E2=80=AFAM Mathieu Dubois-Briand via
openembedded-core
<mathieu.dubois-briand=3Dbootlin.com@lists.openembedded.org> wrote:
>
> On Fri Nov 27, 2026 at 4:27 PM CET, Daiane Angolini via openembedded-core=
 wrote:
> > Add a fragment to enable rm_work with bitbake-config-build instead of
> > adding it to INHERIT in the conf/local.conf.
> >
> > Tested by enabling and disabling the fragment.
> >
> > AI-Generated: Uses Claude Code
> > Signed-off-by: Daiane Angolini <daiane.angolini@oss.qualcomm.com>
>
> Hi Daiane,
>
> Thanks for your patch.
>
> > --- /dev/null
> > +++ b/meta/conf/fragments/yocto/rm-work.conf
>
> We did discuss this during the patch review, and we think it should be
> moved to meta/conf/fragments/rm-work.conf, dropping the yocto/ folder,
> as this is not Yocto specific.
>
> Can you send a v2 with the file moved?

Thanks for the explanation. I will send the v2 asap, but it might take
some time.

This is the first fragment I'm sending from a list of fragments I wish
had existed when we were writing the yocto book. So this is also a way
to understand what the community wants from these fragments. I will
send this v2 and prepare the next patch fragment on my list.

BR,
Daiane

>
> Thanks,
> Mathieu
>
> --
> Mathieu Dubois-Briand, Bootlin
> Embedded Linux and Kernel engineering
> https://bootlin.com
>
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#251886): https://lists.openembedded.org/g/openembedde=
d-core/message/251886
> Mute This Topic: https://lists.openembedded.org/mt/122474753/5992125
> Group Owner: openembedded-core+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-core/unsub [da=
iane.angolini@foundries.io]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>
