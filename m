Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10506.1795943045362581644
 for <openembedded-core@lists.openembedded.org>;
 Sun, 29 Nov 2026 01:04:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ZuLmSPNf;
 spf=pass (domain: gmail.com, ip: 209.85.219.47, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-9213922de73so72217356d6.1
        for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 01:04:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795943044; cv=none;
        d=google.com; s=arc-20260327;
        b=mfWRBQDeWSWYfAAOtnnjdLoYCx0BE8D3qdQCtSGRv4YKuajXQ2LXaGaFzDT8JFV18I
         oqra6Gp+MacJr85aSQg2IKQuaJAeMzEhOagYJ7dFzb1bjaCR/4UHJ5XiTK17fasvoksm
         qaH/GQAeycEpxqYP8ycqIs2BLYMNOQnHn6v9rESWfIShjrl9hU9gGAlr8gOEWhJpOD1c
         Dh9FY9sai37U7W9stFTbxhnszMAhfnYY/Zh1pu8duQZU807O8nffaWGLMJ8aBNErxvQK
         h28dXOHn52ZWBzst6xiQBI0cj3Uimj1JanzfWOBpwui7xpbojQNnACjtQgAcVgmN5Pfr
         ERBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=5byRplXrgKn7rMxD/nJ9LxqxiTZwzAYt9ZIqmDeZ6Ig=;
        fh=IIGSP5ttPxX7XJ64L4z1vyaY/NOPbSfkk2ig8BCb4Ag=;
        b=k2g7C/n7iDA5oQ99XiYWJ0Cud7d7UUYs2cRMNWpp2GAKlMtSjk7NeWRlBXQ+k1KoB2
         iTYHC8bSCTsrubmeKBUSfjUTFixkWaCptB3DnJ2p+zgbrJzd7cGKkIINltOUet1hxXNU
         CpfVwwgrmX9GrK7e+gitFy3Bb+MNwKXA47ZusB7ZryMYhhLGlZMHNHWp37wA4CQ1a18N
         2/ddQzDPD+tNcowvq2VrXIsb1SZItAAxsGMmN7ImytUOkTyIptVB8iOtMIAFpsI23BOQ
         38l9bVlVwA5IRGfT3WaJfsmo6ILSQwVfgftaE4x7jVbohW8OSrK+rkCDcKtUKJhwz9oF
         8ySw==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795943044; x=1796547844; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5byRplXrgKn7rMxD/nJ9LxqxiTZwzAYt9ZIqmDeZ6Ig=;
        b=ZuLmSPNfJGBNrYFn4UZWsnkLWZhe7jUo3iOu9LkAGZOedNQ3mi3CqhgLjPHx4mPGi/
         xHtWR0+tDBOqRSkqlVDO9/ngD1SGTBvHAj5VPIa5KPF8TEpP6+0M18p6f5oSn1NjknkH
         7nwy23oSSyFgtWA+N8GtVUbnLDw2nowg7Phs1CTvnhaE5RfIfZ6CT8ddCYA0HY9WsvO8
         pWe/xvs6Maf298cA80R+v7MbGm7BPzsq91BMBIhuSxvQx+ZDL5u9u0NELviWsMPapDnn
         VN0shgr1M05tXUadFNqi4C+09p7I1+YzrLxbLz1EGjl5B1n07Ktuj05eQV2inbnxipWZ
         Napw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795943044; x=1796547844;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5byRplXrgKn7rMxD/nJ9LxqxiTZwzAYt9ZIqmDeZ6Ig=;
        b=ARJdqPrxGQeBUl/2qeUSHn/tPsw+AM47qf9pJE2tv/+z6+RIPBhf9P5daZjqXIJ5sg
         dVIXv7g1kInZLxuNeHveORKn85RkN3QTdIBVnaNL8jcPelW4Jfyl+ABzBnhqYtB8fU6Y
         qFaw59pLvU5t1kQAkG44eraE3BhbpmhUQiwYOJfZI2+tOAD/ejiuvC/3qNxvXnRugTeB
         MopF75wXu6dBa8dYQcuy/aHSQRN6ljEs5z5ZHPjxxnd8q1aE/HOsLtH37TeRAvnxTk4Q
         z1p+j0IoiCCAzgcPgpAgZG1ZNQnZubIcuIW3XlFGDdq2fX9qbhG3v+4q60SoBtjXTBOj
         qbOg==
X-Gm-Message-State: APuU4Z8evhUo55DlGL0gmAqjH59bS59ASIV1MoTLACkb/fxAAS+G4Urq
	u9+gYLFc+K52U4DsnvpIBj/WO12NdiQ2UWfJeOpNGDdI2pYawQrZXq9QqWnfzO4JN/q2y6SCpAi
	8hvnmoMGmtPDcsmiS8nq0RhQYpkS9xUc=
X-Gm-Gg: AZFdTZc0/mPZvyItjAjJVB3Qb2/CrN9lmRjpuv5gVQqaTit6Loy+VxSBRjmrtY0HzJw
	/J8LweeftigVIcrW+0diA/AuZ/Q/AlWxGKIgnLxrncyZmKyyuJi07Qj9MZSCUjtfkGbUIEgWnWo
	19nyAdHQSBvRtiiwo9TQXM0Ju1i9XBOqKKiV1m38n8jByQa8jBv/wCxRuD3hjOXVN1VaBPeCBzn
	VcvavBvEePeC7q1v39W7uohhZbeMOimBebypwGlNIo2cD9kRsedE9njra3s4GMZJnHSOW2ZEJh7
	DTBmYVFCnUYrrsct+POEgogrTuPMJ4qs5YvWvzLoZ9QJZL9r/j6CRP5hzaRH14XV5VNpdUU0fyp
	e+O1zF6BExnmpb8CYf74zCTKjtNXeJf7jeT5SkO775hA9bx5qkrN8SqS9lJW83uh6U3j2mr8=
X-Received: by 2002:ad4:5f4d:0:b0:91b:b26a:9791 with SMTP id
 6a1803df08f44-92134b6338dmr566394756d6.56.1795943044163; Sun, 29 Nov 2026
 01:04:04 -0800 (PST)
MIME-Version: 1.0
References: <20261128175629.1475352-1-khem.raj@oss.qualcomm.com> <20261128175629.1475352-2-khem.raj@oss.qualcomm.com>
In-Reply-To: <20261128175629.1475352-2-khem.raj@oss.qualcomm.com>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Sun, 29 Nov 2026 10:03:53 +0100
X-Gm-Features: Aa3M54oe0z65z8pb_2wxiebTAgH3Hj7RqH2TA-P22nykoh2Hk6O48J6S_7CN1-c
Message-ID: <CANNYZj-wwiDCRvbSVZcN_mn_Xsj1cbBMmiXZzzxXL42H5d-dfw@mail.gmail.com>
Subject: Re: [OE-core] [PATCH 2/2] p11-kit: Add upstream version check
To: raj.khem@gmail.com
Cc: openembedded-core@lists.openembedded.org, 
	Khem Raj <khem.raj@oss.qualcomm.com>
Content-Type: multipart/alternative; boundary="0000000000002f2e4e0661669376"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 09:04:10 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251520

--0000000000002f2e4e0661669376
Content-Type: text/plain; charset="UTF-8"

On Sat, 28 Nov 2026 at 18:56, Khem Raj via openembedded-core <raj.khem=
gmail.com@lists.openembedded.org> wrote:

> Only consider the X.Y[.Z] release tags.
>
> AI-Generated: Uses Claude Code
>
> +UPSTREAM_CHECK_GITTAGREGEX = "^(?P<pver>\d+(\.\d+)+)$"


Same. Existing upstream check works fine, so why is this needed?

Alex

--0000000000002f2e4e0661669376
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr">On Sat, 28 Nov 2026 at 18:56, Khem Raj vi=
a openembedded-core &lt;raj.khem=3D<a href=3D"mailto:gmail.com@lists.openem=
bedded.org">gmail.com@lists.openembedded.org</a>&gt; wrote:</div><div class=
=3D"gmail_quote gmail_quote_container"><blockquote class=3D"gmail_quote" st=
yle=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padd=
ing-left:1ex">Only consider the X.Y[.Z] release tags.<br>
<br>
AI-Generated: Uses Claude Code<br><br>
+UPSTREAM_CHECK_GITTAGREGEX =3D &quot;^(?P&lt;pver&gt;\d+(\.\d+)+)$&quot;</=
blockquote><div><br></div><div>Same. Existing upstream check works fine, so=
 why is this needed?</div><div><br></div><div>Alex=C2=A0</div></div></div>

--0000000000002f2e4e0661669376--
