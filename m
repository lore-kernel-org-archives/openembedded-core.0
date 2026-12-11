Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14120.1797002043092294331
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 07:14:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=m7Y+OtDN;
 spf=pass (domain: gmail.com, ip: 209.85.219.46, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-921d2f3d65dso9651336d6.2
        for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 07:14:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797002042; cv=none;
        d=google.com; s=arc-20260327;
        b=Mix/9i5hpyTn8yPUKsnt/39OHIPaSpmfYLMIBeFyW+SYIyQk8m1ojOrHHf8q9ZAma5
         Q2XDFK3/PWOreXEUBYAIHV5c4RVuT+qkVAHfK61h0uebz1nisiPeFL4r4LgX9rxoq44N
         8o9iEcN17KuoytIAMpoTby/fwPqW76VsSqrUZ+TUNaRzvB1IuLmVuDcfkeRx+jCIPWg+
         pLS+FKppHHhjFWiENARRvAybwEfjDb2tRMeKsTM1QP1Qj6mkEJ+Eo3LwIUfRsR18SJt6
         eyQgggdN9Lj4fFzql/qJbYhbwVNqM+DG5tCKVev6KnFlOrC/HiE0U4JDv8v0iK0/Lz3+
         lYvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=EwM7p9LbZW0Db38IAktTLDIU8bPzuLUU+V0b2EX9xj8=;
        fh=AQ+7cDFHX38zB5KnD6+P/JA2FHw2xOo1FU1OY8yDmIU=;
        b=eQ8oglAiVIc7si3QXXfL/95h/5W7O66aNUaRaHjVc8ECaybrQRrLTa3XX5WhLJcWmm
         Hr2up6VxojFFrYsTNPeNgOg3bMhmyHRHQAArBAozzARWxcBOYdmKxRYm7AhlL57bX0Ze
         lVhjTW2d2c+KBa1g5t63hx9ZzjHqldk/2xp/sZXJjKWjX+I7e7ZVo5a2bi+VVnsq3SLU
         7D6oGEnP7cdOXKiZvfxlcuyw5IQ5h8OepGOwqjgYajeT170qOMNseCSN+1FNv8G/piLK
         132bZNX7WZRsrPmrFGi5NB4ZJ3Goa44CviuFtWbjRY8sf6SF2Lo69ffbODZn2mUwrVCw
         Xz3g==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797002042; x=1797606842; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EwM7p9LbZW0Db38IAktTLDIU8bPzuLUU+V0b2EX9xj8=;
        b=m7Y+OtDNjwdJGuEVV0bEyXzlaT74b+CiOprEbvldNEzTidwe3qmwI3LcnEDncNJOmv
         NUEngTcv/9ZHKcdqgGmDgOzQ5R+ETpZCEib8dGbUkFG7Or7rv0AYGwM9/87GB7BZ8Szu
         xYJunT9O8g2YF4sarLCH+pr9WlE7n4/MMXnW3xdDVVjMu8cyNCzaESGd+7AzwOzHYmOH
         boWZu0cUXdqPSvV2n7UJqA8hOSfm1FaHg7BEePPF9hvNwpYNgIsNMI8PXS+5UPnCOWWg
         mjfAfGYKnKigPtwLX8gDJ6muPY4IGIw7aGt9hFdg7leem7T5KIKmWNH+n78ha2aPJnnv
         Ywyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002042; x=1797606842;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EwM7p9LbZW0Db38IAktTLDIU8bPzuLUU+V0b2EX9xj8=;
        b=YtDNnfHxlvL203WjFHV8MR6I8BmpYnPzPtuk9t2ijDsgcFOe9VVJv+O7hKpH2mRyU1
         Ks8AX3w4ZhsBIceAczznrNOu3LpwH4Y/9OMHrx6KNFlS2Xl//UxIFhvlymdUWHwHnTGw
         hRnUIPLD4x+gx2j+1wI+IVGrB5sLGFOOTdeU9FHM0zfJxNcTfAr5oIFmX5diOkYy/wtT
         xQS7pzdYdZPGZlalkAgf3sQfHVRw8TR9XlFEQVRdaPQsSzj+xbDEtL9k4DO/mkurykP5
         RfvUUHpWUsXSnb1XCn4et8dglcoFlkW/tF7dQZJXw5x+2RXpnJAG8ipSeq0T0lb51MwP
         +HbQ==
X-Gm-Message-State: AB4q+uEuJcc+6FT8a0tvle6kUGrCH1PpL2IFVhMdMcLLa5yGC7/AsLdP
	OCv6bFI3IGdvUhuf6Ze1aGUE3FGx5LQH439a7LaIF7yEZzeohM0pqe+Wn6CiHvfZck8XamR4pPT
	9ccNub8qGdl0J1wop0RNRStK4nLPXfDU=
X-Gm-Gg: AZFdTZelTN7jsM5poCsshFLvMrnIdewktCAHDX0oTEAgrom31qT8F1XGCPDzc6Q25sq
	+7H6nB8i54zq8JnaETkK0DyxKOVpWvi2z0B2X7TbmNpwgILMUER80vAv9zYCjbl/A2kfVsODW1N
	P2vd9gANlhWY5XQ2acf0k3EuhT9SbBtR6m45oBAc5vUL+YHjZ6DinqnFoYVX1qfx5xlpNIZaYfv
	74nJvME/mhv8mdCRLGwfiZt7jUh+mIkrpp7o+zkGRIvMkjLMew6cqn0sZLLeyCSI7MkvGZszHX3
	4STUbh3+bVdnD17TKp5Zyf89GUJxP8ouF0g/nwpx+5zu4dzYC7fNKrSnqbarNuYLvdziDAQvTsT
	ZCoXAjaowIAibAll/SghkfV4elD4rTxhFI6WPKwiNHPN0n+5SH6BmmfaE1sDKPlXyA0g+BshJB9
	35emgNkHznaZ7FR7Zx
X-Received: by 2002:a05:6214:2585:b0:921:d74a:c61a with SMTP id
 6a1803df08f44-923e574dcbdmr40682926d6.49.1797002042125; Fri, 11 Dec 2026
 07:14:02 -0800 (PST)
MIME-Version: 1.0
References: <20261201-mfe-multi-cargo-lock-files-v5-0-6c4eae24ec27@pengutronix.de>
 <20261201-mfe-multi-cargo-lock-files-v5-2-6c4eae24ec27@pengutronix.de>
 <CANNYZj8v_+2kD44JgULOCWX9yHcyME+=qMRxFV=RZMO=ct_OfQ@mail.gmail.com>
 <mttnh5heo7umbsbryljyyojom6r5ckpeeudzgeozrzf26mjw6l@ytviq4wovxpg>
 <CANNYZj9=pAeEqnOf6PatezPo9qrJx0iiN8hjyUeWCL_hkNFNPQ@mail.gmail.com> <vzffoje5jelkdlhu7ybgybfsrocf4y7d3lbi25gth5mdovt4k3@epqxf3h7s623>
In-Reply-To: <vzffoje5jelkdlhu7ybgybfsrocf4y7d3lbi25gth5mdovt4k3@epqxf3h7s623>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Fri, 11 Dec 2026 16:13:50 +0100
X-Gm-Features: Aa3M54oMNnSb5dTFodkr7Am9YQgdxOxZrjOqOVNnq5T0cJaezFtQnLaHhh-MNcw
Message-ID: <CANNYZj_Y7hX-t3K+pY7ReM3KvohDXBGw_=9XnyVScJXJ1Htv+w@mail.gmail.com>
Subject: Re: [OE-core] [PATCH v5 2/4] classes/cargo-update-recipe-crates:
 support v1 Cargo.lock format
To: Marco Felsch <m.felsch@pengutronix.de>
Cc: openembedded-core@lists.openembedded.org, peter.kjellerstedt@axis.com, 
	paul@pbarker.dev, antoine.lubineau@tld-robotics.com, yocto@pengutronix.de
Content-Type: multipart/alternative; boundary="00000000000061b39e06625d2478"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 15:14:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252639

--00000000000061b39e06625d2478
Content-Type: text/plain; charset="UTF-8"

On Fri, 11 Dec 2026 at 15:02, Marco Felsch <m.felsch@pengutronix.de> wrote:

> > I'm afraid I still don't understand the problem. What recipe are you
> > running the update_crates task on, where cfg-if's lockfile in an obsolete
> > format becomes a problem? Why is it  a problem for that task, if the task
> > operates on the lock file of that recipe, which is presumably in the
> > supported, recent format, and recursively lists everything needed?
>
> In our particular case, we rebuild the rust stdlib with size optimized
> options and generate a static linked binary. In this particular case the
> Cargo.lock files of the whole rust stdlib are checked.
>

Thanks, this is a little clearer, but I'm afraid I still don't fully
understand what you are doing. It would be easier if you could point me to
the code, or provide steps to observe the issue.

Here's what I don't understand:

1. libstd-rs recipe in oe-core does not list its dependency crates
separately in SRC_URI, and simply gets them from the unpacked rust release
tarball. Why replace that with an explicit list in SRC_URI, if it's going
to be the same set of crates as what is already in the tarball?

2.  update_crates presumably walks over a source tree and looks at every
Cargo.lock found there. What happens when it finds a Cargo.lock that isn't
in the format it understands? Is this when the 'checksum check' fails, or
at some other point? How does the fail look like?

Alex

--00000000000061b39e06625d2478
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><div dir=3D"ltr">On Fri, 11 Dec 2026 at 1=
5:02, Marco Felsch &lt;<a href=3D"mailto:m.felsch@pengutronix.de" target=3D=
"_blank">m.felsch@pengutronix.de</a>&gt; wrote:</div><div class=3D"gmail_qu=
ote"><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;bo=
rder-left:1px solid rgb(204,204,204);padding-left:1ex">&gt; I&#39;m afraid =
I still don&#39;t understand the problem. What recipe are you<br>
&gt; running the update_crates task on, where cfg-if&#39;s lockfile in an o=
bsolete<br>
&gt; format becomes a problem? Why is it=C2=A0 a problem for that task, if =
the task<br>
&gt; operates on the lock file of that recipe, which is presumably in the<b=
r>
&gt; supported, recent format, and recursively lists everything needed?<br>
<br>
In our particular case, we rebuild the rust stdlib with size optimized<br>
options and generate a static linked binary. In this particular case the<br=
>
Cargo.lock files of the whole rust stdlib are checked.<br></blockquote><div=
><br></div><div>Thanks, this is a little clearer, but I&#39;m afraid I stil=
l don&#39;t fully understand what you are doing. It would be easier if you =
could point me to the code, or provide steps to observe the issue.</div><di=
v><br></div><div>Here&#39;s what I don&#39;t understand:</div><div><br></di=
v><div>1. libstd-rs recipe in oe-core does not list its dependency crates s=
eparately in SRC_URI, and simply gets them from the unpacked rust release t=
arball. Why replace that with an explicit list in SRC_URI, if it&#39;s goin=
g to be the same set of crates as what is already in the tarball?</div><div=
><br></div><div>2.=C2=A0 update_crates presumably walks over a source tree=
=C2=A0and looks at every Cargo.lock found there. What happens when it finds=
 a Cargo.lock that isn&#39;t in the format it understands? Is this when the=
 &#39;checksum check&#39; fails, or at some other point? How does the fail =
look like?</div><div><br></div><div>Alex=C2=A0</div></div></div>
</div>

--00000000000061b39e06625d2478--
