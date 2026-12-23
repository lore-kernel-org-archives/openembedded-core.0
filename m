Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8220.1798023354180513029
 for <openembedded-core@lists.openembedded.org>;
 Wed, 23 Dec 2026 02:55:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=aTZvJe3x;
 spf=pass (domain: gmail.com, ip: 209.85.219.41, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-9264e81898bso11067876d6.3
        for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 02:55:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798023353; cv=none;
        d=google.com; s=arc-20260327;
        b=e0JBHg6MQ58s98Jkde79APUdTkc/rpICQzejXR8iV3+QwJGSXpdznvyZtnUFW1buoy
         RI59hd/0T7UZ2KilWobvBhNgwHGXtW/qVIfN89l18iY5vke9dV76EDeKtODUaIwP3vIZ
         eZUNt+j6WVIjpNdO1LU537Fcl/0/8wwkJhqAgmtic7KekoGCKiMKTuou4bpLVFOqdTCQ
         MRfBL+6O1+naI3cAICrk/ZIqVwKPi80YT9IPDxTVE+SXHa5tJ4m3PU+E5tPCfYpUn0Z9
         75TKHm/Tv0dze0sdBpa/xUWJ+bZiS2MwaRNPPSr9zMk5z3TONBtoZ+CB8yARfJA4hStM
         2CFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3QN4n8Kod8V7Z0RkzpCUN7BmJ6Px8ETMnuH4L28Vv94=;
        fh=T/fsg7iS0SwrrocXY4dGrG2IAHBdryhxU+jO0W/OZc4=;
        b=bPUtqxnpcGSFWqqh3mEmzorBRS9LPE9RXUhzLiXFNm6COVrzL+29cwmjUYpF8ew3os
         z07blTdfmwPMnuAAVztiTw4AVfWj6tp6yliFIZPtPKt6W343hMiBml5F8MYm1VfRg7xK
         uuvEkgIRlHH0qQdOhpZPPzMF2eKrWLGz5vw/MZoBKHXOmpdyZ2vFbIKQkhJPMpK6lMaC
         DOpvVhDdc1leHwlHXnJYfMKHp2gd/aVW9bFFYBhJsECsob3mxT1H2j0Jsp8+It31hI+M
         6aqEkFLR9UIyYj59+6Vu+uPiRGy5jejLr6VOIlJrUiz5a50wIEJfs4Q3Ei1Un2f/m+O1
         XW1w==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798023353; x=1798628153; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3QN4n8Kod8V7Z0RkzpCUN7BmJ6Px8ETMnuH4L28Vv94=;
        b=aTZvJe3xJFSjTy3Hctcry5qeS27NiaF7v+6qxHfO+bTQ7SwjX8WRzkKCAEUtHgoZX8
         7YboGRBbjimuTNwUnzUgFhfh2rG1ictDyg75EAF4n6cF07oAbs0TbQ34aMX41Q81LArh
         HyIYUvFUFAJ9h5l17vyP8WAd2iYRt+qLsJAczKhvQmf1WW2wNyVJstGuPGRXAHeDhrKs
         Jy4YgJk42dKSymH7fSmArKyi9dd6NcDaXFqWqH2CE7IHnHp0/WNg5AdSzlM3H5mDtgGs
         e6EyFaDg5cvw7mTRZwdJnQsAzd16qBQ76x0kuoyjmiPIMDMmau0yEoL+3d5dSwMHCRzi
         8Pvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798023353; x=1798628153;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3QN4n8Kod8V7Z0RkzpCUN7BmJ6Px8ETMnuH4L28Vv94=;
        b=2h9Jcr2ttRrpIxuLEk6/ZReAUXk6OikR8RF7BRw6i96tYOQCG5ah8hxxcZM74OJmva
         QacyXoaALMn910KYpd7rDbZW+so5RM3Q3QQZfFH64+OVU/MUwt7g06zyxy7nY6X6YPNu
         760AaX4mQ1cEju44Chd/1k0ZuoR1U9sboSCC1ZiY4KbGT7sRYgq/PzhquAJ9wiZbXFX7
         ILks0v/CKTYAqeXr+W+Qg8Z0U7AJ4TJHv4OOCFmE2s/7MLnQckpt9/EEHdopUafOaEkn
         V6yGUZmDxtWYdyKTPGu1bLNb+lMlECr+L42m/tZ8ELuxrL7wrMwTvVq+4NPRoUwsQrGz
         qfzw==
X-Gm-Message-State: AB4q+uFIjaQ7W5UACmTH8Vb6VrMqqdNr/Yjmddiwzx0yQK7LcKqSmo1l
	uAY75Evw2prfVH/EBbRygbmYyCR1mmLaMo/VznmNyXw/AGqDLb3eITgTZNtpx3cD0Z+6EAC6jGm
	EFxnPLM0PMBAJB+xDzv7O6ikWpCN/USE=
X-Gm-Gg: AZFdTZfiBR7LHZd8NIqe1eoyG0yeE3z4eZwFKU8y+k+Gx+rdkfkiVdNaBL2yQWMOTEU
	2DT7OGObBG0cFuqfU6e0NFby/dmpBp2nIRTe93NAMcmlKT14g05ib2l+E4mH6Jt4/RUgeuOp1Le
	WGTQ2jWz2Hq53OLlHZMGR4eRG6YfQvQ0OUJN16Qsu1ouT2IZPirjL333E4GXJzjmsSfd/jvXLBF
	TE3dex9riJ5S70chnDCZAatKCG0ABC+ytKOSYHQLD+d/BSzdx3rHSV6PNd8MY5Cj/BouayNivK2
	Oo3ddeNzbdipXXAcBOXqPHViaDhDXgGE3slV8pq6jTxSO+73G26kjdaPpq8mPF8gACIHJbj1ocT
	K1O154IBhJcTIJIzyLB/S1Z9TMouesaIlnNwgRGVKX88yRQ/DsIrYwZb1Pc/HqwvunzxZ4S7vhw
	K5Ec8pq9QGxz+wow8=
X-Received: by 2002:a05:6214:ccd:b0:920:ee20:af2f with SMTP id
 6a1803df08f44-9249fba1b30mr103417526d6.6.1798023353200; Wed, 23 Dec 2026
 02:55:53 -0800 (PST)
MIME-Version: 1.0
References: <20261222191942.1296824-1-pkj@axis.com>
In-Reply-To: <20261222191942.1296824-1-pkj@axis.com>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Wed, 23 Dec 2026 11:55:42 +0100
X-Gm-Features: Aa3M54q4U7QML89fEsWsfYwzLv927sJLFVsXtlZVB8aKuyNSb_vftXJvXEq7dd0
Message-ID: <CANNYZj8Ur8RWriyWDQHYRUnVoJv8owX7J7Pt1B0Co1WpVyENRw@mail.gmail.com>
Subject: Re: [OE-core] [PATCH] configfragments.py: Add an --enabled parameter
 for list-fragments
To: peter.kjellerstedt@axis.com
Cc: openembedded-core@lists.openembedded.org
Content-Type: multipart/alternative; boundary="00000000000043f56c06634aef66"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 10:55:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253591

--00000000000043f56c06634aef66
Content-Type: text/plain; charset="UTF-8"

On Tue, 22 Dec 2026 at 20:19, Peter Kjellerstedt via openembedded-core
<peter.kjellerstedt=axis.com@lists.openembedded.org> wrote:

> With `bitbake-config-build --quiet list-fragments --enabled`, only the
> names of the enabled fragments are listed. This allows for getting the
> active fragments without having to write a parser for the otherwise very
> wordy output.
>

I would rather generalize it, and write out a json which lists all the
information that is in the regular output (which is intended only for
humans), so it can be reliably machine-processed.

If you're just after the plain list of enabled fragments, that can be done
with bitbake-getvar instead?

Alex



>
> Signed-off-by: Peter Kjellerstedt <peter.kjellerstedt@axis.com>
> ---
>  meta/lib/bbconfigbuild/configfragments.py | 7 +++++++
>  1 file changed, 7 insertions(+)
>
> diff --git a/meta/lib/bbconfigbuild/configfragments.py
> b/meta/lib/bbconfigbuild/configfragments.py
> index 46fe3588d6..f70aea9fad 100644
> --- a/meta/lib/bbconfigbuild/configfragments.py
> +++ b/meta/lib/bbconfigbuild/configfragments.py
> @@ -79,6 +79,12 @@ class ConfigFragmentsPlugin(LayerPlugin):
>          allfragments = self.discover_fragments()
>
>          all_enabled_fragments =
> (self.tinfoil.config_data.getVar('OE_FRAGMENTS') or "").split()
> +
> +        if args.enabled:
> +            for fragment in sorted(all_enabled_fragments):
> +                print(fragment)
> +            return
> +
>          all_builtin_fragments =
> (self.tinfoil.config_data.getVar('OE_FRAGMENTS_BUILTIN') or "").split()
>          print_builtin_fragments(all_builtin_fragments,
> all_enabled_fragments)
>
> @@ -200,6 +206,7 @@ class ConfigFragmentsPlugin(LayerPlugin):
>
>          parser_list_fragments = self.add_command(sp, 'list-fragments',
> self.do_list_fragments, parserecipes=False)
>          parser_list_fragments.add_argument("--confpath",
> default=default_confpath, help='Configuration file which contains a list of
> enabled fragments (default is {}).'.format(default_confpath))
> +        parser_list_fragments.add_argument('--enabled',
> action='store_true', help='Only print the names of the enabled fragments')
>          parser_list_fragments.add_argument('--verbose', '-v',
> action='store_true', help='Print extended descriptions of the fragments')
>
>          parser_enable_fragment = self.add_command(sp, 'enable-fragment',
> self.do_enable_fragment, parserecipes=False)
>
> -=-=-=-=-=-=-=-=-=-=-=-
> Links: You receive all messages sent to this group.
> View/Reply Online (#253573):
> https://lists.openembedded.org/g/openembedded-core/message/253573
> Mute This Topic: https://lists.openembedded.org/mt/122901512/1686489
> Group Owner: openembedded-core+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-core/unsub [
> alex.kanavin@gmail.com]
> -=-=-=-=-=-=-=-=-=-=-=-
>
>

--00000000000043f56c06634aef66
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr">On Tue, 22 Dec 2026 at 20:19, Peter Kjell=
erstedt via openembedded-core &lt;peter.kjellerstedt=3D<a href=3D"mailto:ax=
is.com@lists.openembedded.org">axis.com@lists.openembedded.org</a>&gt; wrot=
e:</div><div class=3D"gmail_quote gmail_quote_container"><blockquote class=
=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rg=
b(204,204,204);padding-left:1ex">With `bitbake-config-build --quiet list-fr=
agments --enabled`, only the<br>
names of the enabled fragments are listed. This allows for getting the<br>
active fragments without having to write a parser for the otherwise very<br=
>
wordy output.<br></blockquote><div><br></div><div>I would rather generalize=
 it, and write out a json which lists all the information that is in the re=
gular output (which is intended only for humans), so it can be reliably mac=
hine-processed.</div><div><br></div><div>If you&#39;re just after the plain=
 list of enabled fragments, that can be done with bitbake-getvar instead?</=
div><div><br></div><div>Alex</div><div><br></div><div>=C2=A0</div><blockquo=
te class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px =
solid rgb(204,204,204);padding-left:1ex">
<br>
Signed-off-by: Peter Kjellerstedt &lt;<a href=3D"mailto:peter.kjellerstedt@=
axis.com" target=3D"_blank">peter.kjellerstedt@axis.com</a>&gt;<br>
---<br>
=C2=A0meta/lib/bbconfigbuild/configfragments.py | 7 +++++++<br>
=C2=A01 file changed, 7 insertions(+)<br>
<br>
diff --git a/meta/lib/bbconfigbuild/configfragments.py b/meta/lib/bbconfigb=
uild/configfragments.py<br>
index 46fe3588d6..f70aea9fad 100644<br>
--- a/meta/lib/bbconfigbuild/configfragments.py<br>
+++ b/meta/lib/bbconfigbuild/configfragments.py<br>
@@ -79,6 +79,12 @@ class ConfigFragmentsPlugin(LayerPlugin):<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0allfragments =3D self.discover_fragments(=
)<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0all_enabled_fragments =3D (self.tinfoil.c=
onfig_data.getVar(&#39;OE_FRAGMENTS&#39;) or &quot;&quot;).split()<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 if args.enabled:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 for fragment in sorted(all_enabl=
ed_fragments):<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 print(fragment)<br=
>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return<br>
+<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0all_builtin_fragments =3D (self.tinfoil.c=
onfig_data.getVar(&#39;OE_FRAGMENTS_BUILTIN&#39;) or &quot;&quot;).split()<=
br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0print_builtin_fragments(all_builtin_fragm=
ents, all_enabled_fragments)<br>
<br>
@@ -200,6 +206,7 @@ class ConfigFragmentsPlugin(LayerPlugin):<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0parser_list_fragments =3D self.add_comman=
d(sp, &#39;list-fragments&#39;, self.do_list_fragments, parserecipes=3DFals=
e)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0parser_list_fragments.add_argument(&quot;=
--confpath&quot;, default=3Ddefault_confpath, help=3D&#39;Configuration fil=
e which contains a list of enabled fragments (default is {}).&#39;.format(d=
efault_confpath))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 parser_list_fragments.add_argument(&#39;--enab=
led&#39;, action=3D&#39;store_true&#39;, help=3D&#39;Only print the names o=
f the enabled fragments&#39;)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0parser_list_fragments.add_argument(&#39;-=
-verbose&#39;, &#39;-v&#39;, action=3D&#39;store_true&#39;, help=3D&#39;Pri=
nt extended descriptions of the fragments&#39;)<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0parser_enable_fragment =3D self.add_comma=
nd(sp, &#39;enable-fragment&#39;, self.do_enable_fragment, parserecipes=3DF=
alse)<br>
<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
Links: You receive all messages sent to this group.<br>
View/Reply Online (#253573): <a href=3D"https://lists.openembedded.org/g/op=
enembedded-core/message/253573" rel=3D"noreferrer" target=3D"_blank">https:=
//lists.openembedded.org/g/openembedded-core/message/253573</a><br>
Mute This Topic: <a href=3D"https://lists.openembedded.org/mt/122901512/168=
6489" rel=3D"noreferrer" target=3D"_blank">https://lists.openembedded.org/m=
t/122901512/1686489</a><br>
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

--00000000000043f56c06634aef66--
