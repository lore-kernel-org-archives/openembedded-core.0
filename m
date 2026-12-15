Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6538.1797371157943789710
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 13:45:58 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=DL44p2zH;
 spf=pass (domain: gmail.com, ip: 209.85.219.51, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-921d1820958so19027546d6.1
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 13:45:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797371157; cv=none;
        d=google.com; s=arc-20260327;
        b=eJKn78kD+osyw1CRuk/SsFAG6uw2OukkZARkUu3KL21nveK00ZTC1rIa88IHgEW4qm
         O4ig7grb64cUOiwO2NEWZe0FF6sg+7xjSd6jJKaGIVDM5XHa/exnCQ54vC8UcEpqHVEq
         7jdFO6JRpLKgLH1ltmfflsIc/1OlShqbFbwAo+y9OUYVaUkhmcw0i9WVnFG9vU+P8lRX
         Sh1sCpBhQSt3vaeGG1MKhggzK5orh/b5WcW5tUNGNMM7K2X6XU8N2Qte5gaoSYRSkEjF
         h1G5JSPFMlJDEdOcOgiqKYrBU/vMBhLIWZAxq7NEqEzAOwdtDhO6ZG3rNOslZpxPSNEU
         GOjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=pGaWTaY+MWasnLf1+fTT27An1kSGQ43y0dWVqvDjbE4=;
        fh=Iw8YmxFcf416a7gFVzs6bEZHqWbxwSnbTtjg0XnWXEY=;
        b=JpQ71g8uA6/3kxxn+PMv860yV1dgZKc4CinXQzxjpxaTLkGc8Ep9K5lihwmkUjlrNn
         UDLmOYVm6HALoNG5L+LE343BQT0POfBi6ZV2qFtipmkWAhzA5e74athAunuHNqO3FYhW
         BTQQXmaUk/kFBgikCUaNCyLv7NTaQlGacdkBPQAiJy73bmd0uWjfkumuGlrctL0DKz4C
         cO96bKa+PFWoYzli/obGFPxkU70UT4LcGyhxhA3mO+E951InC6OvbnuT9HxfGOCxiF8c
         nsq0+mu6BmWlbeFln099PGT2XIG9iY2FemC6joaGk3u01lkdxzgtiOvGsNSmXlUw0DB7
         H4WQ==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797371157; x=1797975957; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pGaWTaY+MWasnLf1+fTT27An1kSGQ43y0dWVqvDjbE4=;
        b=DL44p2zHFEtQbx+57MpNACc/eKqoYoIH60AxdBzZ+oBVtJflwTKK1nsT5aOE0Hp4iQ
         1gw+UYNlrBKl0hm2bVZLvqTDRXp08u8/p4iG7ESrTSHU7gCVAlc5DUoV3iDiy8wTaATL
         d1CqQ3g0lM8u1BuHI0+RpVAYIGPx+toL/pF5RghDvOis8XjeIBr1RylLI6j2eI6VTePC
         3JasbFyZj2SsDWeYad/Cfq5lMvr0OmRoEv1BjD7GqI++TIh+CUS/9mHJit5+PejHzQ0K
         mQPadvs7Oeu20Ko+x4ybS5ViCPghx6d0onrNFlte00txrbOZ/WGC8vpPFY5RkQV3fVYi
         XM7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371157; x=1797975957;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pGaWTaY+MWasnLf1+fTT27An1kSGQ43y0dWVqvDjbE4=;
        b=zEdHBbPfceMsr/Vl5zqBjiZibHv+V/rq5TDClJG1+HYdbEkC99YmIRRHXsWWAMiCtH
         4hPXxO+3oV8D8eRPi7NikT2O7xk4Qz57KOJTKBjItpVtQzQwzV08IknbLai11N/I/9fT
         gj6bbK/oTpd6qKO2YnqzPnRRnfZvFfJbuApuKadAn+vK7OgFNIsK3n5cj9gV+tM+9XMS
         i8zKQX/6n5DO2CKqfoMMceKLnOfDEPsxFsRb31hFpFS//fD+sZpKbiqnAgwPoTQSfg/p
         qhQDYCAdPVEDmFif3f246tvBjws4ciUZPyvJDxQBxjQBxSiz1lj4drwtI/ZXcE3Th0Xs
         CdLw==
X-Forwarded-Encrypted: i=1; AL+hErFtJY/Jiagn9v0h6O4/dxqFxbX019bMFmv5NFUcEymuZojBU0D3XSTQv8M5Os2bJ3Uo+Jif8Wb1Jl37UWbs+rWi1Q==@lists.openembedded.org
X-Gm-Message-State: AB4q+uGwERWZ7HhBnwo2fN+VNKBuBz1zuWZiha44KG3mdpcLElES/k4U
	/6GiWgleIq7ZbDvec8TFwchnLsJmeKgzrW8MVym6Nnr7vZGdXpTu00iA9DbSDydEReKvGWB/qPU
	G40h+bkJPIJrESYdURSU+eWvsUvsOLfs=
X-Gm-Gg: AZFdTZeIkeJw7VDqjNvtc23NcXki9rggzHHZrQFpbVTgVb24I55ISJoPAvapsswkBxg
	8Vj75dNMyWl43LyELOFfcQPsg93HHM2H2B8ygBnXLvC+HgbDh9vviLy/T3QcPVybSjx3H39hHwD
	tkmLbbiclDg9QGxX2zOaOVdb2wsnbkfbzJDvMznuv52377Zqkr4UXyS9PN67xAL0G+/7FILkBVO
	wdfkh5TUUfl2y4Yyv8fj+oX0s6LzHH9mG/wjtC/JALZIr62/mMT4opvdJYTNlDDieI48Jc3vQTA
	txG8bOLW8nFl5y9m1uCUo9viw6qufv7ZWkn5LubI1oaD6jMM53SGjwpFaMZFANfjfcKx/WiomDg
	fHllNzRUIt7/2r5w1B1iV9v6BFLOoCUVdc/GfSWGH7pki6BjYFUSur0zmlkRgrnK1whilVgg=
X-Received: by 2002:a05:6214:240a:b0:921:b17f:a6e4 with SMTP id
 6a1803df08f44-924369df885mr4859506d6.15.1797371156774; Tue, 15 Dec 2026
 13:45:56 -0800 (PST)
MIME-Version: 1.0
References: <20261201-mfe-multi-cargo-lock-files-v5-2-6c4eae24ec27@pengutronix.de>
 <CANNYZj8v_+2kD44JgULOCWX9yHcyME+=qMRxFV=RZMO=ct_OfQ@mail.gmail.com>
 <mttnh5heo7umbsbryljyyojom6r5ckpeeudzgeozrzf26mjw6l@ytviq4wovxpg>
 <CANNYZj9=pAeEqnOf6PatezPo9qrJx0iiN8hjyUeWCL_hkNFNPQ@mail.gmail.com>
 <vzffoje5jelkdlhu7ybgybfsrocf4y7d3lbi25gth5mdovt4k3@epqxf3h7s623>
 <CANNYZj_Y7hX-t3K+pY7ReM3KvohDXBGw_=9XnyVScJXJ1Htv+w@mail.gmail.com>
 <l5ogadq4dfkqvvtxvz525rlnaeads4b4tt7vrzdbtaxepmlcop@yqcfrokogupm>
 <CANNYZj_6VETBkaGVH0diMJvXDAO8oe_Bs=gbGApTUHdMUeU8Lg@mail.gmail.com>
 <yfirk6gjymxlwvqdmpvkq6o2ihxwxrw3hthpfi7umqdprb4ywt@2p2ff43veugp>
 <CANNYZj8qgZDqbpA6v9DETZUDX8K9ZbPboxoar-BF8NSuDkjh3w@mail.gmail.com> <usvy6eeaehhimagavbpvexhuiokg4hyykmkm6yanvk2fwffhbn@zlie7tx5nanz>
In-Reply-To: <usvy6eeaehhimagavbpvexhuiokg4hyykmkm6yanvk2fwffhbn@zlie7tx5nanz>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Tue, 15 Dec 2026 22:45:45 +0100
X-Gm-Features: Aa3M54pexVWa_P4WC5RO2uP-wCBvC3me_gzeK8jDqSuXXP6dtfWiw7ZKP6_UlWQ
Message-ID: <CANNYZj8=PBYnfKtp8a07nDsnpyzB3d8ntEnhqfZ++mGtLbNk5g@mail.gmail.com>
Subject: Re: [yocto] [OE-core] [PATCH v5 2/4] classes/cargo-update-recipe-crates:
 support v1 Cargo.lock format
To: Marco Felsch <m.felsch@pengutronix.de>
Cc: antoine.lubineau@tld-robotics.com, yocto@pengutronix.de, paul@pbarker.dev, 
	peter.kjellerstedt@axis.com, openembedded-core@lists.openembedded.org
Content-Type: multipart/alternative; boundary="00000000000054446d0662b31582"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 21:46:08 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252954

--00000000000054446d0662b31582
Content-Type: text/plain; charset="UTF-8"

On Tue, 15 Dec 2026 at 22:02, Marco Felsch <m.felsch@pengutronix.de> wrote:

> > Before we discuss further, I forgot to mention another problem: if
> oe-core
> > updates the rust recipe to a newer version, then the list of standard
> > library crates generated by update_crates task from a previous version's
> > sysroot installation and written into SRC_URI in a recipe becomes
> > mismatched with it. And that will invite trouble and mysterious failures.
>
> The recipe would need to run update_crates in this case, of course. Is
> this really an issue? Layers are updated on purpose and during such an
> layer update, you can run the update_crates. E.g. the CI runs dependabot
> and $user needs to fix the fallout. No rust ecosystem version bump -> no
> changes, bumps exist -> run update_crates.
>

This creates a never-ending cycle of breakage followed by fixing, and
tightly couples your layer to a particular set of revisions in oe-core
where things 'work', and I am strongly against that. Layers and recipes
should be written to be resilient against changes in other layers, and not
in a way that actively invites breakage and needs exactly matching specific
revisions (prescribed by bitbake-setup, or kas, or some horrid custom shell
script) to work. Adding a new layer to an existing yocto build by directly
cloning it by hand should 'just work' without having to figure out why
bitbake is failing.


> Sorry but I don't get this. OE-Core provide a certain rust version. In
> case the version is updated, the recipe needs to be updated as well.
> OE-Core defines the rust version to use. I've never seen a multi
> rust-version case. Either the whole system uses 1.98.1 or 1.100.1 but
> not both.
>

Oe-core has only one rust version, but you can obtain other versions for
example from here
https://git.yoctoproject.org/meta-lts-mixins/refs/

So one user may want to use the standard stable oe-core rust, and another
may want newer rust from the lts-mixin layer. With hard-coded list of
crates you can't support more than one.


> I've checked rust-source.inc and common-source.inc you mentioned
> previously. This doesn't fit my use-case for my-package_1.0.bb since it
> is supposed to be used for the rust ecosystem recipes and not for
> arbitrary rust application/libraries recipes.
>

Yes, I didn't look at them carefully. They're not generally reusable.


>
> What I've thought about is something like this:
>  - a small class, say cargo-build-std.bbclass:
>
>    DEPENDS += "rust-native"
>    do_configure:append() {
>        for c in ${STAGING_LIBDIR_NATIVE}/rustlib/src/rust/vendor/*; do
>            [ -e ${CARGO_VENDORING_DIRECTORY}/$(basename $c) ] || \
>                ln -s $c ${CARGO_VENDORING_DIRECTORY}/
>        done
>    }
>
>  - and the recipe pulls it via cargo-build-std
>
> I think this goes in the same direction as you mentioned. Either way is
> fine for me but it's important to have a mainline solution. I don't want
> hacks nor local workarounds.
>

Yes, something like this should work. If this build-std feature graduates
from the unstable, nightly-only status that it's currently in [1], then we
can think of supporting it directly in oe-core, maybe via PACKAGECONFIG in
rust that pushes the vendored crates to sysroot.

[1] https://doc.rust-lang.org/cargo/reference/unstable.html#build-std

That being said, the cfg-if v1 issue isn't solved by this. Sure I can
> ignore it since I'm no longer triggered with a solution I've suggested
> above, but other could still trigger it.
>

If they do then we can reconsider. In normal, intended usage of the
update-crates class and task (building a supported, maintained rust
application) v1 lockfiles should never happen.

Alex

--00000000000054446d0662b31582
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr">On Tue, 15 Dec 2026 at 22:02, Marco Felsc=
h &lt;<a href=3D"mailto:m.felsch@pengutronix.de">m.felsch@pengutronix.de</a=
>&gt; wrote:</div><div class=3D"gmail_quote gmail_quote_container"><blockqu=
ote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px=
 solid rgb(204,204,204);padding-left:1ex">&gt; Before we discuss further, I=
 forgot to mention another problem: if oe-core<br>
&gt; updates the rust recipe to a newer version, then the list of standard<=
br>
&gt; library crates generated by update_crates task from a previous version=
&#39;s<br>
&gt; sysroot installation and written into SRC_URI in a recipe becomes<br>
&gt; mismatched with it. And that will invite trouble and mysterious failur=
es.<br>
<br>
The recipe would need to run update_crates in this case, of course. Is<br>
this really an issue? Layers are updated on purpose and during such an<br>
layer update, you can run the update_crates. E.g. the CI runs dependabot<br=
>
and $user needs to fix the fallout. No rust ecosystem version bump -&gt; no=
<br>
changes, bumps exist -&gt; run update_crates.<br></blockquote><div><br></di=
v><div>This creates a never-ending cycle of breakage followed by fixing, an=
d tightly couples your layer to a particular set of revisions in oe-core wh=
ere things &#39;work&#39;, and I am strongly against that. Layers and recip=
es should be written to be resilient against changes in other layers, and n=
ot in a way that actively invites breakage and needs exactly matching speci=
fic revisions (prescribed by bitbake-setup, or kas, or some horrid custom s=
hell script) to work. Adding a new layer to an existing yocto build by dire=
ctly cloning it by hand should &#39;just work&#39; without having to figure=
 out why bitbake is failing.</div><div>=C2=A0</div><blockquote class=3D"gma=
il_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,2=
04,204);padding-left:1ex">
Sorry but I don&#39;t get this. OE-Core provide a certain rust version. In<=
br>
case the version is updated, the recipe needs to be updated as well.<br>
OE-Core defines the rust version to use. I&#39;ve never seen a multi<br>
rust-version case. Either the whole system uses 1.98.1 or 1.100.1 but<br>
not both.<br></blockquote><div><br></div><div>Oe-core has only one rust ver=
sion, but you can obtain other versions for example from here</div><div><a =
href=3D"https://git.yoctoproject.org/meta-lts-mixins/refs/">https://git.yoc=
toproject.org/meta-lts-mixins/refs/</a></div><div><br></div><div>So one use=
r may want to use the standard stable oe-core rust, and another may want ne=
wer rust from the lts-mixin layer. With hard-coded list of crates you can&#=
39;t support more than one.</div><div>=C2=A0=C2=A0</div><blockquote class=
=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rg=
b(204,204,204);padding-left:1ex">
I&#39;ve checked rust-source.inc and common-source.inc you mentioned<br>
previously. This doesn&#39;t fit my use-case for <a href=3D"http://my-packa=
ge_1.0.bb" rel=3D"noreferrer" target=3D"_blank">my-package_1.0.bb</a> since=
 it<br>
is supposed to be used for the rust ecosystem recipes and not for<br>
arbitrary rust application/libraries recipes.<br></blockquote><div><br></di=
v><div>Yes, I didn&#39;t look at them carefully. They&#39;re not generally =
reusable.</div><div>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"=
margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-lef=
t:1ex">
<br>
What I&#39;ve thought about is something like this:<br>
=C2=A0- a small class, say cargo-build-std.bbclass:<br>
<br>
=C2=A0 =C2=A0DEPENDS +=3D &quot;rust-native&quot;<br>
=C2=A0 =C2=A0do_configure:append() {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0for c in ${STAGING_LIBDIR_NATIVE}/rustlib/src/ru=
st/vendor/*; do<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0[ -e ${CARGO_VENDORING_DIRECTORY}/=
$(basename $c) ] || \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ln -s $c ${CARGO_VEN=
DORING_DIRECTORY}/<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0done<br>
=C2=A0 =C2=A0}<br>
<br>
=C2=A0- and the recipe pulls it via cargo-build-std<br>
<br>
I think this goes in the same direction as you mentioned. Either way is<br>
fine for me but it&#39;s important to have a mainline solution. I don&#39;t=
 want<br>
hacks nor local workarounds.<br></blockquote><div><br></div><div>Yes, somet=
hing like this should work. If this build-std feature graduates from the un=
stable, nightly-only status that it&#39;s currently in [1], then we can thi=
nk of supporting it directly in oe-core, maybe via PACKAGECONFIG in rust th=
at pushes the vendored crates to sysroot.</div><div><br></div><div>[1]=C2=
=A0<a href=3D"https://doc.rust-lang.org/cargo/reference/unstable.html#build=
-std">https://doc.rust-lang.org/cargo/reference/unstable.html#build-std</a>=
</div><div><br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px =
0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">
That being said, the cfg-if v1 issue isn&#39;t solved by this. Sure I can<b=
r>
ignore it since I&#39;m no longer triggered with a solution I&#39;ve sugges=
ted<br>
above, but other could still trigger it.<br></blockquote><br></div><div cla=
ss=3D"gmail_quote gmail_quote_container">If they do then we can reconsider.=
 In normal, intended usage of the update-crates class and task (building a =
supported, maintained rust application) v1 lockfiles should never happen.</=
div><div class=3D"gmail_quote gmail_quote_container"><br></div><div class=
=3D"gmail_quote gmail_quote_container">Alex</div></div>

--00000000000054446d0662b31582--
