Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.78531.1797957104047825806
 for <openembedded-core@lists.openembedded.org>;
 Tue, 22 Dec 2026 08:31:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=Mfu5sN5p;
 spf=pass (domain: smile.fr, ip: 209.85.221.44, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so756360f8f.3
        for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 08:31:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797957102; x=1798561902; darn=lists.openembedded.org;
        h=in-reply-to:references:from:subject:to:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RVug9YRTT/a7TrEFO77PWwLNjkQHJRJGDlmd8J/a4G4=;
        b=Mfu5sN5poXUiC3N6TC1jlkleSlB+pkoHBZ5zcxT5Fhvyyx8CS06jfjhV5a0iKGAMzi
         tGCwiOA7buSXZI3NwpFspFhQ9Q7Ecx6EhRdHV+oF6ZOE2DzxeTXJmDLkGGC5TJcfGR3S
         0+CIcBWIT8iumRteBYcmcKbe3Y4j6M3Yg9pNtAdadoICXT0s/8HMWhqebaPfNEqCfntp
         5kpHKdSphd2AC17bnF1bY9RJGLCw70aG83lsTOhuMH0cvqyGtxPwxogncz/i7YtgvKm/
         edpIuucJb9RDpT32urIVt1u96l43D03oSJh4cFwhpWw1ZqvvNMpC0PftuwfZsEJdOzTx
         qCTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797957102; x=1798561902;
        h=in-reply-to:references:from:subject:to:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RVug9YRTT/a7TrEFO77PWwLNjkQHJRJGDlmd8J/a4G4=;
        b=gVbuT1hLB6j6dYK5+w5ridLhwtv0GEvykrYDv4ZPjQi3nxkOJJyxVUAVO+PN8dcLtF
         fVPAhPaiXwQOsE7oLqc3iy2ppqAzwSCbqJK7Yiq0Br8ftNbZbDmLJO/UXUW3ZpnYwuSo
         ThB9DY5efK9jF4RmZmiGG1WiAXYq6cybJiY1VrQP0G7pP6qC6g1pxsq1DZJ2OnX92EG4
         DrQJaWeIfRB5jgyq5hMyEFL0b/PFD7wch+RBAZWOoAorDd0FaUoGQdyZdJZEJm6Qm+UQ
         Vnr5uH8ol9fu+ji0o1TC6gWETaLfJrvaTdNBxJS3kmAGNJNpe/L4myRJhqLY//wx/Ewo
         6wXg==
X-Forwarded-Encrypted: i=1; AL+hErE0572grWO6kuNAORRn5+xak6pzr4nyJD+DgyNS9wsz7+u8nKxtdsFuX83ZgFvCJ8tx3VYL4Ty3GaW5UP31mEKeCw==@lists.openembedded.org
X-Gm-Message-State: AB4q+uF+DpwxrE9MxVRji4ewFfxdf1DDsLhasRrihlH7GCbXcMAzJCbo
	XPm/uaw9eyOh6MpCR8oTglkwsjYLpujWB/vaK9t+Zj+dQz6TmAbXbDWMz9oWFw1Dzes=
X-Gm-Gg: AZFdTZeaboZ9S65FJhGoBVu1ikeB3eDcHIbJ5YdzdddZwba1p6jRH2nt9c1dqBNeQpn
	S7iRRcqb5USA8NiLu1jBw2X03wyuTxfy7FOgszRNDwm6v2EWIInDxR96PDcwrNce+dDruVLJQ1t
	diXU7nkzAujTJyqX+Bkxez/7TVH0e/rAoVre9AuLpHMZImN0vUHk+0CQBxYnywWCULJPvVmvaTw
	htw0toxT/f9OgTLTUbH5VORB0HpdMt1f2bVh7DNxUenq8d1oh/rMjWLRVQbtIxlsGQJ3EnA/NBq
	KlLA6c7EVrMMBBSINz+1YlXSfrkO/mH4dwVCi6HnbBbH4Jdkgdm/4Z7l7fRHSJOk2fhlxNinPNe
	6oUI1Mx+2/KSOKl+OpFfFAoAIz4CjAWDiLWVQcgDNCpRJSUbZC0Jkt3cGBELm3UR4I3vZxw5BGp
	tZbziOPBnTHOnMfQST1dwgjUMq36nEKw09Nh6f6rjBjDsRJz0VNshna007RT+OhGEtHsr8i1cf+
	DSSW6V6xA03IWzO9zvOFXA4h4+lBazhHykMzTjK4aRAigEdAd2tv90w0SfeX+tfiBK7SFdaWPVK
	zKdN6xDcQEHZOvpMOwLw21L4eCZK3r8EBdZFNb6W22Nhr7/iJtgrFz6Vh+EMU2CT6ImjSZ1Fx5H
	5azcVnSwtzms8z13jPFJ2TxCueQZdM/ejjQA=
X-Received: by 2002:a05:6000:3109:b0:4f0:42fa:8b59 with SMTP id ffacd0b85a97d-4f042fa8dd8mr4523123f8f.4.1797957101634;
        Tue, 22 Dec 2026 08:31:41 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (static-css-ccs-204145.business.bouyguestelecom.com. [176.157.204.145])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff9af26cfsm6989298f8f.14.2026.12.22.08.31.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 08:31:41 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 17:31:40 +0100
Message-Id: <DNRELLGYRR2U.3F2W8W4DB0AAS@smile.fr>
To: <parth.kansara@einfochips.com>,
 <openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core] [blacksail][PATCH] epiphany: Fix for CVE-2026-18487
From: "Yoann Congal" <yoann.congal@smile.fr>
X-Mailer: aerc 0.20.0
References: <20261221104357.1356881-1-parth.kansara@einfochips.com>
 <DNQLEPZJV9XA.3TUHEW6LDC5ZG@smile.fr>
 <627753.1797946912724607881@lists.openembedded.org>
In-Reply-To: <627753.1797946912724607881@lists.openembedded.org>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 16:31:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253570

On Tue Dec 22, 2026 at 2:41 PM CET, Parth Kansara via openembedded-core wro=
te:
> On Mon, Dec 21, 2026 at 11:09 PM, Yoann Congal wrote:
>
>>=20
>> On Mon Dec 21, 2026 at 11:43 AM CET, Parth Kansara via openembedded-core
>> wrote:
>>=20
>>> Pick the patch from [1], also referenced in the NVD report [2].
>>>=20
>>> [1] https://gitlab.gnome.org/GNOME/epiphany/-/work_items/2897
>>> [2] https://nvd.nist.gov/vuln/detail/CVE-2026-18487
>>>=20
>>> Signed-off-by: Parth Kansara <parth.kansara@einfochips.com>
>>> ---
>>> meta/recipes-gnome/epiphany/epiphany_50.6.bb | 1 +
>>> .../epiphany/files/CVE-2026-18487.patch | 88 +++++++++++++++++++
>>> 2 files changed, 89 insertions(+)
>>> create mode 100644 meta/recipes-gnome/epiphany/files/CVE-2026-18487.pat=
ch
>>=20
>> Hello,
>>=20
>> I think this CVE also apply to master, can you send it there do I can
>> review this here?
>>=20
>> Regards,
>> --
>> Yoann Congal
>> Smile ECS
>
> Hi Yoann,
>
> OE-Core master picked up the fix for CVE-2026-18487 with the Epiphany
> 51.0 upgrade ( c3390cf400 ) and now ships 51.3. The master CVE report
> still flags it, and the affected range published in NVD has no upper
> bound. OE-Core upgrade (
> https://git.openembedded.org/openembedded-core/commit/?id=3Dc3390cf4009b8=
d202184de68f0b2f25728ae16a8
> ) =C2=B7 GNOME 51.0 release notes. (
> https://download.gnome.org/sources/epiphany/51/epiphany-51.0.news ) i
> have already sent a NVD and CNA version range update request.

Right, that looks correct, thanks for following up with NVD!

> Blacksail still ships Epiphany 50.6 and needs the backport.=20
> Yoann, could you review this patch for Blacksail based on the fix
> already present in master ?

I'd like to see this CVE marked as fixed on master first.
Either you wait for NVD to update (prefered) and ping me when it
happens, or, send a CVE_STATUS fix for master (but we'll have to wait
for it merge first).
On my side, I plan to reevaluate this patch in a few weeks on my next
blacksail series (NVD might have updated by then).

Regards,
--=20
Yoann Congal
Smile ECS

