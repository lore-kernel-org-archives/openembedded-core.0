Received: from mail-ua1-f49.google.com (mail-ua1-f49.google.com [209.85.222.49])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10490.1795942959872009554
 for <openembedded-core@lists.openembedded.org>;
 Sun, 29 Nov 2026 01:02:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=vwrdobCV;
 spf=pass (domain: gmail.com, ip: 209.85.222.49, mailfrom: alex.kanavin@gmail.com)
Received: by mail-ua1-f49.google.com with SMTP id a1e0cc1a2514c-99e0db26c4bso2709085241.2
        for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 01:02:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795942959; cv=none;
        d=google.com; s=arc-20260327;
        b=M6TdoNCGpAhKRTtnP7LZqSXqC9AX/83dLdCR+CclX95NleqYjezDOf1OszkpEqPK1v
         jOIdT39TJMXKeD7BaAr+itJSxFfekELW5ubdpmxF22jtPchSJV190R/zP0w1R+rIurel
         MByY3+tGdlYJZ3rrsqGXDzFu6EcmmeTIV0Fl7yjpWwQnAeVspYMgf1bVjsb1KLPRwsCI
         zNpqNsW4ak3dDhd/LJZ9FzEDJu/Toc4udAP2x10+OnJ+dpEtpfsGl7at1uQI/yIksk0q
         jtfs6bW3AlkWEluOxVwTjqz15hS9kh3E/eYlyYiLp5rNYRjXs9X+m05brgg2IFNTxpb4
         dnbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Lctc+7C8hkheEgEYdGVFf1khdPNK7hs+hbqCZ8ccph8=;
        fh=IIGSP5ttPxX7XJ64L4z1vyaY/NOPbSfkk2ig8BCb4Ag=;
        b=huMBwU/UzrWGSq4AjvTWEE/sYZLy9SAs7x0bUlRTUhYMZuVFmkbnD8kg1wgBe/Gg2B
         ARhMSfj129ZQalNRTz/7hjH0kC/xq16Db2zuEoSawaHVR0K7gHcTzDkz5Q52MU1aQe/P
         pXohpGfgjotDbZ5nICwQgvtEe7EUFZm0RQIVrTlMaTGM0q6vVB8dJg7QyvG6kZdnMOxK
         OOipUAefXAwpv9Gz61fD8reA90jPXHD2sBE8U4HAz3D3uPjq1ZyIGS+hbEk/+AjnaygZ
         I05OMNqFp19tlzAUbIxixP/5IlBUFJc5MGqBxjS10qINAORF7xAGoyvvMoehaNRrbxI4
         Pmsg==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795942959; x=1796547759; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lctc+7C8hkheEgEYdGVFf1khdPNK7hs+hbqCZ8ccph8=;
        b=vwrdobCVIjVh3QNjTokyx7WGxCsF5dnaF66HATc/5ghTUmrCBLcjPuSEHGyt6RywVS
         n2anCyZIgnndtkYhDWvgczBu7FZUzObiXcZpfl7yhHvIZdUVe9CdWue8VoBM0Tq3oiqH
         oiqkWez5aOveSK9InY3bsGW2dMJdCjrOrUIHk6LbRndpeLAPQ54FEsJFV4eVTS18iODY
         BVZzVnGXN1CiUqXiXKqGRG/a4PXK7+8J14gocxuuuxR8BAmm/LSmirpmIARaKjTXfvpb
         MjuUSkfZfXKvxjUaPnxmkFm8qle6VoGXAOlY3Jui2dX2/cRZ8hFXd00buxewavW1boU7
         31Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795942959; x=1796547759;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Lctc+7C8hkheEgEYdGVFf1khdPNK7hs+hbqCZ8ccph8=;
        b=xT+2ka90ccrtkMl60qqfSi3AQJ8Ga+4gyw9AdXYHcPuGT/BSd0Udr5P+f2AOPZmmvy
         lYQeh9fOP5knqBHPCdum8ER8ePh2EITgXICoa2ARBvFwQSXCT5wBxlZsy1oAoLQveL1Y
         /4r40Z1UVptM5qgmhMROeZkupNFWC4AYxnqjLQygpeRxeXWbFk2D6wOsiQV/hRcK9fri
         NW+ZApaTpjdrrXen8eY7Dh7B+Nk7WeBB9xqT7tV+6t9BL8LmdWUvJ+kN85yaxe+DcuMv
         8QzEWQBBjxG9bdSoRtX5td6Z7LM2owi7s7otbpzmai6gLs4dO1Sv5lRfgP2kLCtcDTG5
         cQ4w==
X-Gm-Message-State: APuU4Z8GGc1rFuXeni8jRRu7Y/iLDA/zkj2BqwiZTwYfwYHZWI3gJacL
	zvcTH9iM+XHD1XvFHE4NtHaRPcNNabDeckICUpXPReH2SxwOGl+B96xS+8oB1DjxcqaCeRkoUpe
	fOxDCnVQuQDx2Fs3qkEZAjD9OmQaaTEY=
X-Gm-Gg: AZFdTZeMdoUkVjZvO5rDcsIAZrHV7Ky+c5zzCVKUpeQQEmHyfCFTogdRx3EfcZCSztI
	fO1wb1HdxL6VQPqxetGFDVI5BXgvyg8kSopbXYahFy27EpdaAVKP9lMmYTaWK5lp+GuVdP839t4
	ibf/JhoSGnwmnGxw4HNiReMnVg/fktlkOgr+IobSb35OENDUSI5zgMJqGqp1FO+HU3anvSf78HG
	H4wp1l4KgKXQdc6k5bcEkiebQUUDNWZQ91w576NbKSw4l4f2VWIOwI4neJhIXxhg6au3QxKoMVT
	rgegsUukSHenFWrlcKzJSgNyEB3Wr7NfWIc+Zz7CY8uWtmd+h/Wnz+YqLSh6c4vCiq42X5XuErT
	0+PM/umr8LZAgup1lHy72PGIQP34sTtC3IhZeBhpdMgG5s+DXB9WfcbtyyMze/mJc1+XA0sk=
X-Received: by 2002:a05:6102:4414:b0:7c3:68c9:d24b with SMTP id
 ada2fe7eead31-7d739459e90mr14509703137.17.1795942958513; Sun, 29 Nov 2026
 01:02:38 -0800 (PST)
MIME-Version: 1.0
References: <20261128175629.1475352-1-khem.raj@oss.qualcomm.com>
In-Reply-To: <20261128175629.1475352-1-khem.raj@oss.qualcomm.com>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Sun, 29 Nov 2026 10:02:27 +0100
X-Gm-Features: Aa3M54qd4BxBnjoe0gpya-aCjtMVB6UCmnqMmte3p2UjawCRAa4wzd2nh0prHyk
Message-ID: <CANNYZj_+Sn25n6of91V+4rX9bJYkCF6vzRF9_s7MQMbm+SccGA@mail.gmail.com>
Subject: Re: [OE-core] [PATCH 1/2] libtoml11: Add upstream version check
To: raj.khem@gmail.com
Cc: openembedded-core@lists.openembedded.org, 
	Khem Raj <khem.raj@oss.qualcomm.com>
Content-Type: multipart/alternative; boundary="0000000000001443a30661668e95"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 09:02:50 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251519

--0000000000001443a30661668e95
Content-Type: text/plain; charset="UTF-8"

On Sat, 28 Nov 2026 at 18:56, Khem Raj via openembedded-core <raj.khem=
gmail.com@lists.openembedded.org> wrote:

> Only consider vX.Y.Z release tags.
>
> +UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"


What issue prompted this patch? Upstream has only vx.y.z tags, and the
existing default check is working fine.

https://github.com/ToruNiina/toml11/tags

Alex

--0000000000001443a30661668e95
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr">On Sat, 28 Nov 2026 at 18:56, Khem Raj vi=
a openembedded-core &lt;raj.khem=3D<a href=3D"mailto:gmail.com@lists.openem=
bedded.org">gmail.com@lists.openembedded.org</a>&gt; wrote:</div><div class=
=3D"gmail_quote gmail_quote_container"><blockquote class=3D"gmail_quote" st=
yle=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padd=
ing-left:1ex">Only consider vX.Y.Z release tags.<br><br>
+UPSTREAM_CHECK_GITTAGREGEX =3D &quot;^v(?P&lt;pver&gt;\d+(\.\d+)+)$&quot;<=
/blockquote><div><br></div><div>What issue prompted this patch? Upstream ha=
s only vx.y.z tags, and the existing default check is working fine.=C2=A0=
=C2=A0</div><div><br></div><div><a href=3D"https://github.com/ToruNiina/tom=
l11/tags">https://github.com/ToruNiina/toml11/tags</a></div><div><br></div>=
<div>Alex</div></div></div>

--0000000000001443a30661668e95--
