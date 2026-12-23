Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11796.1798037409458735019
 for <openembedded-core@lists.openembedded.org>;
 Wed, 23 Dec 2026 06:50:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=FC7yoHw2;
 spf=pass (domain: gmail.com, ip: 209.85.219.47, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-91f0274f88cso21568826d6.0
        for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 06:50:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798037408; cv=none;
        d=google.com; s=arc-20260327;
        b=Q1MmYPv7iUPGlFzhjplZ4mlV4M+9BP+KLRwqMAn/V2CDDUr927nSVTnins0r0UVJRD
         eOodamERY0r3yUVRqsJ2kHldgZiebliezfzT2xvzQJuWrplpWQHj9w2u/S5Ns5BmUL/v
         SaTNFr3+0YhA0BNpGPdNo5fukCpHMMLURpWONuPJITHEd3LuzjwVLmLKsfaDSUSNPh4u
         dJ2zXF2hjA1Yg+PeG0eRwNfZyCRYLD/mZnxNDRePm0MSt1jRarIbZ1t1cU2CmJGXHhH1
         GMxT83H6z/lNmr/yYyiyNgshVwpdu/tfhMK2FKycPMLUSeH1knt9lDJ0y4OnKYI8dArh
         OmZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=DRVyWS9+Qyp7PYjaJRYzkDUscIiF7AUsq6/5ilTSAPg=;
        fh=6DRnRsodwJgYP+rxnMrtCbtlIW9oHYTvWPZfyvv7+y0=;
        b=ZwTSAtWYjf7NnWvI5lZVnCiQkJg/I91IVfwKSXpAkEL8sm7le5g/n7Q5YEY0y8Hhqb
         Y6gvuIqKmB+R0D1BbYS6xefsmTjeC/OasY5yf2JHePtUVIEdwNiZz7vZNaT9+u/Okfgy
         cuV0d85LdJeq5xQ6pbsfV+Uxz7cZ7UCH/UqQD2WYHQPUnL6B/prWIxvnMBVZMiU79/QL
         riSh3ssBW7/bX4tbCxL006GbVpR6UmeoYXFIEFlrG/onmrCN2f61mghz77j71OOKq3Ja
         5ve7LgkyTJguCfslRsk2jY3xyJAm0VJwopflCi1kit+hx1Atn0fViF25CFLZLA4DCGOi
         9n2Q==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798037408; x=1798642208; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DRVyWS9+Qyp7PYjaJRYzkDUscIiF7AUsq6/5ilTSAPg=;
        b=FC7yoHw2v2MlAGq9AxcqeNSaKJw57H0CywaDHBXJholYsMeS7E9iQbech4c734bEqT
         3W8sc/OUpWjIe9VAY19W/h2joC5S3T2kZi/IDnSLTt3244HghXGlY1m71QwK+isptV0I
         1N8aSBD3G9PMJxP72Qj5uy5JX0K2C8afGcoBNRBP6zYbyxQ/GdxME2yvtAnqG7tbK5Y9
         Dq0Cx4bMbpBKPfPN4mN3w4L6XeZLyPIOSq5dRx/8E191dlxDBqReudU+Ha8e8zLJX2/E
         f6LxmUSpyrPW7a1h0hMTWaufF5jAD++r7PNuzxdRrhG84ETJNB7pqtuh/Baj/ns85E00
         GpCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798037408; x=1798642208;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DRVyWS9+Qyp7PYjaJRYzkDUscIiF7AUsq6/5ilTSAPg=;
        b=b2Ew0abgTt7WMEB7m2bp0y9zEetqymWBpHm4kRRrVUA/ihNjZajGr9JcevQymAETBN
         QhZaoY4ZoITQSxfFHBGtRZsQx85bqjS4UcNCkfpRFbm7dFJoJqewiWNJb3m6mb7cXXr7
         jT8hJNKBaxzgcHjYrDt4FVi4g4EaDIxJ+YHs7eWZjKDFgmntxrNXLu7iGmS4isfcOeq1
         1ZLtVkOQapoFD9P2Yd1mBAgKtatg/cOuWmc0JvI0PS97vhNUAi/UWIwQ20eAfUJGjETo
         g47rW1LU+giA/631G8bDT5o3SJraO5foETY8bAsmAd9IHuwGjqTj3YhO0yadqC9FIVf3
         TR5Q==
X-Gm-Message-State: AB4q+uFTOkF8ZvF1EnXvmrftFNBcoCiWudWPpDbXXmhS3lv3Mdjj4XtV
	x6DyFWQ8T+5uFMxS61D+TwZ6VglFyE1lWz1Wpuk4l6lSl79vJ8uZkqTkGli8ARqA1za8m88R9xR
	8CLhqNGG/0zUmVNXCv8NAj+Nf301Wp2Y=
X-Gm-Gg: AZFdTZeQSBZT/4GTUYYbe/4f1VQBn/MEAk2iIKG4mCQADyaQu+OlLH9Bpw+HQnSrHtg
	VLTOvbe6Z4yVO8yZydyo4NWrsmBKj6XyYhP180sCRvHOu0oqDT+UhPAiRgrK8npbQ5mIT3Icanj
	vMHO3JyDyMFNWClKyLQRtwrShgVfGeh4uDv76qQOGUs6ef/PwcAsYPcgUOxCl5VhIXjNcwvKL3y
	sIW8E+5kDoNmUkiXD06Vk93cN5m4gZuK9lNH5wtVNv8q37fTbd4TT1sHiiNVh+QBdZqKIbT5zh3
	a+LYhLoVCRryb5sQ14MrAbKID2WGlc+doNxFPDnwSjovGaohSbwwn9J7yqM7hjuAQUBeuYSeyWR
	LmqCXJ1yH1uqlN0pUSUrdlBtaEifyf2JYmMtzGmudjLOmszm5uG0gQEl4163IlwYQJ76xrgfFCm
	aFKytGzLJ+c2LNt1Y=
X-Received: by 2002:a05:6214:5284:b0:924:3054:ed3e with SMTP id
 6a1803df08f44-9249fba1c6fmr115459576d6.1.1798037408453; Wed, 23 Dec 2026
 06:50:08 -0800 (PST)
MIME-Version: 1.0
References: <20261223141610.1490562-1-leon.anavi@konsulko.com>
In-Reply-To: <20261223141610.1490562-1-leon.anavi@konsulko.com>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Wed, 23 Dec 2026 15:49:57 +0100
X-Gm-Features: Aa3M54pWCGDnF0ofrVTphtGcYfDQAdILzdT1pYoC8avUzQRf9isdMaqEKpvxCxc
Message-ID: <CANNYZj9g3h1tBw-aQfcctHo20bzxcftjEOA4pXGgb1DM11Ss=A@mail.gmail.com>
Subject: Re: [OE-core] [PATCH] devtool: check-upgrade-status: add --layer option
To: leon.anavi@konsulko.com
Cc: openembedded-core@lists.openembedded.org
Content-Type: multipart/alternative; boundary="000000000000061f8306634e352f"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 14:50:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253612

--000000000000061f8306634e352f
Content-Type: text/plain; charset="UTF-8"

Thanks, lgtm.

Alex

On Wed, 23 Dec 2026 at 15:16, Leon Anavi via openembedded-core <leon.anavi=
konsulko.com@lists.openembedded.org> wrote:

> Add a new feature to check the upgrade status of all recipes in a
> layer (or several layers) using the --layer or -l argument.
>
> A layer can be named by its LAYERNAME or, as bitbake-layers does,
> by the basename of its directory, for example:
>
> - With LAYERNAME for meta-openembedded/meta-python:
>
> devtool check-upgrade-status --layer meta-oe-python
>
> - With directory name for meta-openembedded/meta-python:
>
> devtool check-upgrade-status --layer meta-python
>
> To check the status of recipes from several layers run:
>
> devtool check-upgrade-status --layer meta-python meta-oe
>
> or by repeating the --layer/-l argument multiple times:
>
> devtool check-upgrade-status -l meta-python -l meta-oe
>
> AI-Generated: Uses Claude Code (Claude Opus 5.5)
> Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
> ---
>  meta/lib/oe/recipeutils.py     | 31 +++++++++++++++++++++++++++++--
>  scripts/lib/devtool/upgrade.py | 12 ++++++++++--
>  2 files changed, 39 insertions(+), 4 deletions(-)
>
> diff --git a/meta/lib/oe/recipeutils.py b/meta/lib/oe/recipeutils.py
> index d5a2c204c2..72e17d09fc 100644
> --- a/meta/lib/oe/recipeutils.py
> +++ b/meta/lib/oe/recipeutils.py
> @@ -1113,7 +1113,32 @@ def _get_recipe_upgrade_status(data,
> stable_upgrade):
>
>      return {'pn':pn, 'status':status, 'cur_ver':cur_ver,
> 'next_ver':next_ver, 'maintainer':maintainer, 'revision':revision,
> 'no_upgrade_reason':no_upgrade_reason}
>
> -def get_recipe_upgrade_status(recipes=None, stable_upgrade=False):
> +def get_layer_recipe_files(tinfoil, layers):
> +    """
> +    Return recipe files from the given layers, each named either by its
> +    LAYERNAME or by the basename of its directory.
> +    """
> +    layerdata = tinfoil.config_data.getVar('layerdata', False) or {}
> +    aliases = {}
> +    for layername, layer in layerdata.items():
> +        aliases[layername] = layername
> +        aliases.setdefault(os.path.basename(layer.path.rstrip(os.sep)),
> layername)
> +
> +    unknown = [l for l in layers if l not in aliases]
> +    if unknown:
> +        raise ValueError("Unknown layer(s): %s (configured layers: %s)" %
> +                         (", ".join(unknown), ",
> ".join(sorted(layerdata))))
> +
> +    wanted = set(aliases[l] for l in layers)
> +    return [fn for fn in tinfoil.all_recipe_files(variants=False)
> +            if bb.utils.get_file_layer_from_layerdata(fn, layerdata) in
> wanted]
> +
> +def get_recipe_upgrade_status(recipes=None, stable_upgrade=False,
> layers=None):
> +    """
> +    Check the upstream status of recipes. With neither recipes nor layers,
> +    all recipes are checked; layers restricts the check to recipes from
> +    those layers (see get_layer_recipe_files()).
> +    """
>      pkgs_list = []
>      data_copy_list = []
>      stable_copy_list = []
> @@ -1149,7 +1174,9 @@ def get_recipe_upgrade_status(recipes=None,
> stable_upgrade=False):
>      with bb.tinfoil.Tinfoil() as tinfoil:
>          tinfoil.prepare(config_only=False)
>
> -        if not recipes:
> +        if layers:
> +            recipes = get_layer_recipe_files(tinfoil, layers)
> +        elif not recipes:
>              recipes = tinfoil.all_recipe_files(variants=False)
>
>          recipeincludes = {}
> diff --git a/scripts/lib/devtool/upgrade.py
> b/scripts/lib/devtool/upgrade.py
> index 73c55e3dff..c7333bef49 100644
> --- a/scripts/lib/devtool/upgrade.py
> +++ b/scripts/lib/devtool/upgrade.py
> @@ -949,9 +949,16 @@ def check_upgrade_status(args, config, basepath,
> workspace):
>
> recipe['maintainer'],
>
> recipe['revision'] if recipe['revision'] != 'N/A' else "",
>                                                                 "cannot be
> updated due to: %s" %(recipe['no_upgrade_reason']) if
> recipe['no_upgrade_reason'] else ""))
> -    if not args.recipe:
> +    if args.recipe and args.layer:
> +        raise DevtoolError("Specify either recipe names or --layer, not
> both")
> +    if args.layer:
> +        logger.info("Checking the upstream status for all recipes in %s
> may take a few minutes" % ", ".join(args.layer))
> +    elif not args.recipe:
>          logger.info("Checking the upstream status for all recipes may
> take a few minutes")
> -    results = oe.recipeutils.get_recipe_upgrade_status(args.recipe,
> args.stable)
> +    try:
> +        results = oe.recipeutils.get_recipe_upgrade_status(args.recipe,
> args.stable, args.layer)
> +    except ValueError as e:
> +        raise DevtoolError(str(e))
>      for recipegroup in results:
>          upgrades = [r for r in recipegroup if r['status'] != 'MATCH']
>          currents = [r for r in recipegroup if r['status'] == 'MATCH']
> @@ -1002,4 +1009,5 @@ def register_commands(subparsers, context):
>      parser_check_upgrade_status.add_argument('recipe', help='Name of the
> recipe to report (omit to report upgrade info for all recipes)', nargs='*')
>      parser_check_upgrade_status.add_argument('--stable',
> action="store_true", help='Only consider stable upstream releases')
>      parser_check_upgrade_status.add_argument('--all', '-a', help='Show
> all recipes, not just recipes needing upgrade', action="store_true")
> +    parser_check_upgrade_status.add_argument('--layer', '-l',
> action='extend', nargs='+', metavar='LAYER', help='Only report recipes from
> the specified layer(s), each named by its LAYERNAME or directory name (e.g.
> -l meta-python meta-oe or -l meta-python -l meta-oe)')
>      parser_check_upgrade_status.set_defaults(func=check_upgrade_status)
> --
> 2.47.3
>
>
> -=-=-=-=-=-=-=-=-=-=-=-
> Links: You receive all messages sent to this group.
> View/Reply Online (#253609):
> https://lists.openembedded.org/g/openembedded-core/message/253609
> Mute This Topic: https://lists.openembedded.org/mt/122911170/1686489
> Group Owner: openembedded-core+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-core/unsub [
> alex.kanavin@gmail.com]
> -=-=-=-=-=-=-=-=-=-=-=-
>
>

--000000000000061f8306634e352f
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Thanks, lgtm.</div><div><br></div><div>Alex</div></di=
v><br><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" cla=
ss=3D"gmail_attr">On Wed, 23 Dec 2026 at 15:16, Leon Anavi via openembedded=
-core &lt;leon.anavi=3D<a href=3D"mailto:konsulko.com@lists.openembedded.or=
g">konsulko.com@lists.openembedded.org</a>&gt; wrote:<br></div><blockquote =
class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px sol=
id rgb(204,204,204);padding-left:1ex">Add a new feature to check the upgrad=
e status of all recipes in a<br>
layer (or several layers) using the --layer or -l argument.<br>
<br>
A layer can be named by its LAYERNAME or, as bitbake-layers does,<br>
by the basename of its directory, for example:<br>
<br>
- With LAYERNAME for meta-openembedded/meta-python:<br>
<br>
devtool check-upgrade-status --layer meta-oe-python<br>
<br>
- With directory name for meta-openembedded/meta-python:<br>
<br>
devtool check-upgrade-status --layer meta-python<br>
<br>
To check the status of recipes from several layers run:<br>
<br>
devtool check-upgrade-status --layer meta-python meta-oe<br>
<br>
or by repeating the --layer/-l argument multiple times:<br>
<br>
devtool check-upgrade-status -l meta-python -l meta-oe<br>
<br>
AI-Generated: Uses Claude Code (Claude Opus 5.5)<br>
Signed-off-by: Leon Anavi &lt;<a href=3D"mailto:leon.anavi@konsulko.com" ta=
rget=3D"_blank">leon.anavi@konsulko.com</a>&gt;<br>
---<br>
=C2=A0meta/lib/oe/recipeutils.py=C2=A0 =C2=A0 =C2=A0| 31 ++++++++++++++++++=
+++++++++++--<br>
=C2=A0scripts/lib/devtool/upgrade.py | 12 ++++++++++--<br>
=C2=A02 files changed, 39 insertions(+), 4 deletions(-)<br>
<br>
diff --git a/meta/lib/oe/recipeutils.py b/meta/lib/oe/recipeutils.py<br>
index d5a2c204c2..72e17d09fc 100644<br>
--- a/meta/lib/oe/recipeutils.py<br>
+++ b/meta/lib/oe/recipeutils.py<br>
@@ -1113,7 +1113,32 @@ def _get_recipe_upgrade_status(data, stable_upgrade)=
:<br>
<br>
=C2=A0 =C2=A0 =C2=A0return {&#39;pn&#39;:pn, &#39;status&#39;:status, &#39;=
cur_ver&#39;:cur_ver, &#39;next_ver&#39;:next_ver, &#39;maintainer&#39;:mai=
ntainer, &#39;revision&#39;:revision, &#39;no_upgrade_reason&#39;:no_upgrad=
e_reason}<br>
<br>
-def get_recipe_upgrade_status(recipes=3DNone, stable_upgrade=3DFalse):<br>
+def get_layer_recipe_files(tinfoil, layers):<br>
+=C2=A0 =C2=A0 &quot;&quot;&quot;<br>
+=C2=A0 =C2=A0 Return recipe files from the given layers, each named either=
 by its<br>
+=C2=A0 =C2=A0 LAYERNAME or by the basename of its directory.<br>
+=C2=A0 =C2=A0 &quot;&quot;&quot;<br>
+=C2=A0 =C2=A0 layerdata =3D tinfoil.config_data.getVar(&#39;layerdata&#39;=
, False) or {}<br>
+=C2=A0 =C2=A0 aliases =3D {}<br>
+=C2=A0 =C2=A0 for layername, layer in layerdata.items():<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 aliases[layername] =3D layername<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 aliases.setdefault(os.path.basename(layer.path=
.rstrip(os.sep)), layername)<br>
+<br>
+=C2=A0 =C2=A0 unknown =3D [l for l in layers if l not in aliases]<br>
+=C2=A0 =C2=A0 if unknown:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 raise ValueError(&quot;Unknown layer(s): %s (c=
onfigured layers: %s)&quot; %<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0(&quot;, &quot;.join(unknown), &quot;, &quot;.join(sorted(=
layerdata))))<br>
+<br>
+=C2=A0 =C2=A0 wanted =3D set(aliases[l] for l in layers)<br>
+=C2=A0 =C2=A0 return [fn for fn in tinfoil.all_recipe_files(variants=3DFal=
se)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if bb.utils.get_file_layer_from_=
layerdata(fn, layerdata) in wanted]<br>
+<br>
+def get_recipe_upgrade_status(recipes=3DNone, stable_upgrade=3DFalse, laye=
rs=3DNone):<br>
+=C2=A0 =C2=A0 &quot;&quot;&quot;<br>
+=C2=A0 =C2=A0 Check the upstream status of recipes. With neither recipes n=
or layers,<br>
+=C2=A0 =C2=A0 all recipes are checked; layers restricts the check to recip=
es from<br>
+=C2=A0 =C2=A0 those layers (see get_layer_recipe_files()).<br>
+=C2=A0 =C2=A0 &quot;&quot;&quot;<br>
=C2=A0 =C2=A0 =C2=A0pkgs_list =3D []<br>
=C2=A0 =C2=A0 =C2=A0data_copy_list =3D []<br>
=C2=A0 =C2=A0 =C2=A0stable_copy_list =3D []<br>
@@ -1149,7 +1174,9 @@ def get_recipe_upgrade_status(recipes=3DNone, stable_=
upgrade=3DFalse):<br>
=C2=A0 =C2=A0 =C2=A0with bb.tinfoil.Tinfoil() as tinfoil:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0tinfoil.prepare(config_only=3DFalse)<br>
<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 if not recipes:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 if layers:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 recipes =3D get_layer_recipe_fil=
es(tinfoil, layers)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 elif not recipes:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0recipes =3D tinfoil.all_rec=
ipe_files(variants=3DFalse)<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0recipeincludes =3D {}<br>
diff --git a/scripts/lib/devtool/upgrade.py b/scripts/lib/devtool/upgrade.p=
y<br>
index 73c55e3dff..c7333bef49 100644<br>
--- a/scripts/lib/devtool/upgrade.py<br>
+++ b/scripts/lib/devtool/upgrade.py<br>
@@ -949,9 +949,16 @@ def check_upgrade_status(args, config, basepath, works=
pace):<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 recipe[&#39;maintainer&#39;],<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 recipe[&#39;revision&#39;] if recipe[&#39;revision&#39;] !=3D &#39;N/A&=
#39; else &quot;&quot;,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 &quot;cannot be updated due to: %s&quot; %(recipe[&#39;no_upgrade_reaso=
n&#39;]) if recipe[&#39;no_upgrade_reason&#39;] else &quot;&quot;))<br>
-=C2=A0 =C2=A0 if not args.recipe:<br>
+=C2=A0 =C2=A0 if args.recipe and args.layer:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 raise DevtoolError(&quot;Specify either recipe=
 names or --layer, not both&quot;)<br>
+=C2=A0 =C2=A0 if args.layer:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 <a href=3D"http://logger.info" rel=3D"noreferr=
er" target=3D"_blank">logger.info</a>(&quot;Checking the upstream status fo=
r all recipes in %s may take a few minutes&quot; % &quot;, &quot;.join(args=
.layer))<br>
+=C2=A0 =C2=A0 elif not args.recipe:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0<a href=3D"http://logger.info" rel=3D"nor=
eferrer" target=3D"_blank">logger.info</a>(&quot;Checking the upstream stat=
us for all recipes may take a few minutes&quot;)<br>
-=C2=A0 =C2=A0 results =3D oe.recipeutils.get_recipe_upgrade_status(args.re=
cipe, args.stable)<br>
+=C2=A0 =C2=A0 try:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 results =3D oe.recipeutils.get_recipe_upgrade_=
status(args.recipe, args.stable, args.layer)<br>
+=C2=A0 =C2=A0 except ValueError as e:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 raise DevtoolError(str(e))<br>
=C2=A0 =C2=A0 =C2=A0for recipegroup in results:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0upgrades =3D [r for r in recipegroup if r=
[&#39;status&#39;] !=3D &#39;MATCH&#39;]<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0currents =3D [r for r in recipegroup if r=
[&#39;status&#39;] =3D=3D &#39;MATCH&#39;]<br>
@@ -1002,4 +1009,5 @@ def register_commands(subparsers, context):<br>
=C2=A0 =C2=A0 =C2=A0parser_check_upgrade_status.add_argument(&#39;recipe&#3=
9;, help=3D&#39;Name of the recipe to report (omit to report upgrade info f=
or all recipes)&#39;, nargs=3D&#39;*&#39;)<br>
=C2=A0 =C2=A0 =C2=A0parser_check_upgrade_status.add_argument(&#39;--stable&=
#39;, action=3D&quot;store_true&quot;, help=3D&#39;Only consider stable ups=
tream releases&#39;)<br>
=C2=A0 =C2=A0 =C2=A0parser_check_upgrade_status.add_argument(&#39;--all&#39=
;, &#39;-a&#39;, help=3D&#39;Show all recipes, not just recipes needing upg=
rade&#39;, action=3D&quot;store_true&quot;)<br>
+=C2=A0 =C2=A0 parser_check_upgrade_status.add_argument(&#39;--layer&#39;, =
&#39;-l&#39;, action=3D&#39;extend&#39;, nargs=3D&#39;+&#39;, metavar=3D&#3=
9;LAYER&#39;, help=3D&#39;Only report recipes from the specified layer(s), =
each named by its LAYERNAME or directory name (e.g. -l meta-python meta-oe =
or -l meta-python -l meta-oe)&#39;)<br>
=C2=A0 =C2=A0 =C2=A0parser_check_upgrade_status.set_defaults(func=3Dcheck_u=
pgrade_status)<br>
-- <br>
2.47.3<br>
<br>
<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
Links: You receive all messages sent to this group.<br>
View/Reply Online (#253609): <a href=3D"https://lists.openembedded.org/g/op=
enembedded-core/message/253609" rel=3D"noreferrer" target=3D"_blank">https:=
//lists.openembedded.org/g/openembedded-core/message/253609</a><br>
Mute This Topic: <a href=3D"https://lists.openembedded.org/mt/122911170/168=
6489" rel=3D"noreferrer" target=3D"_blank">https://lists.openembedded.org/m=
t/122911170/1686489</a><br>
Group Owner: <a href=3D"mailto:openembedded-core%2Bowner@lists.openembedded=
.org" target=3D"_blank">openembedded-core+owner@lists.openembedded.org</a><=
br>
Unsubscribe: <a href=3D"https://lists.openembedded.org/g/openembedded-core/=
unsub" rel=3D"noreferrer" target=3D"_blank">https://lists.openembedded.org/=
g/openembedded-core/unsub</a> [<a href=3D"mailto:alex.kanavin@gmail.com" ta=
rget=3D"_blank">alex.kanavin@gmail.com</a>]<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
<br>
</blockquote></div>

--000000000000061f8306634e352f--
