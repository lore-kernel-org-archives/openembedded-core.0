Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.15528.1795970385666029454
 for <openembedded-core@lists.openembedded.org>;
 Sun, 29 Nov 2026 08:39:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=e2foON2Y;
 spf=pass (domain: gmail.com, ip: 209.85.219.47, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-921318b2eb8so121361316d6.1
        for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 08:39:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795970384; cv=none;
        d=google.com; s=arc-20260327;
        b=V2gDNfCa86lud5wdpgSqQNDWH+n2dSlTSNO/7O7PPvXCb/I7q+V3s6x6GRuceuv82x
         kVfcOpryy/HakE5ukRi+CYHT/giSsjY+VtOAEW0S4bhyKOaorAjU+XkJ32kGGha3H/RV
         Tqd7lyViskJuO4FV4Pdq0zNM3F6yE4d6FIUGIkx0Y+uPCEctil8f5BR45Itj2PoN7qzf
         ty54Z/jZ0Q5u7tAcsJZZ0jtg7+/UiiVGFjZMZtjf14yQw0IA66NcJwXldYN4c1aeCGVk
         pTh/lniSXEEmbVq9ZGflKsn/1U2dMhUuGaL1Y4BnCWagZ/brBEBpcQo5jJIpbFWKdtUG
         7z2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=7Dpmv63N+4PvtSxX/z4OUyHOXn1kDc9vLSeuDaIWnJ8=;
        fh=5WqXRqI6ug1yACSoa6PHrWl4WohnUzPE95rEea745qs=;
        b=rIpgq+TSAc/PEwlDLLBey792ETnA022cNZz0EB7z7tsGKaOP3gwb8D6jxXKaAdkdLA
         jelgi2GMWcsB11ZG9id5OgqIG4Dsam/4AytciuCSBKCpZukulH1w/Q9H4Di+FH2aSyBt
         y1fukn4r4HaOhljtbyM6SyXJ5AzXW+tqhKR96TCwGqBoejUx1ygpRGzzPfP9K1h9ei5n
         03UETGJ4MKKIjyTlibI56lAi7vwcmuQfGt2Rmql8IwY2wNt87hQc3KiBbj4cfSMJbsmw
         0Cm5Rj/ELsv2jA7TAFe2LKBWqsuA/FrQ1Thon8yFB2PzDNrfERdhfmPi5fbOg5I3sehL
         P88g==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795970384; x=1796575184; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7Dpmv63N+4PvtSxX/z4OUyHOXn1kDc9vLSeuDaIWnJ8=;
        b=e2foON2Ym1z6Npr14H2/9okXrZ1a8qdyQ28CuxaPTnCo5ZEuhKX6l/EYPuHeRp3L+A
         9l1+we7T4d3c5x70g8MxWQwwQCulg07cBnrMZgZ0SZT1K8vDWOwVZ35tLbksAuX0Vmig
         rZASf0PEqnhP0f31kWHfZbOkbjZFbJTLniCL4EYT5dFENuPdUUptyxCnGFk4DFosA0bq
         XFxGpYSGB9DB0iPGp6F5YS0DZDm28SBCHfoY9DLHHo11GO9cRzZC145YX2CNflXOZ77U
         cumsP0k7alCgbe4t74MuFcPbfe+XogIJV3euQQ5oSA6HW9DR0OadmE/dQpe7J56u3Siy
         DPiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795970384; x=1796575184;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7Dpmv63N+4PvtSxX/z4OUyHOXn1kDc9vLSeuDaIWnJ8=;
        b=FryglgpIihYV+G1RrFDxO1Lka4BCkTW3D7Xobob9xdtSw84PyvprdhkBgR/j8Ep9Po
         T8lgq+wS3BlojCjzQAX8fH5LF3ucdCxgQ0XH5gTGUXbcpoFx+1K/Sp4hWHrDYZ9Q6CsS
         8+N0XqKs9cGdoZgnomD4W3CsenEad+zJ3S/3Z021x/VMml/w/8Bk+cTkg+0svRiPrNve
         rDiebDMIJwO6GNEgVKKyu4djW4YSZqMm/8KU+h0HOID6miLtrWimoen0fiqz9th1RGW5
         t8hpj3Vonm2D6vi5lWXxazGfepq0uwpNIBKUT10bp9fW/WJ46EnI5yODTV1dQ6iFtgJm
         vEGg==
X-Gm-Message-State: APuU4Z+rEIm42XSmf3b2q0BhrIrGDOvaNhhujciuMU2Aebs+LxXcrf0p
	/1Fd1HAb9UEXMFjhASBFO3HAKj/WcCVaT1s9EI5ViVsHFJP/JTCN4IMryK5xKkzLvI4KGKq0B7H
	8oh+9GAqq58XWdC58UL2JHl5Dwf2t6fJIxw==
X-Gm-Gg: AZFdTZfx9Z1BCOATCvYZV/wMJlnMchWt89pCO3HFa7ZtlrBrdBxNBRnMlGEcXysSXLi
	5e1aRlX4OqcgSDyravZ61ILNPVwmFQKSIJ3Kz89RJhvTM4bUB/R4v4JlOU+TNA6mm1PoDyQNhCK
	+5242YTu1cwoO0e2azKpl9jsNoEkItMJ7lMueJbZi/nmoThnB6jCPFMylqhURXY2qn42UTiv66u
	zzk42NfXkwpRMVvINflRYrwB1hdYESx4Mc6mqjXoe9HTw8AkpyYahxJCTsioQDUl7SOoyLczNLl
	VW5ZiljBr61pKFD0KwudLqOs156PQ1cQQS1kp/vCPqt9OChDSnvGjcGbr70L/7S6dpHcybMF608
	sLJDqycjcVcDxtm7irYrXdl6oX8AvgqW1LwSmcbpsV7c+kT466E5w9Up182ZLeqIkUOsGuoA=
X-Received: by 2002:a05:6214:4a84:b0:91c:7c53:152d with SMTP id
 6a1803df08f44-92134a60bdemr550198786d6.29.1795970384533; Sun, 29 Nov 2026
 08:39:44 -0800 (PST)
MIME-Version: 1.0
References: <20261128175629.1475352-1-khem.raj@oss.qualcomm.com>
 <CANNYZj_+Sn25n6of91V+4rX9bJYkCF6vzRF9_s7MQMbm+SccGA@mail.gmail.com> <CAMKF1spCf6DkzZ-OZRPxRe3GFDtUjxdPXgbuZqJvv1JF-_N5-w@mail.gmail.com>
In-Reply-To: <CAMKF1spCf6DkzZ-OZRPxRe3GFDtUjxdPXgbuZqJvv1JF-_N5-w@mail.gmail.com>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Sun, 29 Nov 2026 17:39:31 +0100
X-Gm-Features: Aa3M54rTl9Jwv3-7n_9EGomFcqvdnr_XIlH2hBiBbUiwRn7qe9e2_PVBKIsD8p8
Message-ID: <CANNYZj9Qv4zbObhNogYyWiJHRLP1vQj6YXqp9TqV7y=f6+0J3g@mail.gmail.com>
Subject: Re: [OE-core] [PATCH 1/2] libtoml11: Add upstream version check
To: Khem Raj <raj.khem@gmail.com>
Cc: openembedded-core@lists.openembedded.org, 
	Khem Raj <khem.raj@oss.qualcomm.com>
Content-Type: multipart/alternative; boundary="000000000000cc1ba806616cf0cd"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 16:39:49 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251528

--000000000000cc1ba806616cf0cd
Content-Type: text/plain; charset="UTF-8"

On Sun, 29 Nov 2026 at 16:54, Khem Raj <raj.khem@gmail.com> wrote:

> It's preventative since there is a v3.0.0-beta tag which is not marked
> pre-release so this does prevent the check to
> fail. But re-looking at it.  I am not too hung up on getting it in, we can
> address it when it happens again in future.
>

This beta tag happened once in 2019, and not before or since. AI invented a
problem first, and then made a fix for it.

Alex

--000000000000cc1ba806616cf0cd
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr">On Sun, 29 Nov 2026 at 16:54, Khem Raj &l=
t;<a href=3D"mailto:raj.khem@gmail.com">raj.khem@gmail.com</a>&gt; wrote:</=
div><div class=3D"gmail_quote gmail_quote_container"><blockquote class=3D"g=
mail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204=
,204,204);padding-left:1ex"><div dir=3D"ltr"><div class=3D"gmail_quote"><di=
v>It&#39;s preventative since there is a v3.0.0-beta tag which is not marke=
d pre-release so this does prevent the check to</div><div>fail. But re-look=
ing at it.=C2=A0 I am not too hung up on getting it in, we can address it w=
hen it happens again in future.</div><div></div></div></div></blockquote><b=
r></div><div class=3D"gmail_quote gmail_quote_container">This beta tag happ=
ened once in 2019, and not before or since. AI invented a problem first, an=
d then made a fix for it.</div><div class=3D"gmail_quote gmail_quote_contai=
ner"><br></div><div class=3D"gmail_quote gmail_quote_container">Alex</div><=
/div>

--000000000000cc1ba806616cf0cd--
