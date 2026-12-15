Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2078.1797358576597674200
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 10:16:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=PHmGRTze;
 spf=pass (domain: gmail.com, ip: 209.85.219.50, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-923e570583cso7883676d6.2
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 10:16:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797358575; cv=none;
        d=google.com; s=arc-20260327;
        b=NJS8LMM7NlEQ7BD3VYL4xMJVJVRfW/zlRrr1SvUqXLfpKUJKQ32PFJFCx2uwKSvgzS
         6tcpht++hEUVE/TyeQvG/6b9pxUV5ALfCapmygZjQ/zKEPcjnniN71l/C4zCyKxo3XSE
         WYhkQ3iwtAagHKtZWQGPr4/CzrV94BqewYgcCeEmeo3c5tRuFPFge0DXo4WrgRvHnV8b
         io7qfsqmEVW95UjZkAi6EQH+6g8qFMF/Rg/PT4k4or27DfxvnqGHLnU9nDCmqJ0IRQO8
         5DpqO33icin5QP2ZmyDuNdB7GdFvpL1mMj2/5yPj+M0uShfpCxCtCd5SSjheU4NLN9Sj
         667g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=vcPWMSR3f27dkHhlD+edT6MWrbmduRTSTe9j+DAGGm0=;
        fh=Al63iBqpnWdxoGOyXQs96BAws153C5gqvfsj//rJxCE=;
        b=ahu61CJ86QuZPqVOiJQPk1g3Cm3mDSKxAbIpwpYQvpg3KQs+rbjlWb1VnayOOMoX//
         PTHd2N7KSuQqFkg780gcdVfTt/JfCg1InmKjokExYT2JRZwaWLgn5lmboZozD9IoDKq3
         0TU6xwzOkeiG7yF6UjY1uqM10SQWUozrzTQn3AMlWGB6bsiZ5/FwMETrH7/178fHFNsD
         jD5x+yzdvj9OSZ5uFj9zYDcz4l2p4SjwFFC+tu/RIuI8bTrRFkYEoDgkkLiJg/5QC4kr
         TM0UjY5DaBPtbRLzbtvxklP0yD4gqf8kAXeZPhCTpU/oHMaoe6mY/BcVcQPiI0bUy1ZQ
         5m8g==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797358575; x=1797963375; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vcPWMSR3f27dkHhlD+edT6MWrbmduRTSTe9j+DAGGm0=;
        b=PHmGRTzey6WtK0uYyHSbSPraW3dGVbM8o2ehyNHf0eZxAdqYhBraYDkVjy6U39ClDp
         EczEIPqweuXpLwQBVL0V4B5SpfS88/c6ANc31WnRB/y3ftsMvl5STI6KTY5ZHliEjytt
         XdFdhLxoxiTbpWwdHl81G2XfenTpstsjFZz2NP8sT4c1lEMA+PVivGKdhTeKkjXMjabO
         1omwDXTScKnDmC/OA8DW2q3h/y+lQ/emkJhpedwzdGNrP14XhtPs66fyHTEZ9aZ/M9aG
         tPEQIdzMeJYsbKGyweyzvaCYTIICmYbsnrHC32CoJxS9nL6PsBf/sZBU+zvTbzJoaXJS
         EwMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358575; x=1797963375;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vcPWMSR3f27dkHhlD+edT6MWrbmduRTSTe9j+DAGGm0=;
        b=DhPDuJMe7EDteNcmDNoCAqcbKFLvI6Vc+PBXVZ5PoszanhSnQ64SfzgiqQtoBDraTC
         33WbCEIunHPG7YHLtipfS69kLpocf+bzf27kz70CRj0Bs0W1x8upBJcDc4iO3/0Cjy/O
         kbe0cgVL0DZrmjUroZnRFbRIwPnhtKWlZjrtGF1mkLdIrMLz2E/3aODCSuW0m1aLB1tw
         SOjRb0WL6D60NRa/VnJBFZyXQcOnKpscpTuRX/q0bouQYo62tasvR83cepk6NhRlSHCx
         au+RerTlCqvAJW8PpyQ/b+1l36nYXnyxp6cVXxS+m3V0hoMX82akD1bANXfscUrBiqIW
         lBBg==
X-Gm-Message-State: AB4q+uGkxoAPzImwWOZWPr9voKTuDR5WTnzAR2tL919zR0Yw73BIoY3a
	Qq60LyBqww2OC+HmqnAjTADZSILoE/iu3H/uLqJDyBX12OH07vz3YJ/hBtCqUU4G7jLzdLtmc42
	ElWA3BsUMsUjVjfejeHOVCVK8nCCDHis=
X-Gm-Gg: AZFdTZeW9UWl+sFTGAJ6Yzv+VSNNKN6WDghw1cK+ia22JPRx9j2LWk5oI7wRXYaL9mg
	eMyfLWHH2HmT0+YoIgStreoRE4bNRubwgxhcE61SdNWgFZja9f0w4s/3CquGsUMT92aIDeUShBF
	+Vnh+85oxPqfptTppZWX2ZOv7jMbs6yzADqjuPdZS003+XfOjNRIyL/kM5lbman4sXEhz1YM9I/
	LIaF1afli05ftJtTgd3sDUnmIXv2kHGDqYpTfSm4nLgrejHyn47MeT+ZOcS2Sm4mGBvbXHmJdZc
	XYU89jjEFiNopMbc6yFAIXKFb6WOVgDg4p1HDKWwAJVN+6qK5w0p2yNPMNGvCDIKOYjo51NZINr
	7xjTE84Fj6XKNO5dsRbH+8Lfkl9UD9Y4N0xZD74l2+7S/NcOY7W5XESPRZ/Qwc1KimdskfGHs
X-Received: by 2002:a05:6214:3bc3:b0:91c:81c4:e662 with SMTP id
 6a1803df08f44-924356195f5mr1461216d6.8.1797358575398; Tue, 15 Dec 2026
 10:16:15 -0800 (PST)
MIME-Version: 1.0
References: <20261215-meta-skeleton-tests-v1-1-230ee883474a@bootlin.com>
In-Reply-To: <20261215-meta-skeleton-tests-v1-1-230ee883474a@bootlin.com>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Tue, 15 Dec 2026 19:16:03 +0100
X-Gm-Features: Aa3M54qOSi9VsK0IPpV2PCGxJDvk8XXBKPHxFGUo4k4n5B335xH2P4fqTm1ERfU
Message-ID: <CANNYZj9-QAh8G-MbyNXpC6cVkRK2Hb-q9JHbVYGB6Cp-FWoaxg@mail.gmail.com>
Subject: Re: [OE-core] [PATCH] meta-skeleton: add an example selftest
To: antonin.godard@bootlin.com
Cc: openembedded-core@lists.openembedded.org, 
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: multipart/alternative; boundary="0000000000006bb4740662b0277e"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 18:16:22 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252933

--0000000000006bb4740662b0277e
Content-Type: text/plain; charset="UTF-8"

On Tue, 15 Dec 2026 at 11:47, Antonin Godard via openembedded-core
<antonin.godard=bootlin.com@lists.openembedded.org> wrote:

> In meta-skeletin, show how layers can add their own selftests by simply
> creating the expected directory layout in lib/.
>

I wonder if we should have a selftest for this selftest, e.g. one of the
tests in meta/lib/oeqa/selftest/cases/bblayers.py that adds meta-skeleton
could run 'oe-selftest -l' and verify that this selftest is in the output?

Alex


> [YOCTO #12292]
>
> Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
> ---
>  .../lib/oeqa/selftest/cases/skeleton_test.py       | 26
> ++++++++++++++++++++++
>  1 file changed, 26 insertions(+)
>
> diff --git a/meta-skeleton/lib/oeqa/selftest/cases/skeleton_test.py
> b/meta-skeleton/lib/oeqa/selftest/cases/skeleton_test.py
> new file mode 100644
> index 0000000000..6fd092e292
> --- /dev/null
> +++ b/meta-skeleton/lib/oeqa/selftest/cases/skeleton_test.py
> @@ -0,0 +1,26 @@
> +from oeqa.selftest.case import OESelftestTestCase
> +
> +class SkeletonTest(OESelftestTestCase):
> +
> +    def test_skeleton_test(self):
> +        """
> +        Summary:  This is a fake test for meta-skeleton, for demo
> purposes.
> +        Expected: Expected result of the test should be described here.
> +        Product:  name of the layer here.
> +        Author:   Optional author name.
> +        """
> +
> +        # You can run bitbake command with the bitbake() helper.
> +        bitbake('somerecipe -c sometask')
> +
> +        # You can obtain variable values too.
> +        get_bb_var('SOMEVAR', 'somerecipe')
> +
> +        # Otherwise, you can run specific commands, get the result.
> +        result = runCmd('somecommand')
> +
> +        # And make some comparisons with it, using helpers from the pytest
> +        # Python module.
> +        self.assertEqual(result.output, "somestring")
> +
> +        # See other tests in openembedded-core for more examples.
>
> ---
> base-commit: 558ccd383871d5a9e6e9189f0335dea3401b45e2
> change-id: 20261215-meta-skeleton-tests-3e7b40e48b24
>
>
> -=-=-=-=-=-=-=-=-=-=-=-
> Links: You receive all messages sent to this group.
> View/Reply Online (#252873):
> https://lists.openembedded.org/g/openembedded-core/message/252873
> Mute This Topic: https://lists.openembedded.org/mt/122772384/1686489
> Group Owner: openembedded-core+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-core/unsub [
> alex.kanavin@gmail.com]
> -=-=-=-=-=-=-=-=-=-=-=-
>
>

--0000000000006bb4740662b0277e
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr">On Tue, 15 Dec 2026 at 11:47, Antonin God=
ard via openembedded-core &lt;antonin.godard=3D<a href=3D"mailto:bootlin.co=
m@lists.openembedded.org">bootlin.com@lists.openembedded.org</a>&gt; wrote:=
</div><div class=3D"gmail_quote gmail_quote_container"><blockquote class=3D=
"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(2=
04,204,204);padding-left:1ex">In meta-skeletin, show how layers can add the=
ir own selftests by simply<br>
creating the expected directory layout in lib/.<br></blockquote><div><br></=
div><div>I wonder if we should have a selftest for this selftest, e.g. one =
of the tests in=C2=A0meta/lib/oeqa/selftest/cases/bblayers.py that adds met=
a-skeleton could run &#39;oe-selftest -l&#39; and verify that this selftest=
 is in the output?</div><div><br></div><div>Alex</div><div>=C2=A0</div><blo=
ckquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left=
:1px solid rgb(204,204,204);padding-left:1ex">
[YOCTO #12292]<br>
<br>
Signed-off-by: Antonin Godard &lt;<a href=3D"mailto:antonin.godard@bootlin.=
com" target=3D"_blank">antonin.godard@bootlin.com</a>&gt;<br>
---<br>
=C2=A0.../lib/oeqa/selftest/cases/skeleton_test.py=C2=A0 =C2=A0 =C2=A0 =C2=
=A0| 26 ++++++++++++++++++++++<br>
=C2=A01 file changed, 26 insertions(+)<br>
<br>
diff --git a/meta-skeleton/lib/oeqa/selftest/cases/skeleton_test.py b/meta-=
skeleton/lib/oeqa/selftest/cases/skeleton_test.py<br>
new file mode 100644<br>
index 0000000000..6fd092e292<br>
--- /dev/null<br>
+++ b/meta-skeleton/lib/oeqa/selftest/cases/skeleton_test.py<br>
@@ -0,0 +1,26 @@<br>
+from oeqa.selftest.case import OESelftestTestCase<br>
+<br>
+class SkeletonTest(OESelftestTestCase):<br>
+<br>
+=C2=A0 =C2=A0 def test_skeleton_test(self):<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;&quot;&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 Summary:=C2=A0 This is a fake test for meta-sk=
eleton, for demo purposes.<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 Expected: Expected result of the test should b=
e described here.<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 Product:=C2=A0 name of the layer here.<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 Author:=C2=A0 =C2=A0Optional author name.<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;&quot;&quot;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 # You can run bitbake command with the bitbake=
() helper.<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 bitbake(&#39;somerecipe -c sometask&#39;)<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 # You can obtain variable values too.<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 get_bb_var(&#39;SOMEVAR&#39;, &#39;somerecipe&=
#39;)<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 # Otherwise, you can run specific commands, ge=
t the result.<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 result =3D runCmd(&#39;somecommand&#39;)<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 # And make some comparisons with it, using hel=
pers from the pytest<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 # Python module.<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 self.assertEqual(result.output, &quot;somestri=
ng&quot;)<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 # See other tests in openembedded-core for mor=
e examples.<br>
<br>
---<br>
base-commit: 558ccd383871d5a9e6e9189f0335dea3401b45e2<br>
change-id: 20261215-meta-skeleton-tests-3e7b40e48b24<br>
<br>
<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
Links: You receive all messages sent to this group.<br>
View/Reply Online (#252873): <a href=3D"https://lists.openembedded.org/g/op=
enembedded-core/message/252873" rel=3D"noreferrer" target=3D"_blank">https:=
//lists.openembedded.org/g/openembedded-core/message/252873</a><br>
Mute This Topic: <a href=3D"https://lists.openembedded.org/mt/122772384/168=
6489" rel=3D"noreferrer" target=3D"_blank">https://lists.openembedded.org/m=
t/122772384/1686489</a><br>
Group Owner: <a href=3D"mailto:openembedded-core%2Bowner@lists.openembedded=
.org" target=3D"_blank">openembedded-core+owner@lists.openembedded.org</a><=
br>
Unsubscribe: <a href=3D"https://lists.openembedded.org/g/openembedded-core/=
unsub" rel=3D"noreferrer" target=3D"_blank">https://lists.openembedded.org/=
g/openembedded-core/unsub</a> [<a href=3D"mailto:alex.kanavin@gmail.com" ta=
rget=3D"_blank">alex.kanavin@gmail.com</a>]<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
<br>
</blockquote></div></div>

--0000000000006bb4740662b0277e--
