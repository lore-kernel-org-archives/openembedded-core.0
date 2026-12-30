Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.13971.1798632173314015201
 for <openembedded-core@lists.openembedded.org>;
 Wed, 30 Dec 2026 04:02:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=HNyU85Ty;
 spf=pass (domain: gmail.com, ip: 209.85.218.49, mailfrom: yamane07ynct@gmail.com)
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5552e47aa3so947975366b.3
        for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 04:02:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798632172; cv=none;
        d=google.com; s=arc-20260327;
        b=md5Ub7Q4KYJWx0RAKj4TEUycT3PwnoRqGFaCfxOwZrXeQyyf+JNiEPUwHeVJbbpUf6
         rOEPExlcjB8vKtyepbOalhQsI7ddALHsRD5b06Jp1uURaFfcenMa57nES/CqbURR6Rx+
         l1lvBPvIWMmK6XM6ylYAtfKvh9Wb92sCb+4DgaNcalb3OveR97fRO81G95chQ8zfYHtu
         Uf6rOJNqeVRW3nU9Q+hiOxM9CDUuf0o3KN1euB/xRzHK3W/0tQj9syX5+OHqEvd9pO+q
         OnWMXe+zyzumZUou+iU0YkOMGwUOLX13wXwzdc87kXMuZlAZ3Ek/3s3VR98kO+FWgU7C
         E95A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jx8ivpYYnBG9HPcjEnQAJ5GxNqQmCPw8lF9dVdR07Pw=;
        fh=toEqJZwqRVBtWFdjvbnHcK/jgjDz0NeahqiJS/bEzeo=;
        b=I4zciGzKR1TG4aMm0yMThimLbNI8sceJ8tBHNak0VaYZYpeGh1IdVcrPwHMhW5THL8
         Yv+JncKRf2civ5/iJyjrgF6qu0m0ADzmFqF5zLawATqRVbCiNDy1rWCznORZuUWNX5PD
         J75rfiw65JkGU4L9qRrNy103FUyP49jcqXTghYiOpzoxmcHZ4ttwKiWNp60fmp/85vN8
         eC81nfMfIZ0ghRuvH+1bASUbP/CP23pIyCixkQeFAg3LoHf34QSoMlny31gTniJ0zepF
         7PidpNYcMfaellb5fjXbAM2wd2aX38pQ/IHlaZNN+yfTa1RilCbZTbllB1p7dmk0dKok
         gOUQ==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798632172; x=1799236972; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jx8ivpYYnBG9HPcjEnQAJ5GxNqQmCPw8lF9dVdR07Pw=;
        b=HNyU85Ty9OZm7Lxg26pvpUTlN4XoBzWsNRnAU8KVcp7f9t6JTw14UK5eMNqMuMRMzJ
         /zBASMC9nWRAx8uGmRoBg7N2UQcCCMUbTkrIMRk2I/yu3PoZiREqs2HRenCurTIQgOo7
         9XoeftG2YDIU0KIPsrTeWgqSbe6QFvdUP53tjLkT1WNNnWWxhddfiBAh07UBDBxT8uyY
         l+br6NIagaksDbTobsOBXY++LK4Ae45doM1yFUkXv1mcaHpSmREfYTL0k5l+KOcw6KsI
         kvNyoWTWaEIMip37YKnCfCGvWBbJoArA2PIjcwsYh+EJbWt5BcUz3U96MYA6tuUK90nA
         lguQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798632172; x=1799236972;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jx8ivpYYnBG9HPcjEnQAJ5GxNqQmCPw8lF9dVdR07Pw=;
        b=RXCEQTblgnV928E1ltkwm3JkJXJ5ssBHqbakXkkXoDqnKfA/KSR2vEsTY9rv8o3Ilb
         C/PrJZNMtQo85I4YRBW3TuEfK8Yn8NfG2ZHJRh62BX0R3lMFb8vlJc57DRdjDgHSSuBd
         qgjBOGHnq4/k/hgKP1MJORa8h1J35KfyPSAvCtnk9dVlNvHcHx43tBRIYR22I66CgaPm
         Uriof2tX9mQ6tvAZ6Vv+hyeC7HvW8MG1AA7gU5nM659KxGUsHEScvxDFfzMqTsjgAunL
         lyBz73jofZNM1MbVqdjucFv5XYmb/rfaF21KQN5V2zsNDgWo3aDwJEdycGCO4Junh3EK
         PaGQ==
X-Gm-Message-State: AB4q+uFus/Ph7wHBUOfYOiuaH94eSWjX/+jO7hYAFc5KyHwtAtQCebIR
	HXvGy5xRmH61uYqT1ptEWGe+1Gq1ze9LHenJV9rjIrLw18nMI3DpQh1lpH/gdCyVJGwP7pi2HC4
	3b7hvEM6HKXnJgdpB1uSoHuYSh8qw99M=
X-Gm-Gg: AZFdTZd4+6I/dO+AGh5ALqj3GlqehrC9lpR/kK2dDHxl9gQM88RecFpD/NuPXjPffSF
	8XkBIO7XV/QS+fPm6vbzQkNPOvvnT8Uta0Q7NPZN+1rMjyicje2bEKTEtaxjdCLKfyqQIclOf4C
	RMeCDW5tY2XN/MehN4HUR05pVdFqMfQPNuRlcJsjpqw4Tc+ApSE+30NJcUxWkDIt7K+w5uqcVKv
	itlTgkmNsO9w4UVFriW0khxkWAtLF/RT6hvocqspT8DVmtvIcgU9IcOVM3rAy0rm28m7aIJR4cI
	pmj+gemfbG80OKdQ4EkacIFeGS2ERy9CU/A7O+g6KHuYOQiIckqU2TghNcmrWHAPtAY9/DYHdoR
	CR41VwQSxJ9g3Mj3dB3TqoF0ihkIp7Px/oYamDb062B8tAzs7dHo36hUo4qarcNJy9jcBMgVdYW
	UjZg==
X-Received: by 2002:a17:907:b40c:b0:c50:4a70:b7f5 with SMTP id
 a640c23a62f3a-c59ea801c67mr1704345766b.17.1798632171563; Wed, 30 Dec 2026
 04:02:51 -0800 (PST)
MIME-Version: 1.0
References: <20261228102700.758394-1-yamane07ynct@gmail.com>
 <20261228102700.758394-8-yamane07ynct@gmail.com> <CANNYZj9yLjw1U7QCJ9mo5U9KtCdHGC5B7o8snRG2jqKNeXn8Vw@mail.gmail.com>
In-Reply-To: <CANNYZj9yLjw1U7QCJ9mo5U9KtCdHGC5B7o8snRG2jqKNeXn8Vw@mail.gmail.com>
From: Daisuke Yamane <yamane07ynct@gmail.com>
Date: Wed, 30 Dec 2026 21:02:15 +0900
X-Gm-Features: Aa3M54p_qUHi5nFxjGwfJ2bEzWcjPmFTc2Ry4UKXfq2izmcrgGinLwGHrRp-Spc
Message-ID: <CAHZ3=ro6Ot+c1cEu-QENmVf=-_9dtvijbmzvrkjoG1nAHmBK4w@mail.gmail.com>
Subject: Re: [OE-core] [PATCH 7/8] gettext: do not detect libacl, libattr,
 json-c and libcurl
To: Alexander Kanavin <alex.kanavin@gmail.com>
Cc: openembedded-core@lists.openembedded.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 12:02:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253851

2026=E5=B9=B412=E6=9C=8830=E6=97=A5(=E6=B0=B4) 0:53 Alexander Kanavin <alex=
.kanavin@gmail.com>:
>
> On Mon, 28 Dec 2026 at 11:27, Daisuke Yamane via openembedded-core <yaman=
e07ynct=3Dgmail.com@lists.openembedded.org> wrote:
>>
>> +Subject: [PATCH] gettext-tools: add --disable-spit-in-c
>> +
>> +libjson-c and libcurl are used whenever they are found, with no option =
to
>> +turn them off. Add one, so that the build does not depend on the host.
>> +
>> +Upstream-Status: Inappropriate [oe specific]
>> +
>> +AI-Generated: Uses Claude Code (Claude Opus 5.6)
>> +Signed-off-by: Daisuke Yamane <yamane07ynct@gmail.com>
>> +---
>> + gettext-tools/configure.ac | 7 ++++++-
>> + 1 file changed, 6 insertions(+), 1 deletion(-)
>> +
>> +diff --git a/gettext-tools/configure.ac b/gettext-tools/configure.ac
>> +index f30f3a6..125fe78 100644
>> +--- a/gettext-tools/configure.ac
>> ++++ b/gettext-tools/configure.ac
>> +@@ -563,7 +563,12 @@ fi
>> + AC_MSG_RESULT([$gt_libcurl_found])
>> +
>> + dnl Check in which form to install the 'spit' program.
>> +-AM_CONDITIONAL([BUILD_SPIT_IN_C], [test -n "$LIBJSON_C" && test -n "$L=
IBCURL"])
>> ++AC_ARG_ENABLE([spit-in-c],
>> ++  [  --disable-spit-in-c     do not build the C version of 'spit', whi=
ch needs
>> ++                          libjson-c and libcurl],
>> ++  [], [enable_spit_in_c=3Dyes])
>> ++AM_CONDITIONAL([BUILD_SPIT_IN_C],
>> ++  [test "$enable_spit_in_c" !=3D no && test -n "$LIBJSON_C" && test -n=
 "$LIBCURL"])
>
>
> This change to gettext is not oe-specific, and can be submitted upstream.=
 Can you do it please?
>

Sure, I have sent it to upstream(bug-gettext). I'll update the
Upstream-Status in v2.

Thanks for the review!

> Alex
