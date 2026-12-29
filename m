Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8887.1798559924113913101
 for <openembedded-core@lists.openembedded.org>;
 Tue, 29 Dec 2026 07:58:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=a2zd3qm7;
 spf=pass (domain: gmail.com, ip: 209.85.219.47, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-92679414c12so23921196d6.1
        for <openembedded-core@lists.openembedded.org>; Tue, 29 Dec 2026 07:58:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798559923; cv=none;
        d=google.com; s=arc-20260327;
        b=amM649+Zf2sxdgZlGycj2VN7xSNoVvnwoYlZiRYjSIIhuSyqBlmYXzPmWtUUkUnAvz
         8e0TlqbTQgGowPtNCHmfpgcDBUWwzD/mFwxef/5cfxKtnd5s5oybGvMPWDHfPGF+/uST
         KD5wFYnhmZCb0YEwhaW1YAwUJMrbZ/hoZTsM6qrc1Fbc5bgbPLULfMtWwB2N7sVb4BAZ
         ZZLTIb+45g25FVykXOIBam+sJWYavuJxE25V5LPZ3mocWYL2IQVemnJ1E2J193MQ66N5
         ZL/saobNnQDqwBiVcf6kX4hjWID4uXNSZiOMjrl+bCGl//jNKLIEv+uY+6KkuTBbCXqJ
         b0XQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=2j5g2PTJgN379bj2tt3nOpOfXLFy5z6atR9UsQMZFR0=;
        fh=XeXj5+/v3m4UkpeupGQ/I42px88bMg1n2vDFjI1PYlg=;
        b=LQUkm3AoN7+/CE/C+3vII07SPZ86zI2g7x11Jie9hvm1r/Ey3m1BuZT9nrZdY08rzG
         vsCsblesms4LNBR+K9wJYZE0LuTASyJ1fwAEKpNm5b9L8A3MHsW8iknt5ma2Og8OYeGY
         wThXX/tPpQz9tNc9d68o/SuaW7iQ+GOCni9O1EBL9Eju2gJmJpe6klyR4QAZ4Dy/zqAG
         UkTDNWI4YTUrR3LJSOagIoyIt86HlEb14j5Zyh3abN+bMI3PsHcUWvkgO21/c7K/IxC4
         nuwLA3VF3ZcOu6lkK4XHVbcCpVAdveDE3OtDbgzk59RTxZuI6ok9uqs5XZdIitSV1lni
         2JDg==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798559923; x=1799164723; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2j5g2PTJgN379bj2tt3nOpOfXLFy5z6atR9UsQMZFR0=;
        b=a2zd3qm7zHm8bG0hUgwj7AoGx8H95pEvC8i8a2cfI99WSGzy/e24KCS/UFPXu558gH
         NqxoxQp0W1Vv0dBS2Y+PxxQ4+0kDey/qlHmGFDxxj/r5i0Jxg2ek+7wL/oPcTrRYXq0v
         oOUfqVrZVoLYk72ykGR/8nIlMr3jIS2rPnTowCm5Wwsrgm4g9hGJ3R5e2ZbNkBb+62MV
         q4gkqBxf9eCcVYvCilaceZCxb52661bZqd9tZ1wT9lPkzPkzEQC3TcbtN0Xyqt20dp+D
         yiwT6Dd9FJ0YcQEBfofF6NC0HFK+j6kMlyOjVA93Tm/7FtBBTHYxwrATvVWmlm+iHsgI
         JCBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798559923; x=1799164723;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2j5g2PTJgN379bj2tt3nOpOfXLFy5z6atR9UsQMZFR0=;
        b=LEXheFTw00CLr4K42oN4K9eYWtpBgJG2Hd8sDyf+vqI/dJ/dKsSoLfOVE4Fe7WOhGA
         vUmnoFScIG6Y96hazhMHPdQB/NkUPlODMneg4fJ/MyoIf1FeSXMf1SFQYtXKpkiGP9Og
         PGVbMedkZJAKlGnojn6hWxGR2YPykdjewAHwO10Qjingb4q1il8UU6n8X/JpbXIv05NI
         sDk33DEU13L7JG/1Yy9psGN0Z8XQpRarPAFvvVaOofTLS2kXPNSHcTziOoZdP+I1byv9
         bXvlQaTyhlY2ZkkIYK28+08YwtNDVu/2gfuxY+QVkLVyOvhxvc64Y/3yo9C8+cbhQEPf
         7fTQ==
X-Gm-Message-State: AB4q+uELipr8wn97o9oZjc+SYXGxcRLtHWHlPqLb1sJbsu8PZ4xcCoI5
	I1emxtXEtnv4nhjDgsTJ0nmFDg1abqDj5X3pMHQXaM1WpHzphsuxz2FlVrUA/yXKM3ir6HIOgOH
	C07pvhrpIGW0S2BolxVqJiRRvQhC/Fos=
X-Gm-Gg: AZFdTZe2AMs3S+8KhJEjHfCI9k8LnfrDc9xs1Gs21W4ZaLd4MBYow9z4HQc8y2fkJs/
	ul0eZZ0PZLFWyJlk2ArPHECKup7loPfH4IeO4a16xj590mav+TSa3eA6O0CVPEkyXDQRgydgKDH
	An/i78H3GfCII8dvS3wPBDl1vY08Pz79ZKQwMFWkqlVWSZVilxmkd8djQlZEyULUbWM8EDRZhxz
	NRfKTqDBwsNwGiS9h6ZsPGYWTbEcyxjMRsj1WdzMNOkIRY+boTnwHZOOAfAAe8mbTzcO1a20aOi
	26AAr/b2RtzebXcipvQ+g5A++zz0bqF9aw6kWsVvQLo/5s+AkII2byDGVPgnoZjKOZvrWau035q
	P0I72YgHFG5K8KN0opqkuamGvlpiff+s7L38fD1Ck+Czmlz4zCEJc/MD1ljoTxWaVH8PbMIZgh4
	hKghkQf5uLyaLaL5Pz1jaAEmmDb3vzv75kjvMeapwTK2zHU5GzgAna
X-Received: by 2002:a05:6214:43c2:b0:924:8ff4:9218 with SMTP id
 6a1803df08f44-9249fcbfbebmr425844336d6.35.1798559923149; Tue, 29 Dec 2026
 07:58:43 -0800 (PST)
MIME-Version: 1.0
References: <20261217201203.7-1-bbnpreetsingh@gmail.com> <20261229014057.7-1-bbnpreetsingh@gmail.com>
In-Reply-To: <20261229014057.7-1-bbnpreetsingh@gmail.com>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Tue, 29 Dec 2026 16:58:30 +0100
X-Gm-Features: Aa3M54rZvrV2wOwVY_2BdlLJ7fQ8aG95Em0Gw2K1wLju0ajkts_OeJCqUh7rU-E
Message-ID: <CANNYZj-BcncPCP90Nr2JFGR0WwPqscakKoKgw_030AUmm1pTSA@mail.gmail.com>
Subject: Re: [OE-core] [PATCH] lib/oe/package: allow wildcards in INHIBIT_PACKAGE_STRIP_FILES
To: bbnpreetsingh@gmail.com
Cc: openembedded-core@lists.openembedded.org
Content-Type: multipart/alternative; boundary="00000000000053a03e0663c7dd10"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 29 Dec 2026 15:58:47 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253800

--00000000000053a03e0663c7dd10
Content-Type: text/plain; charset="UTF-8"

Please be mindful of the European holiday season, everyone is mostly away
from the keyboard for a couple weeks. Things will get moving again next
week.

Alex
On Tue, 29 Dec 2026 at 02:41, Baban via openembedded-core <bbnpreetsingh=
gmail.com@lists.openembedded.org> wrote:

> Gentle ping on this patch. It still applies cleanly to current master.

--00000000000053a03e0663c7dd10
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Please be mindful of the European holiday season, eve=
ryone is mostly away from the keyboard for a couple weeks. Things will get =
moving again next week.</div><div><br></div><div>Alex</div></div><div dir=
=3D"ltr"><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">O=
n Tue, 29 Dec 2026 at 02:41, Baban via openembedded-core &lt;bbnpreetsingh=
=3D<a href=3D"mailto:gmail.com@lists.openembedded.org" target=3D"_blank">gm=
ail.com@lists.openembedded.org</a>&gt; wrote:<br></div><blockquote class=3D=
"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(2=
04,204,204);padding-left:1ex">
Gentle ping on this patch. It still applies cleanly to current master.</blo=
ckquote><div><br></div><div>=C2=A0</div></div></div>

--00000000000053a03e0663c7dd10--
