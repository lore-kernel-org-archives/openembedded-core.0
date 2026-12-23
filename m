Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7628.1798020651412566100
 for <openembedded-core@lists.openembedded.org>;
 Wed, 23 Dec 2026 02:10:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=l8RY4lYe;
 spf=pass (domain: gmail.com, ip: 209.85.219.50, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-924912b2c25so15786566d6.2
        for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 02:10:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798020650; cv=none;
        d=google.com; s=arc-20260327;
        b=bhfzFS7XRokmTcJ6tTXFCgFwAZHRXMH70MlnJ2sKbP79x6irMu8HAoBBorZu7cq3bD
         7w3doAt8byTyc85QZAshtwMO1v90TJCs3R6SHnDU4ZffAxG/7V/wIwCFM7hXfsRReJ1u
         w1B8NJSTcyjsDPz5YLyDKpHjHbSwvd5LI5m2nqyQccQcsYbW70ochla/R1OD7tPns2xY
         /qVQ3UEyZk61GLVG3qvGvcbxT8Fqufq8piSnT2SJgC83rL8KeHlB2/w5QzBiNnGQel0X
         zX2c0f/AP9+TLTSzy5Ancs8AsCuqMF0PL/ymlsSZ3vdo4YLu5RR9pfFzH6jtKnYPD6pD
         OufA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=QKzER1Zeg70HVyYuZ6QoD84EakX4ci+12hOYiBzg6A0=;
        fh=Oa4ZAkk8YKZ7OhnBVeD5yvr7ImCg9R226J3nWqbgGKE=;
        b=a4w7X/x7tmM04q9A19pWbT6fyuKwr5nklZnMHCtVudbGmS7r3QvEjKpGDmritRpHPp
         Xtu3oU8Cds9eIQSEnlgQ6GbIgxb8wl5SoFT7C0Mnmmdz/fdjGFrIKb3z8nZNMh/KRtDD
         rsRLj/4xrQW+NyO4yLjT6CDVnIRectPUW2tmIu/FWXZIGrWr1goEYrut4hJeKvZh8bYk
         EINjtaR4KDa7xmOk8JOZhkN3w9SzP/cDb6fss8DY399XWzXdsdDGwpCxKqFJTZrAGHdT
         fbiDMntMqAa93TZu1XUDH6R1hKPbXSzg/PJUlFuIFk/JpE+/ddtNYz76uMQaqyAurtcR
         R5PA==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798020650; x=1798625450; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QKzER1Zeg70HVyYuZ6QoD84EakX4ci+12hOYiBzg6A0=;
        b=l8RY4lYelHdwGRRsuLvd/iKhXc3DJfyn8oV1Y6w6I/rYzSZPNtcC7nCaxZ0ptmT91H
         b9iYI7HHoTWGrngVCGqJGVxG0TGY26dAcNFwIlkADyvyTnrqJjv9c5eWYyZd7QEiiaZD
         yfk1xuZUL8uB0tJbstPdSMviQv7MGOnBDAOqzXtOSNQGztj/Zc8yWso1087mAY8JoM5b
         e+vJ0Q8VAvyWzpq9/IEkKq0Re9qOucIlaPpUGKSNDz8gwrYmTrfedd/LdtUWPKBAQs/K
         FFr60plxaJAHxjSAX/hSRmWHXzwcpaHTVE88645+UqdahJ7audQ3lW3NjftYQjzCcADm
         4E4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798020650; x=1798625450;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QKzER1Zeg70HVyYuZ6QoD84EakX4ci+12hOYiBzg6A0=;
        b=OxlCpQ7gnZseBwjosEaxCM0CtzDbaEMSyZDqGB1jqbxkCLgowvyR5e9lGaT5qXMY4i
         1P4+eOEZFfXm2bzXCRd7py9copTv/HcwrU1XgP4+fsDjzg7JPXO4mNpGpIoFKvtwnqCJ
         LDuhNCmdXM2nb9IVA04PxFfDut+xU85e+kAye6NaVlHk+KzdjQMeAuW7mJ8tbKXV2MXY
         tOCnKgKs33Y3yLB3dyW1tHPRT0n/fNm7ahyB/SRkYR+AfBtTATVtaZg+G4djuSZubhwR
         +bhhloKFR10esgDat+PQMCieGMAGq9DEe4/SazLFDNKaMm1/QTZ8C6NxUHOgVydKGiT7
         JtHQ==
X-Gm-Message-State: AB4q+uH5/gtI4l7vRHiPa0eC0aQkBsEHovdNGzVhp/I/xFuaVT0xvyXH
	PKysgLU/mDlD2hM3FP2BDowA2sg8+uNO7BdZWKmGwsmVlX1NokkMGKtYDZCfkF7LBXd+RxCV160
	valHxc+rh2nwskiEqoke3F+tSM+CrsSt7wAX9
X-Gm-Gg: AZFdTZdTD/DX/Tq9pZ6qlELuIVJ04FHICl7aI2MqKQiHTH77z+aiM3OTpxPEkceB8Ue
	UdEA1u/bFjy2B3lB21rxurPt/l09TBs1512nkRkfambbGEUW36JQxS16q5WMbajufa6JycLI44X
	hvZ8dmDpXwzw27DSFu5kcxJQ+1Z84d05HTYEaLtdVNtUTCDOhdkYuflCctuphtcp/vGJmlpx2Y5
	wYIP6l+zLQrSv7nFDuXVS4CQ7KsC0Cj26pihq1BgJj9DAlutesqnboSqZEv065ohow6gmysS0Pv
	TqE22C9VEa8/MoCQwyIouQ58g3qjli2FaT0JzoMkDoJPj6skYrQ7AKmXTgSI5vnk8LdrDPvlEZt
	oRDDp6eqhamGAjZ44KF2ZtNuX3xdFxnx8rr9UxyFMMEDHp336dPvYbxluddK3sOFyPGlk5RQelx
	xVmdnl5d4ipbm1LcM=
X-Received: by 2002:ad4:5d6a:0:b0:926:4f0f:c38 with SMTP id
 6a1803df08f44-9264f0f0e1emr47540136d6.20.1798020650391; Wed, 23 Dec 2026
 02:10:50 -0800 (PST)
MIME-Version: 1.0
References: <20261221152005.1011666-1-guilherme.gs.santos@ctw.bmwgroup.com> <20261221152005.1011666-2-guilherme.gs.santos@ctw.bmwgroup.com>
In-Reply-To: <20261221152005.1011666-2-guilherme.gs.santos@ctw.bmwgroup.com>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Wed, 23 Dec 2026 11:10:38 +0100
X-Gm-Features: Aa3M54psRz6AlUrRxUozMSQdrP6KO3oQ0ZyAQV3yUlP4iOKTr8t33V4BcQeuWuk
Message-ID: <CANNYZj9jvyf2-gt3q4VZzGkDk2_bZYNKQE985=_s48LfWOkeeg@mail.gmail.com>
Subject: Re: [OE-core] [PATCH 1/2] insane: report crates listed more than once
 in SRC_URI
To: guifecha@gmail.com
Cc: openembedded-core@lists.openembedded.org, 
	Alexandre Marques <alexandre.marques@ctw.bmwgroup.com>, 
	guilhermegssantos <guilherme.gs.santos@ctw.bmwgroup.com>, 
	Richard Purdie <richard.purdie@linuxfoundation.org>
Content-Type: multipart/alternative; boundary="0000000000002a5cf806634a4e97"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 10:10:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253587

--0000000000002a5cf806634a4e97
Content-Type: text/plain; charset="UTF-8"

On Mon, 21 Dec 2026 at 16:20, guilhermegssantos via openembedded-core
<guifecha=gmail.com@lists.openembedded.org> wrote:

> The crate fetcher stores each crate as <name>-<version>.crate in DL_DIR,
> whatever the registry. If SRC_URI lists one crate version from two
> registries, only the first entry is fetched and the other is skipped. A
> wrong registry can then go unnoticed while DL_DIR or a mirror holds the
> file, and the fetch fails only on a clean host.
>
> Extend the src-uri-bad check in do_recipe_qa to report any (name,
> version) listed more than once in crate:// SRC_URI entries. It runs
> before do_fetch, so the download cache cannot hide the problem.
>

I'm afraid I do not understand what the actual issue is here. If a crate is
listed twice, but fetched once (and the second entry is skipped), why is
that a problem? How does the fetch fail 'on a clean host'? Why prohibiting
duplicates and fetching from only one of several registries is the correct
solution? If 'wrong registry' is unnoticed, then shouldn't we rather
support multiple registries in DL_DIR artefact names, and crate unpacking,
rather than prohibiting duplicates?

Neither the commit text, nor the patch content explains this.

Alex

--0000000000002a5cf806634a4e97
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><div dir=3D"ltr"><div dir=3D"ltr"><div di=
r=3D"ltr">On Mon, 21 Dec 2026 at 16:20, guilhermegssantos via openembedded-=
core &lt;guifecha=3D<a href=3D"mailto:gmail.com@lists.openembedded.org" tar=
get=3D"_blank">gmail.com@lists.openembedded.org</a>&gt; wrote:</div><div cl=
ass=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0px 0=
px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">
The crate fetcher stores each crate as &lt;name&gt;-&lt;version&gt;.crate i=
n DL_DIR,<br>
whatever the registry. If SRC_URI lists one crate version from two<br>
registries, only the first entry is fetched and the other is skipped. A<br>
wrong registry can then go unnoticed while DL_DIR or a mirror holds the<br>
file, and the fetch fails only on a clean host.<br>
<br>
Extend the src-uri-bad check in do_recipe_qa to report any (name,<br>
version) listed more than once in crate:// SRC_URI entries. It runs<br>
before do_fetch, so the download cache cannot hide the problem.<br></blockq=
uote><div>=C2=A0</div><div>I&#39;m afraid I do not understand what the actu=
al issue is here. If a crate is listed twice, but fetched once (and the sec=
ond entry is skipped), why is that a problem? How does the fetch fail &#39;=
on a clean host&#39;? Why prohibiting duplicates and fetching from only one=
 of several registries is the correct solution? If &#39;wrong registry&#39;=
 is unnoticed, then shouldn&#39;t we rather support multiple registries in =
DL_DIR artefact names, and crate unpacking, rather than prohibiting duplica=
tes?</div><div><br></div><div>Neither the commit text, nor the patch conten=
t explains this.=C2=A0</div><div><br></div><div>Alex</div></div></div>
</div>
</div>
</div>

--0000000000002a5cf806634a4e97--
