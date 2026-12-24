Received: from mail-vk1-f172.google.com (mail-vk1-f172.google.com [209.85.221.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8784.1798118759115487190
 for <openembedded-core@lists.openembedded.org>;
 Thu, 24 Dec 2026 05:25:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=cxCuZ66B;
 spf=pass (domain: gmail.com, ip: 209.85.221.172, mailfrom: guifecha@gmail.com)
Received: by mail-vk1-f172.google.com with SMTP id 71dfb90a1353d-5f19b8bba8fso1875804e0c.1
        for <openembedded-core@lists.openembedded.org>; Thu, 24 Dec 2026 05:25:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798118758; cv=none;
        d=google.com; s=arc-20260327;
        b=ASn4UcpMNozLOeUtJ+0qTmS7nu3HHYm+kVeiQ/WkUOem6Qp4/mTWLuOsFOyVTzqx5o
         V3uSy8K0Mv5TqnRbMfSQBrM7DVHG6Fuo80+Jz2arHPxp7AEEN6tMwHGE5uu6Ulr07+Nr
         Huq03ABc8KlVe//zTmFR7bU/CyF9FYnEbDOxg6QOttjF9EibjhF3OsyTX0c+KVXjDaHe
         bAItCTVdT0r8pfbqlMalDFBp2Dmqu6cIAXwbH9oAHjGY+4oFzenHjSpAw4z6+3vpSq24
         WmahmtBvjbNBUJZAiDF33kzDJJUoorXq/6zid/oR6/21BhTFieumujn3ySbt8EQW4miq
         9rnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=xIO37M7Lhru089Ht0hIkGktXaXDYQ1vNqyDxxgwCpJQ=;
        fh=V6B2U8pKff+NCXcnfWZrgM9GUDosMYW7CddZFnHGcq8=;
        b=m/1KG4h7OGgEAseWfgV/t9/EZz+2Ru6TEdqup/srhku1gtjzgXBivJVXWL0DKVOR3o
         1djyXdqEPSDJtIrfO8/j1/VyinZKgYFr83uMhTU/rojDJIV8LPGq4RfA0HS2lUmDjWel
         /iRZ9QX/lAP/6gcjwcaKYBgQZ9DfOYP9xKmkaSJcE83TD/7SK+iU79n3IdzwO8xF8K8Z
         XPKgccfFAD7xS//eKfPo7kNMyRZQkUJVkyuJavZzCO8EwP/3Mdxc8ye16jdCbST8VvEG
         lEZA13bp1P0APWjs6HmfpT75Em4H2Gsm96Ia+A3znfXLZD7kcTYcM/0H1x0aJo26duWR
         /A6Q==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798118758; x=1798723558; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xIO37M7Lhru089Ht0hIkGktXaXDYQ1vNqyDxxgwCpJQ=;
        b=cxCuZ66BmQY6W6SUnSJPvtJjtzpGUDzsbFrHfS72exwqqtUvN6jEf6F8XfIcBUmegt
         YXLeLlynaCFbHUvPMjyBaCrBNViORaqwLoixGa+97CWhFew2ADtkGXdpPn7cF6MunLTP
         jJ53DjbfPIVd922vtcyvbSB6nVP9sCKqMnT08A6AH7w263+ln2nN8vekRBMWy4bWQreB
         omxTkRXrFmtpvcvcc2Nv5hqm0AWQNX2pFi4whWHflbXaLGTdz0tPVxynpjxSgA15Wplg
         invHHr3vXV20MG9L5wx78UEy8YmtsTQ8sRorYTzIFhb/GCA1PYLRlQnOtRckBmjPcj8y
         qXkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798118758; x=1798723558;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xIO37M7Lhru089Ht0hIkGktXaXDYQ1vNqyDxxgwCpJQ=;
        b=ONvkf2cQBmAuR3P5PHshZ2gJViFO5X8uDJqnOV25zWYP1z9Ep/HNuteFhMcmI2l15n
         bqglP7aDYoACFLd25gTf9dAFLTekrrNJbJuHfFT9BnroMQ6afMqviHwLula9kZsIW4zy
         yA5UQBlSR7qwQ6fSxQx68JfaVp9PHjnKiveYn9Ri+3ocTBrV3/lOE6+g+Hgg/l2wXxEG
         7LORoEPV3e1myRUI6pidPFBofewr2f9PHCihFRrrAYnTcRPev9ByBonBl87CVZofE1VX
         LyeoT7zT/jXstUtBA4RrEm2L3Q0EiVPbeIhVYG2RSxzu18OVRP9QXwQmQ25LtLDyIRLZ
         DhIA==
X-Gm-Message-State: AB4q+uExpnMzB3+wcj51p90Ry/icY9E+s1OLvNdOVHgaqm0pzAROeY6W
	Rd4999oDOxVTrYiiPem032gl1MZ+a9hrx/aZnpHNnHAGm/BvZA1/cAOtLQ7fZ2GBJupMTgkBD26
	aPO7eNzJsKg6/Z6D7NO46N/+yVAFGno4=
X-Gm-Gg: AZFdTZeLk3JrnUFnSys1zIvTBYVGLyu7+EhphBzJ7iaezgsJYAythPFZgRnH7zLDrUs
	di0aL9aMBxMSLfG4QiWMlI9Du+zjE+OQOvU6X/IejFxTqwyboCA5RJaNauyXOBS9PM6yusbUqb+
	MUwATORSrnUYZcfNGkwolnnCVET7MEcuPmW6G7htng5DACDIDQlgcBPy4zH5lIXg6hLYUjWLMic
	H3Hpad1yMeQdchiVAbzDsRtFgorGtyk+48aeedoyNpYYgs6dOAI8CTJTHnfp68ZsEgTmHjvvoar
	yLcmjSC7d9Enn2R3VDfNQUX59rv/YBJGEygttF5p6nX28V7izTCePv0dOMHzeM7CtG5sZzInVbc
	VgRhO/7MSKw1uUdQDJEYIJ4HKZIahnAa8VODd7UYenCKWu0ct8UfrJUf63bI=
X-Received: by 2002:a05:6122:3c4a:b0:5ea:c77f:2f2f with SMTP id
 71dfb90a1353d-5f1f4b88bc2mr1929642e0c.4.1798118754009; Thu, 24 Dec 2026
 05:25:54 -0800 (PST)
MIME-Version: 1.0
References: <20261221152005.1011666-1-guilherme.gs.santos@ctw.bmwgroup.com>
 <20261221152005.1011666-2-guilherme.gs.santos@ctw.bmwgroup.com> <CANNYZj9jvyf2-gt3q4VZzGkDk2_bZYNKQE985=_s48LfWOkeeg@mail.gmail.com>
In-Reply-To: <CANNYZj9jvyf2-gt3q4VZzGkDk2_bZYNKQE985=_s48LfWOkeeg@mail.gmail.com>
From: Guilherme Santos <guifecha@gmail.com>
Date: Thu, 24 Dec 2026 13:25:43 +0000
X-Gm-Features: Aa3M54qt2o30qDa56A9ka9lue4u9esp9WIkQPtE5TPcf5stgujrAk0VqgMeObA4
Message-ID: <CALikb_xkb89Jx-Y6BsuES0tVrVxaXhqu=y1gd-57aC_+F4dO_w@mail.gmail.com>
Subject: Re: [OE-core] [PATCH 1/2] insane: report crates listed more than once
 in SRC_URI
To: Alexander Kanavin <alex.kanavin@gmail.com>
Cc: openembedded-core@lists.openembedded.org, 
	Alexandre Marques <alexandre.marques@ctw.bmwgroup.com>, 
	guilhermegssantos <guilherme.gs.santos@ctw.bmwgroup.com>, 
	Richard Purdie <richard.purdie@linuxfoundation.org>
Content-Type: multipart/alternative; boundary="00000000000098c99906636125ff"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 24 Dec 2026 13:26:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253650

--00000000000098c99906636125ff
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Alexander,

Thanks for the review. The commit message described the issue poorly,
so here is the problem in more detail.

Issue

The crate fetcher names every download <name>-<version>.crate in
DL_DIR, without the registry. So crate://crates.io/foo/1.0 and
crate://other-registry/foo/1.0 map to the same file. The first entry
creates it and the second one is skipped: it is never downloaded, and
it is not tried as a fallback either. Which entry is used depends on
the order in SRC_URI and on what is already in DL_DIR, not on what the
recipe says.

As a result, a wrong entry only shows up on a clean host, which is
hard to trace. We hit this downstream: a crate was listed on crates.io
(which does not have it) before an internal registry (which does).

How to reproduce

Use this recipe, on master without the patch. Save it as
dupcrate_1.0.bb in any layer:

  SUMMARY =3D "Same crate on two registries"
  HOMEPAGE =3D "https://example.com"
  LICENSE =3D "CLOSED"
  RECIPE_MAINTAINER =3D "Test <test@example.com>"
  INHIBIT_DEFAULT_DEPS =3D "True"

  SRC_URI =3D " \
      crate://example.invalid/api/cargo/fake/unicode-width/0.1.0 \
      crate://crates.io/unicode-width/0.1.0 \
  "
  SRC_URI[unicode-width-0.1.0.sha256sum] =3D
"bc85732b6d55a0d520aaf765536a188d9d993770c28633422f85bb646da61335"

  do_compile[noexec] =3D "True"
  do_install[noexec] =3D "True"

The first URL points to a registry that does not have the crate
(example.invalid stands for it), the second one is crates.io.

1. With an empty DL_DIR, "bitbake dupcrate -c fetch" fails with
   "Unable to fetch URL from any source" for the example.invalid URL.
   crates.io is never tried, and nothing in the error mentions the
duplicate.

2. With unicode-width-0.1.0.crate and unicode-width-0.1.0.crate.done
   already in DL_DIR, the same fetch succeeds without downloading
   anything. The wrong entry goes unnoticed.

3. With the two URLs swapped and an empty DL_DIR, the fetch succeeds
   with a single download from crates.io, and the other entry is
   ignored.

With the patch applied, "bitbake dupcrate -c recipe_qa" fails before
do_fetch, whatever is in DL_DIR:

  ERROR: dupcrate-1.0-r0 do_recipe_qa: QA Issue: dupcrate: crate
  unicode-width 0.1.0 is in SRC_URI more than once:
  crate://example.invalid/api/cargo/fake/unicode-width/0.1.0
  crate://crates.io/unicode-width/0.1.0 [src-uri-bad]

Without the patch, recipe_qa passes for the same recipe.

Proposed fix

insane: report a (name, version) listed more than once in crate://
SRC_URI entries. It runs in do_recipe_qa, before do_fetch, so the
download cache cannot hide it.
cargo-update-recipe-crates: list each crate only once, so the generated
-crates.inc files do not trigger the check.

Do you have a different approach in mind? I am open to flagging only
the case where the same crate and version comes from different
registries (the check currently also flags exact duplicate URLs), or
to handling it in the fetcher, if you think that is better.

Guilherme

Alexander Kanavin <alex.kanavin@gmail.com> escreveu (quarta, 23/12/2026
=C3=A0(s) 10:10):

> On Mon, 21 Dec 2026 at 16:20, guilhermegssantos via openembedded-core
> <guifecha=3Dgmail.com@lists.openembedded.org> wrote:
>
>> The crate fetcher stores each crate as <name>-<version>.crate in DL_DIR,
>> whatever the registry. If SRC_URI lists one crate version from two
>> registries, only the first entry is fetched and the other is skipped. A
>> wrong registry can then go unnoticed while DL_DIR or a mirror holds the
>> file, and the fetch fails only on a clean host.
>>
>> Extend the src-uri-bad check in do_recipe_qa to report any (name,
>> version) listed more than once in crate:// SRC_URI entries. It runs
>> before do_fetch, so the download cache cannot hide the problem.
>>
>
> I'm afraid I do not understand what the actual issue is here. If a crate
> is listed twice, but fetched once (and the second entry is skipped), why =
is
> that a problem? How does the fetch fail 'on a clean host'? Why prohibitin=
g
> duplicates and fetching from only one of several registries is the correc=
t
> solution? If 'wrong registry' is unnoticed, then shouldn't we rather
> support multiple registries in DL_DIR artefact names, and crate unpacking=
,
> rather than prohibiting duplicates?
>
> Neither the commit text, nor the patch content explains this.
>
> Alex
>

--00000000000098c99906636125ff
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr">Hi Alexander,<br><br>Thanks for the revie=
w. The commit message described the issue poorly,<br>so here is the problem=
 in more detail.<br><br>Issue<br><br>The crate fetcher names every download=
 &lt;name&gt;-&lt;version&gt;.crate in<br>DL_DIR, without the registry. So =
crate://<a href=3D"http://crates.io/foo/1.0">crates.io/foo/1.0</a><span cla=
ss=3D"gmail-Apple-converted-space">=C2=A0</span>and<br>crate://other-regist=
ry/foo/1.0 map to the same file. The first entry<br>creates it and the seco=
nd one is skipped: it is never downloaded, and<br>it is not tried as a fall=
back either. Which entry is used depends on<br>the order in SRC_URI and on =
what is already in DL_DIR, not on what the recipe says.<br><br>As a result,=
 a wrong entry only shows up on a clean host, which is<br>hard to trace. We=
 hit this downstream: a crate was listed on<span class=3D"gmail-Apple-conve=
rted-space">=C2=A0</span><a href=3D"http://crates.io">crates.io</a><br>(whi=
ch does not have it) before an internal registry (which does).<br><br>How t=
o reproduce<br><br>Use this recipe, on master without the patch. Save it as=
<br><a href=3D"http://dupcrate_1.0.bb">dupcrate_1.0.bb</a><span class=3D"gm=
ail-Apple-converted-space">=C2=A0</span>in any layer:<br><br>=C2=A0 SUMMARY=
 =3D &quot;Same crate on two registries&quot;<br>=C2=A0 HOMEPAGE =3D &quot;=
<a href=3D"https://example.com">https://example.com</a>&quot;<br>=C2=A0 LIC=
ENSE =3D &quot;CLOSED&quot;<br>=C2=A0 RECIPE_MAINTAINER =3D &quot;Test &lt;=
<a href=3D"mailto:test@example.com">test@example.com</a>&gt;&quot;<br>=C2=
=A0 INHIBIT_DEFAULT_DEPS =3D &quot;True&quot;<br><br>=C2=A0 SRC_URI =3D &qu=
ot; \<br>=C2=A0 =C2=A0 =C2=A0 crate://example.invalid/api/cargo/fake/unicod=
e-width/0.1.0 \<br>=C2=A0 =C2=A0 =C2=A0 crate://<a href=3D"http://crates.io=
/unicode-width/0.1.0">crates.io/unicode-width/0.1.0</a><span class=3D"gmail=
-Apple-converted-space">=C2=A0</span>\<br>=C2=A0 &quot;<br>=C2=A0 SRC_URI[u=
nicode-width-0.1.0.sha256sum] =3D &quot;bc85732b6d55a0d520aaf765536a188d9d9=
93770c28633422f85bb646da61335&quot;<br><br>=C2=A0 do_compile[noexec] =3D &q=
uot;True&quot;<br>=C2=A0 do_install[noexec] =3D &quot;True&quot;<br><br>The=
 first URL points to a registry that does not have the crate<br>(example.in=
valid stands for it), the second one is<span class=3D"gmail-Apple-converted=
-space">=C2=A0</span><a href=3D"http://crates.io">crates.io</a>.<br><br>1. =
With an empty DL_DIR, &quot;bitbake dupcrate -c fetch&quot; fails with<br>=
=C2=A0 =C2=A0&quot;Unable to fetch URL from any source&quot; for the exampl=
e.invalid URL.<br>=C2=A0 =C2=A0<a href=3D"http://crates.io">crates.io</a><s=
pan class=3D"gmail-Apple-converted-space">=C2=A0</span>is never tried, and =
nothing in the<span class=3D"gmail-Apple-converted-space">=C2=A0</span>erro=
r mentions the duplicate.<br><br>2. With unicode-width-0.1.0.crate and unic=
ode-width-0.1.0.crate.done<br>=C2=A0 =C2=A0already in DL_DIR, the same fetc=
h succeeds without downloading<br>=C2=A0 =C2=A0anything. The wrong entry go=
es unnoticed.<br><br>3. With the two URLs swapped and an empty DL_DIR, the =
fetch succeeds<br>=C2=A0 =C2=A0with a single download from<span class=3D"gm=
ail-Apple-converted-space">=C2=A0</span><a href=3D"http://crates.io">crates=
.io</a>, and the other entry is<br>=C2=A0 =C2=A0ignored.<br><br>With the pa=
tch applied, &quot;bitbake dupcrate -c recipe_qa&quot; fails before<br>do_f=
etch, whatever is in DL_DIR:<br><br>=C2=A0 ERROR: dupcrate-1.0-r0 do_recipe=
_qa: QA Issue: dupcrate: crate<br>=C2=A0 unicode-width 0.1.0 is in SRC_URI =
more than once:<br>=C2=A0 crate://example.invalid/api/cargo/fake/unicode-wi=
dth/0.1.0<br>=C2=A0 crate://<a href=3D"http://crates.io/unicode-width/0.1.0=
">crates.io/unicode-width/0.1.0</a><span class=3D"gmail-Apple-converted-spa=
ce">=C2=A0</span>[src-uri-bad]<br><br>Without the patch, recipe_qa passes f=
or the same recipe.<br><br>Proposed fix<br><br>insane: report a (name, vers=
ion) listed more than once in crate://<br>SRC_URI entries. It runs in do_re=
cipe_qa, before do_fetch, so the<br>download cache cannot hide it.</div><di=
v dir=3D"ltr">cargo-update-recipe-crates: list each crate only once, so the=
 generated -crates.inc files do not trigger the check. =C2=A0<br><br>Do you=
 have a different approach in mind? I am open to flagging only<br>the case =
where the same crate and version comes from different<br>registries (the ch=
eck currently also flags exact duplicate URLs), or<br>to handling it in the=
 fetcher, if you think that is better.<br><br>Guilherme</div></div><br><div=
 class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=3D"gmai=
l_attr">Alexander Kanavin &lt;<a href=3D"mailto:alex.kanavin@gmail.com">ale=
x.kanavin@gmail.com</a>&gt; escreveu (quarta, 23/12/2026 =C3=A0(s) 10:10):<=
br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8e=
x;border-left:1px solid rgb(204,204,204);padding-left:1ex"><div dir=3D"ltr"=
><div dir=3D"ltr"><div dir=3D"ltr"><div dir=3D"ltr"><div dir=3D"ltr">On Mon=
, 21 Dec 2026 at 16:20, guilhermegssantos via openembedded-core &lt;guifech=
a=3D<a href=3D"mailto:gmail.com@lists.openembedded.org" target=3D"_blank">g=
mail.com@lists.openembedded.org</a>&gt; wrote:</div><div class=3D"gmail_quo=
te"><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;bor=
der-left:1px solid rgb(204,204,204);padding-left:1ex">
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
</blockquote></div>

--00000000000098c99906636125ff--
