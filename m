Received: from mail-vs1-f49.google.com (mail-vs1-f49.google.com [209.85.217.49])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.20490.1796661177536800943
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 08:32:57 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=NrHlppf0;
 spf=pass (domain: gmail.com, ip: 209.85.217.49, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-vs1-f49.google.com with SMTP id ada2fe7eead31-7cc0e865dd1so973445137.1
        for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 08:32:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796661176; cv=none;
        d=google.com; s=arc-20260327;
        b=gkXeFSScRbMm0VLrcfbAvxURzX8S0fyinw329bavmfv4I6IN/RPe+hegBDbAO6mAiW
         BXL2GeXZ70shaM5P51D06BPbgX+aySGtOIKq5QtIGNfG4leiFOm8CAytMTACeF3Kw2xF
         1KlNm2cQgGDf92tW5YhRTbWo0WkTwVXcjt7IPjPNrezEddj9ua8grAFGYtKJoGXkkViF
         DLx5yaHSWSADVxZc/qZPJOFoUXoFBirDdQfLynuBTcmu+XIp9jXXSdNxiQ0SJQpbHYpj
         QghA79CIB8biv8PrTZlHr3WSijle1DNdJBAYqzXo2M4F8WalFLz/Jlnqv/rXmCmCOcDM
         yPJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=WXm8ZqlDnlTHDs/60vYZvofy+p6iYNeMCPnHtKZmiSA=;
        fh=OLqsSldIWrISY3cUdMV03z/2cl8rGjCoxCJCJ+z7+VQ=;
        b=PjcAnEQaV1ks1x53X/4QLqpKWNVH0EVraBsy6qamPf5C3xLlyjqL4xNg0oTPIigSb4
         V3wE0y2shHILppsboyPGhLTWyk7pJ94I9Y5SJtw9R+oUZym7PTAbPYX2zTrar+RtOgQi
         CqAoD/tf3VwMytLU8o8KzIuek1WDgzAn8yyvkW3vw2xa9WP9d51LDaj4odEk27o4h+Iw
         PvsOs5cZdV03CdoAEBqBcog/WATS7u9IogaMUuzSXaGMVeiV4QgwUza3Eq363vzh11ni
         xWKTQ85TwAv5Hbf4ZOUoOghTi8hB3b/iZAdtto9ZZZHzlP+kRBU2+aijg6V2k+4xnykH
         nXRg==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796661176; x=1797265976; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WXm8ZqlDnlTHDs/60vYZvofy+p6iYNeMCPnHtKZmiSA=;
        b=NrHlppf04dJ4+B5H3rGzu1WPS383hFvAd/7vOuL2fwSE0om0zTyEKZZtFJj2hrvrkz
         pW9KH7NhgFi4jmliEFTi9CL4vaD9BvwXQGvcDg6EhHr9dk62T+c/0xsA4ZUd3rsHmcZH
         ZLmizb4TEwC/SQZbPWaeal6KJiyddFE8CtSJBZbNNSVFRI2L4nSSVNk5+vqzNwpYm4Gm
         5yAcE5xYCnAm/BD5Uv4lvsTEJeZGTtY6TXP0Hxm4wiY3zSCt1iNbe+YYLeklNBrSgOx3
         U32EHO+b4JZapet+aS78f1oGaJhTwKdSgklAWxQwEqlOVYsVMg9gb/YDE1n61folGGuL
         gYXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796661176; x=1797265976;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WXm8ZqlDnlTHDs/60vYZvofy+p6iYNeMCPnHtKZmiSA=;
        b=08kKL1r2jdaz4e+ZnGXC5RQQJY2IPNpKd/pLsRrtfA0K2ohNX2eJtFJ3yTkF22gG5f
         gXCTnOf6LL38RdjSNdBzW+Az08/E6a71h/5ELezOr4nLTUI3+X89mKHBvLfp1CPL9GQi
         HtMi0t1UCHZGkV0Wfr6R2j0w1QLk4j3tGz0zFz4kLvEh0n5Vu4/1y0YUlRqyz9/sVLkd
         n9UJd/ZPaw5tz0Vpf8APGFRCX8G77YrmFtqQCzExsjl2qWQlRHoSa8MNbrf1j/jDj2Hu
         QRDftvyu6vTX5XbQBlPHy7FadsZC9Cv/wpUBPo7oRTjV0w/qT6vk2hhyoeszNnsQKtxQ
         C3+A==
X-Forwarded-Encrypted: i=1; AL+hErGJ4GPzu/jLJ5WyrHt4eq3Vr4C62NJWZJGzU7mvYrhsW9orP5gRBWNqZ+FRYCid94jvWErQWMSjCKoT9RD1nJFWaQ==@lists.openembedded.org
X-Gm-Message-State: AB4q+uFJMwBqSU/tpWqx0OWnwoyBiBKupSnnmnTQAwdSVp0WZoJBxZm4
	ONKDeAAJpZFdOeIlZZhxCMR4jofQj3SJNLA5byetdfVyV/o6oVyLjBJedHNRF933psT8tL4iG66
	VpI98A87gdEp246WHWG+lBn/Qr2IUwRc=
X-Gm-Gg: AZFdTZca7LOnEl2GaCx9QgMOfoCE8U0pPowyIow8Cpqp7d7phNk2OekMWfZiOchdD2I
	TCv8qXsoBPYil5zsNB1U1eD7KD0JfXYi6PnG5k2XmNHmaGMUe6/bhsCiOlVAsL9aJxhZTkCctg/
	xoGBM9X6eBvbc7cNmylsBoBkb6VC90QyI57mE3i2GTjA3wLI9Dmpbn5tHJi/G8bGteCAQI0VgSL
	rHKZ8vUrB+Zq3t9g2iEcfGsSX9Bw0DEARnAVKz9DsF1EUaEHJjLoAaYPowL92KJBItDHMxFQDlX
	dNueS0GoKmLw3vlUodpY9RTv2fQxTXC2cZ9S3+ucs3eFliZdAbgeq99LpB0x94DJAZiXtiANpuD
	1CEt1N45U17KAwSbBEh9ktoM+DRlNZSrPJ0KuW9izUAq09Vl4Yqrs0ShaamXHIDrEUwczV7jROK
	TdBBaxl41czibtQpSfIXem9MLmjBlMUKV/NbtQPfiTR1Kh1d9dMZI44A==
X-Received: by 2002:a05:6102:6b02:b0:7db:2cf2:cf09 with SMTP id
 ada2fe7eead31-7db2cf2d63emr929383137.6.1796661176303; Mon, 07 Dec 2026
 08:32:56 -0800 (PST)
MIME-Version: 1.0
References: <20261203155706.535421-1-andre.draszik@linaro.org> <e8ac2c2e0750f6c815696f172e7a9829dc3ce9f8.camel@linuxfoundation.org>
In-Reply-To: <e8ac2c2e0750f6c815696f172e7a9829dc3ce9f8.camel@linuxfoundation.org>
From: Bruce Ashfield <bruce.ashfield@gmail.com>
Date: Mon, 7 Dec 2026 11:32:44 -0500
X-Gm-Features: Aa3M54qDmptsnLqcb5B6ab0TPZBqRdnEj4-Qq7FVuamdFSJ109n3EAd5ntzwmYc
Message-ID: <CADkTA4NGTSvY159K=4f_a=LauCPKetuqQkojZvmmHw1Om2Kp1g@mail.gmail.com>
Subject: Re: [OE-core][PATCH] buildhistory: ignore system git config for local operations
To: richard.purdie@linuxfoundation.org
Cc: andre.draszik@linaro.org, openembedded-core@lists.openembedded.org
Content-Type: multipart/alternative; boundary="00000000000032055606620dc7ed"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 16:33:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252216

--00000000000032055606620dc7ed
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 10:52=E2=80=AFAM Richard Purdie via openembedded-cor=
e
<richard.purdie=3Dlinuxfoundation.org@lists.openembedded.org> wrote:

> On Thu, 2026-12-03 at 15:57 +0000, Andr=C3=A9 Draszik via openembedded-co=
re
> wrote:
> > BitBake restricts PATH to HOSTTOOLS_DIR rather than the host's /usr/bin=
,
> > but git still reads /etc/gitconfig. When the system git config enables
> > hooks or helpers backed by host binaries outside HOSTTOOLS (for example=
,
> > config-based hooks invoking git-secrets), git commit fails with:
> >
> >     git: 'secrets' is not a git command. See 'git --help'.
> >
> > Because buildhistory_commit() runs inside `(...) || true`, the failure
> > is silently ignored and no buildhistory commit is created. Neither
> > --no-verify (which does not skip prepare-commit-msg) nor
> > `-c core.hooksPath=3D/dev/null` (which does not disable config-based
> > `[hook "..."]` entries) prevents the failure.
> >
> > Export GIT_CONFIG_NOSYSTEM=3D1 for the local repository operations in
> > buildhistory_commit() -- including check_git_config so it does not rely
> > on user.name/user.email from /etc/gitconfig that git commit would then
> > ignore -- and run git push in a separate subshell so
> > BUILDHISTORY_PUSH_REPO can still use system proxy, CA, or credential
> > settings.
> >
> > Tested under /bin/sh -e with a minimal PATH (without git-secrets) acros=
s
> > initial and no-change runs with BUILDHISTORY_PUSH_REPO set, verifying
> > GIT_CONFIG_NOSYSTEM=3D1 on all local git calls and unset on git push.
> >
> > AI-Generated: Uses Gemini
> > Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> > ---
> >  meta/classes/buildhistory.bbclass | 11 ++++++++---
> >  1 file changed, 8 insertions(+), 3 deletions(-)
>
> I'm worried we're going to go around in circles on this. Many people
> will have their user/email set from their git config and expect this to
> flow through and take effect here. There are multiple other places this
> is expected to work.
>

Agreed. I remember discussions in the past (both in person and
I think on the mailing lists), where we explicitly did want to grab
the configuration from a local git config.

Bruce



>
> I think we may have to find a different way to do this...
>
> Cheers,
>
> Richard
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#252214):
> https://lists.openembedded.org/g/openembedded-core/message/252214
> Mute This Topic: https://lists.openembedded.org/mt/122575543/1050810
> Group Owner: openembedded-core+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-core/unsub [
> bruce.ashfield@gmail.com]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>
>

--=20
- Thou shalt not follow the NULL pointer, for chaos and madness await thee
at its end
- "Use the force Harry" - Gandalf, Star Trek II

--00000000000032055606620dc7ed
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><div class=3D"gmail_default" style=3D"fon=
t-size:small"><br></div></div><br><div class=3D"gmail_quote gmail_quote_con=
tainer"><div dir=3D"ltr" class=3D"gmail_attr">On Mon, Dec 7, 2026 at 10:52=
=E2=80=AFAM Richard Purdie via openembedded-core &lt;richard.purdie=3D<a hr=
ef=3D"mailto:linuxfoundation.org@lists.openembedded.org">linuxfoundation.or=
g@lists.openembedded.org</a>&gt; wrote:<br></div><blockquote class=3D"gmail=
_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204=
,204);padding-left:1ex">On Thu, 2026-12-03 at 15:57 +0000, Andr=C3=A9 Drasz=
ik via openembedded-core wrote:<br>
&gt; BitBake restricts PATH to HOSTTOOLS_DIR rather than the host&#39;s /us=
r/bin,<br>
&gt; but git still reads /etc/gitconfig. When the system git config enables=
<br>
&gt; hooks or helpers backed by host binaries outside HOSTTOOLS (for exampl=
e,<br>
&gt; config-based hooks invoking git-secrets), git commit fails with:<br>
&gt; <br>
&gt; =C2=A0=C2=A0=C2=A0 git: &#39;secrets&#39; is not a git command. See &#=
39;git --help&#39;.<br>
&gt; <br>
&gt; Because buildhistory_commit() runs inside `(...) || true`, the failure=
<br>
&gt; is silently ignored and no buildhistory commit is created. Neither<br>
&gt; --no-verify (which does not skip prepare-commit-msg) nor<br>
&gt; `-c core.hooksPath=3D/dev/null` (which does not disable config-based<b=
r>
&gt; `[hook &quot;...&quot;]` entries) prevents the failure.<br>
&gt; <br>
&gt; Export GIT_CONFIG_NOSYSTEM=3D1 for the local repository operations in<=
br>
&gt; buildhistory_commit() -- including check_git_config so it does not rel=
y<br>
&gt; on <a href=3D"http://user.name/user.email" rel=3D"noreferrer" target=
=3D"_blank">user.name/user.email</a> from /etc/gitconfig that git commit wo=
uld then<br>
&gt; ignore -- and run git push in a separate subshell so<br>
&gt; BUILDHISTORY_PUSH_REPO can still use system proxy, CA, or credential<b=
r>
&gt; settings.<br>
&gt; <br>
&gt; Tested under /bin/sh -e with a minimal PATH (without git-secrets) acro=
ss<br>
&gt; initial and no-change runs with BUILDHISTORY_PUSH_REPO set, verifying<=
br>
&gt; GIT_CONFIG_NOSYSTEM=3D1 on all local git calls and unset on git push.<=
br>
&gt; <br>
&gt; AI-Generated: Uses Gemini<br>
&gt; Signed-off-by: Andr=C3=A9 Draszik &lt;<a href=3D"mailto:andre.draszik@=
linaro.org" target=3D"_blank">andre.draszik@linaro.org</a>&gt;<br>
&gt; ---<br>
&gt; =C2=A0meta/classes/buildhistory.bbclass | 11 ++++++++---<br>
&gt; =C2=A01 file changed, 8 insertions(+), 3 deletions(-)<br>
<br>
I&#39;m worried we&#39;re going to go around in circles on this. Many peopl=
e<br>
will have their user/email set from their git config and expect this to<br>
flow through and take effect here. There are multiple other places this<br>
is expected to work.<br></blockquote><div><br></div><div><div class=3D"gmai=
l_default" style=3D"font-size:small">Agreed. I remember discussions in the =
past (both in person and</div><div class=3D"gmail_default" style=3D"font-si=
ze:small">I think on the mailing lists), where we explicitly did want to gr=
ab</div><div class=3D"gmail_default" style=3D"font-size:small">the configur=
ation from a local git config.</div><div class=3D"gmail_default" style=3D"f=
ont-size:small"><br></div><div class=3D"gmail_default" style=3D"font-size:s=
mall">Bruce</div><br></div><div>=C2=A0</div><blockquote class=3D"gmail_quot=
e" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204)=
;padding-left:1ex">
<br>
I think we may have to find a different way to do this...<br>
<br>
Cheers,<br>
<br>
Richard<br>
<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
Links: You receive all messages sent to this group.<br>
View/Reply Online (#252214): <a href=3D"https://lists.openembedded.org/g/op=
enembedded-core/message/252214" rel=3D"noreferrer" target=3D"_blank">https:=
//lists.openembedded.org/g/openembedded-core/message/252214</a><br>
Mute This Topic: <a href=3D"https://lists.openembedded.org/mt/122575543/105=
0810" rel=3D"noreferrer" target=3D"_blank">https://lists.openembedded.org/m=
t/122575543/1050810</a><br>
Group Owner: <a href=3D"mailto:openembedded-core%2Bowner@lists.openembedded=
.org" target=3D"_blank">openembedded-core+owner@lists.openembedded.org</a><=
br>
Unsubscribe: <a href=3D"https://lists.openembedded.org/g/openembedded-core/=
unsub" rel=3D"noreferrer" target=3D"_blank">https://lists.openembedded.org/=
g/openembedded-core/unsub</a> [<a href=3D"mailto:bruce.ashfield@gmail.com" =
target=3D"_blank">bruce.ashfield@gmail.com</a>]<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
<br>
</blockquote></div><div><br clear=3D"all"></div><div><br></div><span class=
=3D"gmail_signature_prefix">-- </span><br><div dir=3D"ltr" class=3D"gmail_s=
ignature">- Thou shalt not follow the NULL pointer, for chaos and madness a=
wait thee at its end<br>- &quot;Use the force Harry&quot; - Gandalf, Star T=
rek II<br><br></div></div>

--00000000000032055606620dc7ed--
