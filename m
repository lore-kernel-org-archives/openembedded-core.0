Received: from mail-ua1-f52.google.com (mail-ua1-f52.google.com [209.85.222.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.78546.1797264064541853893
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 08:01:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=uCiKcecX;
 spf=pass (domain: gmail.com, ip: 209.85.222.52, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-ua1-f52.google.com with SMTP id a1e0cc1a2514c-99e1babd683so1814163241.0
        for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 08:01:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797264063; cv=none;
        d=google.com; s=arc-20260327;
        b=gJG4qr2qjn7247VbPvzwpHxXB3ypmHXzf8rmZ2w3zIH7qi/5bwF23yGaUJ1ZMeyzOf
         LhIBm7L8YBsgEFIGN33zd/bMvd+jVRYYOLPSvus0RR5oaIFb66RVYfEauKKEOVNtIXHO
         9BM7NNRiqV0AQ2KAlMlEQACVE4J3DBv9iB6MCrYMg966M1qHM2wtZ/gkIs50yMtB/QUz
         YIame5/UAaQalCeg1kp3evnFYNHzWfToGs8DH8wzxWf8vQYwrgU45aPK6++ejDqv5Ac/
         dcyaH842CrkL8Se5dNxMfNyBHyoKt44GL83OW4NDdQ4Yzn2MlxCxGrC6+eL9UNRLNxWr
         KHig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=jH1aT8TdbqthXSGcseuwIlF5RvhC1RAKHnF8GTlktSc=;
        fh=Mih8gXBXHqCSeWpuZ9Sbsbo+dagr1/vsX8mZJxRG100=;
        b=i8lbL0Bm3WjUEEU9JmfrG5PxjAKum5BXwyuaOIGzw9kINrjLum1y/z4AjN79DaanuB
         uPanXnYanERpXh2zyBkqZvGpBUuO4wLY3JXFwHpZkWHtxUocOqYFJrvZmoMlFElHCmfO
         axcQVjGHLKo5xYHDca+gCdidfCbPBBrjJIxHXAzpnEATiGJ+V6Uig2Polsn2PYzkvilm
         Y5LcXcHkm7TOMVhG+31A27sE5k+y98ivSkZrm7eFduwSd1dPgbML72Deg0gt1tLq8x78
         Min+M3V7m3Cw9S7YH5OLviFAn6s7Df2DXTSq1Q7hOU/oI9n9EH4BlwB2H5oQ/vi2iSgG
         3sug==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797264063; x=1797868863; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jH1aT8TdbqthXSGcseuwIlF5RvhC1RAKHnF8GTlktSc=;
        b=uCiKcecXx1intcnDdaHNgxrPAE7WAxb9p7qzz5x+dnEIRWnbLoMCmg7D6mWcpbfbBU
         kwTk2Z/a6Y39iXgscy3W42y57hTqSgY2/OKk6TD0uD5vxLZgyV1389iNkBHDQuR+SrIp
         YPuapxuVK5FmH2HLCzogeJ9WTTVWFiYifPrP3AwVP/P0Ai4tI65pfTRdwlv8/U1s/edz
         oqBnffGdOJEsTZIsvAhFNKtXZDsMYrD6jyQQe7zukS16PX4PltXeVDu53MZNgMAKtWn6
         4yObbZdkPtY1T1D4w4nghQROKZH3dJctGKSPRiPUCvGpCWNuRsdT09Jc0IyWrCLuq3bl
         2RmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797264063; x=1797868863;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jH1aT8TdbqthXSGcseuwIlF5RvhC1RAKHnF8GTlktSc=;
        b=NfTMgsZwNpSI3d4RoGTN3DPtnvLW2Ok1wa9OwBJKnM9WHx7XHlpEr+20QVj0tEz2Id
         ub8uK5hWXl7q5pNyTsEdTeOrlhcu13EqZ0V0sjrCWFIT1xAQ1bvjwA+5/8FiFa4BTnc3
         2zzU9gdb0do/+nUI9dRbwqkIbjg90daaiYTPIUlvP5c12Y/h1uIUryDTdgtiRz3NqVns
         0oy+a52KDg+VmM3auY+g2FN0w77gz4rp3Ba8wLduncrIIb7APIl+6ESgqvSJEYOgEUJj
         7Kit5NpAqcs+BDSPLLb+5109A8bywPrfw+B/QR+Aa/3QFAxtQ4zKyio5TyV6mBntA0vS
         +/YA==
X-Gm-Message-State: AB4q+uGM3IjXLeHdJ4pilrGVvBlUAosAsHaDuskPpW5kX7jxqym5bKjm
	sTnauMIPPwmSOgmUBbLtTnM+v5+5h3gTzZ/iRrLjpnR3BTlZwm3nSOVg2Hk+ZaWVHqb3B5HXMvI
	aJAdL2efMAMiHssz6XQVelR53Gr2m948=
X-Gm-Gg: AZFdTZfir/KEkTwnnUTiCdYQuQv6FF+R6AkDD4DaP7mUwOMJqbhMj9yffXX5Yjq8/9O
	TfCCxKqBTICpwRmHjQ2VUZAivh4FeHw2OlB4VxyFp1Zv5yVYGrB0lz2PYo3nJzjQPh3qoFMfK6E
	BilMqwTG08WSaqUbwbVjpmI8grfPV/s/TNwFSSnDe8JZUYTU0Z2Zy9icVkzAzYNgU07gIm/IoiY
	Rz1jJ3kxkVcCYn5w9q0OTo6kmrg8T0Xj5mKe0vJu63iJylnMMBeMI95wZlI7CK8KB9/IiUs3/9z
	1gXsspgkaLeQNhhAyayexTZkP8jumoMkGwhEGHp2aussl8IVx+/WfWbaU5Ukt510xANJmdf8LoD
	25JSK10UjmRBH0A0GpTOeXpLNk4lpap7yR7QUNzeHITvwDXWI7M3UfpTq1jeRW9v6C/8cO4PKk6
	SWF/68/C8qExZu3iFSigk+zIM4t3nMd7u9Q6kFboSFfcJfMWgUIP0lkRp3D+GH+1xGpCCNc19N5
	gs=
X-Received: by 2002:a05:6102:580d:b0:7db:2e75:9dd6 with SMTP id
 ada2fe7eead31-7db8e1a3baemr3679310137.17.1797264063295; Mon, 14 Dec 2026
 08:01:03 -0800 (PST)
MIME-Version: 1.0
References: <20261214150334.4057153-1-alexander.sverdlin@siemens.com> <6b20110a.f0b011bb.1ebcc4.960e@mx.google.com>
In-Reply-To: <6b20110a.f0b011bb.1ebcc4.960e@mx.google.com>
From: Bruce Ashfield <bruce.ashfield@gmail.com>
Date: Mon, 14 Dec 2026 11:00:51 -0500
X-Gm-Features: Aa3M54rV_fXdg79pQlPhpgv4H5QmETrUanHYrRL8tr0ZMjyyhztbpMNCK7YPEH8
Message-ID: <CADkTA4OC5+GWV-erqSjp7_PY4X71rfFaQxhb322fVphYF2hBPg@mail.gmail.com>
Subject: Re: [PATCH] make-mod-scripts: also run modules_prepare
To: alexander.sverdlin@siemens.com
Cc: openembedded-core@lists.openembedded.org
Content-Type: multipart/alternative; boundary="0000000000000f77eb06629a2695"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 16:01:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252849

--0000000000000f77eb06629a2695
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 10:53=E2=80=AFAM Bruce Ashfield <bruce.ashfield@gma=
il.com>
wrote:

> Thanks for digging into this.
>
> I was a bit confused by the commit message at first, since we build
> lttng-modules (and other out of tree modules) on every nightly and
> they are passing.
>
> The reason is that 1b9279a567d0 is only in linux-next (it is queued in
> kbuild for the v7.5 merge window). On every released kernel, including
> the v7.4-rc that linux-yocto-dev tracks, prepare0 still builds
> scripts/mod, so 'make prepare' still produces modpost.
>
> So the issue is real, but it is coming rather than here, and the
> commit message should say that instead of "all out-of-tree kernel
> modules fail".
>

Looking again, that is mentioned / stated in the commit log, so I'm guessin=
g
I'd like it to be a bit more clear. Just so it can't be misread when we loo=
k
at it in the history.

Bruce



>
> We also need to avoid check for specific config options, they are
> avoided whenever possible. In this case I don't think it buys us
> anything:
>
>  - make-mod-scripts is only pulled in via module-base.bbclass, i.e.
>    by external module recipes, and those can't build against a
>    kernel without CONFIG_MODULES anyway.
>
>  - On v6.1+ (which covers all the kernels on master), modules_prepare
>    is in PHONY outside of the CONFIG_MODULES block, so with modules
>    disabled it is a no-op ("Nothing to be done"), not an error.
>
> So just adding modules_prepare to the existing list of targets
> should be enough.
>
> At the risk of repeating what you know already, let me summarize why
> we haven't been using modules_prepare for the archive, since it has
> been the documented target for years.
>
> Until now, modules_prepare and 'scripts prepare' did the same work:
> modules_prepare depends on prepare, prepare pulls in scripts via
> archprepare and prepare0 built modpost.
>
> The only difference (since v5.10) was scripts/module.lds, and when
> that showed up we copied it out of the kernel build into
> kernel-build-artifacts and kernel-devsrc rather than changing the
> target. 'make scripts prepare' was what kernel-devsrc documented and
> what the oeqa kernelmodule and stap tests (and plenty of users'
> instructions) run on target, so copying one file was the lower-risk
> change.
>
> It has always been "something we'll switch to"...  and with this
> kbuild change, copying stops being enough, since modpost has to be
> built .. now is the time.
>
> That also means make-mod-scripts isn't the only thing that breaks:
> 'make scripts prepare' on target, against kernel-devsrc, will stop
> building modpost too, and the runtime module tests will fail on v7.5.
> I'm handling that side now, ahead of it being required: kernel-devsrc
> already ships everything modules_prepare needs, so it is a
> documentation change there, plus switching the kernelmodule and stap
> tests to 'make modules_prepare'. I'll send those shortly.
>
> My ask: if you could send a v2 with the commit message reworded
> (linux-next / v7.5) and the grep dropped, then I have no objections
> and I'll follow up with my patches since they are safe
> individually.
>
> Bruce
>


--=20
- Thou shalt not follow the NULL pointer, for chaos and madness await thee
at its end
- "Use the force Harry" - Gandalf, Star Trek II

--0000000000000f77eb06629a2695
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><div class=3D"gmail_default" style=3D"fon=
t-size:small"><br></div></div><br><div class=3D"gmail_quote gmail_quote_con=
tainer"><div dir=3D"ltr" class=3D"gmail_attr">On Mon, Dec 14, 2026 at 10:53=
=E2=80=AFAM Bruce Ashfield &lt;<a href=3D"mailto:bruce.ashfield@gmail.com">=
bruce.ashfield@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail=
_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204=
,204);padding-left:1ex">Thanks for digging into this.<br>
<br>
I was a bit confused by the commit message at first, since we build<br>
lttng-modules (and other out of tree modules) on every nightly and<br>
they are passing.<br>
<br>
The reason is that 1b9279a567d0 is only in linux-next (it is queued in<br>
kbuild for the v7.5 merge window). On every released kernel, including<br>
the v7.4-rc that linux-yocto-dev tracks, prepare0 still builds<br>
scripts/mod, so &#39;make prepare&#39; still produces modpost.<br>
<br>
So the issue is real, but it is coming rather than here, and the<br>
commit message should say that instead of &quot;all out-of-tree kernel<br>
modules fail&quot;.<br></blockquote><div><br></div><div><div class=3D"gmail=
_default" style=3D"font-size:small">Looking again, that is mentioned / stat=
ed in the commit log, so I&#39;m guessing</div><div class=3D"gmail_default"=
 style=3D"font-size:small">I&#39;d like it to be a bit more clear. Just so =
it can&#39;t be misread when we look</div><div class=3D"gmail_default" styl=
e=3D"font-size:small">at it in the history.</div><div class=3D"gmail_defaul=
t" style=3D"font-size:small"><br></div><div class=3D"gmail_default" style=
=3D"font-size:small">Bruce</div><br></div><div>=C2=A0</div><blockquote clas=
s=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid r=
gb(204,204,204);padding-left:1ex">
<br>
We also need to avoid check for specific config options, they are<br>
avoided whenever possible. In this case I don&#39;t think it buys us<br>
anything:<br>
<br>
=C2=A0- make-mod-scripts is only pulled in via module-base.bbclass, i.e.<br=
>
=C2=A0 =C2=A0by external module recipes, and those can&#39;t build against =
a<br>
=C2=A0 =C2=A0kernel without CONFIG_MODULES anyway.<br>
<br>
=C2=A0- On v6.1+ (which covers all the kernels on master), modules_prepare<=
br>
=C2=A0 =C2=A0is in PHONY outside of the CONFIG_MODULES block, so with modul=
es<br>
=C2=A0 =C2=A0disabled it is a no-op (&quot;Nothing to be done&quot;), not a=
n error.<br>
<br>
So just adding modules_prepare to the existing list of targets<br>
should be enough.<br>
<br>
At the risk of repeating what you know already, let me summarize why<br>
we haven&#39;t been using modules_prepare for the archive, since it has<br>
been the documented target for years.<br>
<br>
Until now, modules_prepare and &#39;scripts prepare&#39; did the same work:=
<br>
modules_prepare depends on prepare, prepare pulls in scripts via<br>
archprepare and prepare0 built modpost.<br>
<br>
The only difference (since v5.10) was scripts/module.lds, and when<br>
that showed up we copied it out of the kernel build into<br>
kernel-build-artifacts and kernel-devsrc rather than changing the<br>
target. &#39;make scripts prepare&#39; was what kernel-devsrc documented an=
d<br>
what the oeqa kernelmodule and stap tests (and plenty of users&#39;<br>
instructions) run on target, so copying one file was the lower-risk<br>
change.<br>
<br>
It has always been &quot;something we&#39;ll switch to&quot;...=C2=A0 and w=
ith this<br>
kbuild change, copying stops being enough, since modpost has to be<br>
built .. now is the time.<br>
<br>
That also means make-mod-scripts isn&#39;t the only thing that breaks:<br>
&#39;make scripts prepare&#39; on target, against kernel-devsrc, will stop<=
br>
building modpost too, and the runtime module tests will fail on v7.5.<br>
I&#39;m handling that side now, ahead of it being required: kernel-devsrc<b=
r>
already ships everything modules_prepare needs, so it is a<br>
documentation change there, plus switching the kernelmodule and stap<br>
tests to &#39;make modules_prepare&#39;. I&#39;ll send those shortly.<br>
<br>
My ask: if you could send a v2 with the commit message reworded<br>
(linux-next / v7.5) and the grep dropped, then I have no objections<br>
and I&#39;ll follow up with my patches since they are safe<br>
individually.<br>
<br>
Bruce<br>
</blockquote></div><div><br clear=3D"all"></div><div><br></div><span class=
=3D"gmail_signature_prefix">-- </span><br><div dir=3D"ltr" class=3D"gmail_s=
ignature">- Thou shalt not follow the NULL pointer, for chaos and madness a=
wait thee at its end<br>- &quot;Use the force Harry&quot; - Gandalf, Star T=
rek II<br><br></div></div>

--0000000000000f77eb06629a2695--
