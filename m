Received: from mail-vk1-f169.google.com (mail-vk1-f169.google.com [209.85.221.169])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.25081.1796169403422933371
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 15:56:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=T5UKlz/O;
 spf=pass (domain: gmail.com, ip: 209.85.221.169, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-vk1-f169.google.com with SMTP id 71dfb90a1353d-5eac319a6c2so8369055e0c.0
        for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 15:56:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796169402; cv=none;
        d=google.com; s=arc-20260327;
        b=dnk8B+uBgqu19TIIUpB/t+Quvl8xgMgvZ9GJ7aihmqjlR4bqduq1jJnFmWSXQyl5f8
         imMtcYGMAby5iPAzOuzZj68nxbthAGa87YFILPQJpPDnM3hWlzZAE9DZlxUniJxhAuK0
         c1lmcrEx95t0A4wbx/j99AcrIRcrHZL/fbZln2TGxeSNWy2zFCAtq/HKYYo41+3Yh1xE
         fKYyBCZr0ZkifyNiscQHTRMqbWRbntQ/An24dCHwFwe5LBJkYebLShLRDh0FDv3pH81A
         fNi+q9wnZaiwwwzLftUC9azWhNHVm6801wRPuMQCkkAEwUWZfVhg3jfPCwysagm80ugm
         E0Mw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=V4NWdaj6mUZQdlVwt2FOKBxiJ0WihoLBXKM47Y8PgDw=;
        fh=oX3r30yAeWfc3cA07zSIzc5Pa4cv5T5WeJWRhfhEgJk=;
        b=VCoVkfZkHzJs2B98lmNxbIpK1nPx4e+dVlmolx77+amrciNm544JdGSGDBlxQfq+Wi
         bOFgrrVs+XEs1K9WJfsNq03CLA6Qi9E+B+jyg0O+JODKwHrrwOU6vgzcThXAu5SSTbLo
         RQbULTKjSuELUYv6pIENDJphxTS4cgAHhcB7lDmeJGvt1AD8a68Ik8awSJd4LtQWyzjz
         fKserG0iD78JDauEF+uNDznDNxW8wmwos47ej0fVWpKjCFutbZUTB3hr4tynOJRnH/1i
         /FrF9OUX9QhSMVZbuIyeyJtZpzGOGuVtOWpZbyxeZUj7gk8zZSCNTojBM1UJrWeFMIgo
         ZmiQ==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796169402; x=1796774202; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V4NWdaj6mUZQdlVwt2FOKBxiJ0WihoLBXKM47Y8PgDw=;
        b=T5UKlz/OI224SSEBR/IDrCv19pDmZtKaUMJ/bEqfTBJYdtoYMDWe4dgCIFbLWU30WH
         b81KUFtLL2kWBuOTM1zPslC6d2P2S/6CUEkvw/xJx4CgvVABETh3EkNOJoyLGQA/+802
         CT0OkpfjXyj7/pTBCVhBxqQYUltJPubjFU5JwezCrpYWlMr+Xtw2Fs0kv7fqEQr5roVU
         UE5QKQhl2wHAkBd9lWTWoJ470sQ+ZYylzZRyNkLYLro6TjXnDz2EZfxkCbMgvs5XrQll
         i/nxv5KnjNamQt9L9SKTL//ikc7wuY+N2UdqiKFso+AzKG+0Y0t+dmT9L6mcFbTmtOcR
         JKcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796169402; x=1796774202;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=V4NWdaj6mUZQdlVwt2FOKBxiJ0WihoLBXKM47Y8PgDw=;
        b=AXt7ajSinQ8B/J1LHJNGLJ2c8qbdSKZGiGuu4v4FuqOmUqccnNrNHX9kEiC8y5Hxbd
         B+/BEcyrTJ+eYQxtb3QBw8wkvYEp07UHg2ZkJq3Go9iXIx4Mf3+Ol0E76nUKjdQvCX1g
         v6mDV+vFX+qWFsjUZ3QaCd6X/eWIbvClMsROqW5UDHlwd6l+UlfW3AScNPUcOXTNMZdT
         4o36Zemiacy3vrL66//jW9uyZ3AGrFAzLsmp+ZiygVz4vJ7vl6sr0br3hQsTlZhC2n9b
         Lp8zgSWDWFMo6mkX6ZXhSx4coetgo16U7oBvot5+sBsdlZF1u+v8aJXEuRlahUTUyuAP
         lsQg==
X-Gm-Message-State: APuU4Z+psg5MeS3hMVf3I3TfZ4AI/7kQKoiiah3vIp2fSUXm2E1KZwpA
	Kk/JBUtas3jqVH+O+mEK7mvSYtcGKlg4Bbfm63W7Rx31BVvVwnjThCE26pZs36VbDON2+ViR/gv
	snO68JEZth1Wwq+e/NmsZNfo1eOXbCIg0x/ckFiM=
X-Gm-Gg: AZFdTZfrFWPUvTipbDsSajV26td2pREPc6vNJLxQd2PO7hXAG0u1ybGokzSVgjbMgtf
	bFbXOEhAjoHMHIwSQSxhgh9zDmzPmtCTzU1P/4cjbaI3tPvc3Jt2VOw4V/nU5n86dlznXfVAsLl
	yzZxWKNnPd+2xjWR3lYyCnJRpTcyKsgUxRdmBfyVCLQRhCIqb+MdjypZEiyhkgqE/fVKFwkf2ep
	BjbB6HHEORAP1yAVWQUY+gosL2O4U78iiDzdmMpZ7JeCQc6HzvY96wVC8AeACKzofB5x50BiAF8
	pMlYz3obcNGpyOqt+ysxw6Vlnx5DnPFupJDohxAuq2MC2f6yZ8F5X0eGW2fgUinh9F9akhUCVi1
	jz4IurhLvpr8Bhj1wuRH/GqyGqCxeElV7qLeAZIhaL1rb0PI0L0YBT0mp14cWBg4LahbEZTIjb7
	WueQFX2ul3iH6g4vs/VYpdf4x8x3VzP5t8VL/MejPeUVxlWFMa/74Ky/EGyXBgMWdYNvFggcRv3
	5c=
X-Received: by 2002:a05:6122:3b88:b0:5ea:e197:93d9 with SMTP id
 71dfb90a1353d-5ee8af6eee8mr26418585e0c.19.1796169402008; Tue, 01 Dec 2026
 15:56:42 -0800 (PST)
MIME-Version: 1.0
References: <20261201034910.25521-1-tim.orling@konsulko.com> <20261201034910.25521-5-tim.orling@konsulko.com>
In-Reply-To: <20261201034910.25521-5-tim.orling@konsulko.com>
From: Bruce Ashfield <bruce.ashfield@gmail.com>
Date: Tue, 1 Dec 2026 18:56:30 -0500
X-Gm-Features: Aa3M54o8mAr8kmr8FfyQl5xq31H4_yIV9yWQg5eamCnqm1KaX2Tl31MjFjiFdG8
Message-ID: <CADkTA4OV9a3n=nGqRi+XtCV2SGwSQs6+TmtbQCM_BSurk_pGqw@mail.gmail.com>
Subject: Re: [PATCH 4/7] go-mod-update-modules: identify licenses with licensecheck
To: Tim Orling <tim.orling@konsulko.com>
Cc: openembedded-core@lists.openembedded.org
Content-Type: multipart/alternative; boundary="00000000000029ca7106619b47d0"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 23:56:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251776

--00000000000029ca7106619b47d0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 10:49=E2=80=AFPM Tim Orling <tim.orling@konsulko.co=
m> wrote:

> A hash finds a license only when the text matches common-licenses, and
> only one license per file. Go modules often ship a variant of a license
> text, or several licenses in one file, which become spdx=3DUnknown and
> need a line each in license-hashes.csv.
>
> Add GO_MOD_LICENSE_SCANNER. Set to "licensecheck", do_update_modules
> scans each license file with licensecheck-native and:
>
> - uses an SPDX-License-Identifier line as it is
> - otherwise declares every license found that has a text in
>   COMMON_LICENSE_DIR or LICENSE_PATH, with -only or -or-later for the
>   GNU licenses
> - joins them with OR only when the file offers a choice and they cover
>   at least 80% of it, and with AND otherwise
> - names a public domain dedication LicenseRef-PD
> - warns when it finds less than the hash match
> - leaves out files such as COPYRIGHT or NOTICE that add no license to
>   the ones that the module's other license files declare
>


FWIW, these look good to me.

I'm going to pick up some similar changes for meta-virtualization. I can't
adopt these directly as the way this integrates for license scanning doesn'=
t
work in all the modes/methods of module handling in meta-virt.

But I can close some of the functionality gaps and then keep mine close.

Cheers,

Bruce



>
> AI-Generated: Claude Opus 5.5
> Signed-off-by: Tim Orling <tim.orling@konsulko.com>
> ---
>  .../go-mod-update-modules.bbclass             | 43 +++++++++
>  meta/lib/oe/license_finder.py                 | 93 +++++++++++++++++++
>  2 files changed, 136 insertions(+)
>
> diff --git a/meta/classes-recipe/go-mod-update-modules.bbclass
> b/meta/classes-recipe/go-mod-update-modules.bbclass
> index fc618dd750..bcb80e130d 100644
> --- a/meta/classes-recipe/go-mod-update-modules.bbclass
> +++ b/meta/classes-recipe/go-mod-update-modules.bbclass
> @@ -12,6 +12,13 @@ do_update_modules[network] =3D "1"
>  #
>  # These files are machine-generated and should not be modified.
>
> +# Set to "licensecheck" to identify the licenses with
> licensecheck-native, the
> +# license detection that pkg.go.dev uses. It finds every license in a
> file,
> +# also when a file holds several, and texts that differ from the ones in
> +# common-licenses.
> +GO_MOD_LICENSE_SCANNER ??=3D ""
> +do_update_modules[depends] +=3D
> "${@'licensecheck-native:do_populate_sysroot' if
> d.getVar('GO_MOD_LICENSE_SCANNER') =3D=3D 'licensecheck' else ''}"
> +
>  python do_update_modules() {
>      import subprocess, tempfile, json, re, urllib.parse
>      from oe.license_finder import find_licenses_up
> @@ -77,6 +84,42 @@ python do_update_modules() {
>              for node, file, md5 in find_licenses_up(pkg_dir, mod_dir, d,
> first_only=3DTrue, extra_hashes=3Dextra_hashes):
>                  lic_files[os.path.join(path, file)] =3D (node, md5)
>
> +        scanner =3D d.getVar("GO_MOD_LICENSE_SCANNER")
> +        if scanner not in ("", "licensecheck"):
> +            bb.fatal(f"GO_MOD_LICENSE_SCANNER: unsupported value
> {scanner!r}")
> +        if scanner:
> +            from oe.license_finder import scan_licenses
> +            tool =3D os.path.join(d.getVar("STAGING_BINDIR_NATIVE"),
> "licensecheck")
> +            scanned =3D scan_licenses([os.path.join(mod_cache_dir, f) fo=
r f
> in lic_files], tool, d)
> +            found_ids =3D {}
> +            for lic_file, (node, md5) in list(lic_files.items()):
> +                new, ids =3D scanned[os.path.join(mod_cache_dir, lic_fil=
e)]
> +                found_ids[lic_file] =3D ids
> +                if new is None:
> +                    continue
> +                if not isinstance(node, oe.spdx_license.UnknownId):
> +                    old =3D {i.to_string() for i in node.iter() if
> isinstance(i, oe.spdx_license.LicenseId)}
> +                    if not old <=3D ids:
> +                        bb.warn(f"{lic_file}: the hash matches
> {node.to_string()}, licensecheck finds {new.to_string()}")
> +                lic_files[lic_file] =3D (new, md5)
> +
> +            # Files such as COPYRIGHT or NOTICE next to the license file=
s
> often
> +            # hold no license text. Leave out a file that is not
> identified when
> +            # the other license files of its module declare every licens=
e
> that
> +            # licensecheck finds in it, so that no license is left out.
> +            for lic_file, (node, md5) in list(lic_files.items()):
> +                if not isinstance(node, oe.spdx_license.UnknownId):
> +                    continue
> +                licdir =3D os.path.dirname(lic_file)
> +                declared =3D set()
> +                for other, (onode, _) in lic_files.items():
> +                    if other !=3D lic_file and os.path.dirname(other) =
=3D=3D
> licdir \
> +                            and not isinstance(onode,
> oe.spdx_license.UnknownId):
> +                        declared |=3D {i.to_string() for i in onode.iter=
()
> if isinstance(i, oe.spdx_license.LicenseId)}
> +                if declared and found_ids[lic_file] <=3D declared:
> +                    bb.note(f"{lic_file}: no license beyond {'
> '.join(sorted(declared))}, left out")
> +                    del lic_files[lic_file]
> +
>          licenses =3D []
>          lic_files_chksum =3D []
>          for lic_file in lic_files:
> diff --git a/meta/lib/oe/license_finder.py b/meta/lib/oe/license_finder.p=
y
> index cd290adf59..e8e44dab4a 100644
> --- a/meta/lib/oe/license_finder.py
> +++ b/meta/lib/oe/license_finder.py
> @@ -218,3 +218,96 @@ def find_licenses(srctree, d, first_only=3DFalse,
> extra_hashes=3D{}):
>  def find_licenses_up(srcdir, topdir, d, first_only=3DFalse,
> extra_hashes=3D{}):
>      licfiles =3D find_license_files(topdir, first_only, srcdir)
>      return match_licenses(licfiles, topdir, d, extra_hashes)
> +
> +
> +# licensecheck still uses SPDX's deprecated GNU identifiers
> +_DEPRECATED_GNU =3D {'GPL-1.0', 'GPL-2.0', 'GPL-3.0', 'LGPL-2.0',
> 'LGPL-2.1', 'LGPL-3.0',
> +                   'AGPL-1.0', 'AGPL-3.0', 'GFDL-1.1', 'GFDL-1.2',
> 'GFDL-1.3'}
> +_LATER_RE =3D
> re.compile(r'(or|\(at\s+your\s+option\))\s+any\s+later\s+version', re.I)
> +# A choice between licenses, not GPL's "at your option, any later versio=
n"
> +_CHOICE_RE =3D
> re.compile(r'at\s+your\s+option,?\s+(under\s+)?either|dual[-\s]licen[sc]e=
d|'
> +
> r'licensed\s+under\s+either|you\s+(may|can)\s+choose\s+(either|between)',
> re.I)
> +_PUBLIC_DOMAIN_RE =3D
> re.compile(r'(dedicated|released|put|placed)\s+(in)?to\s+the\s+public\s+d=
omain',
> re.I)
> +_SPDX_HEADER_RE =3D
> re.compile(r'SPDX-License-Identifier:\s*([^\s`*][^\n`*]*)')
> +
> +
> +def _available_licenses(d):
> +    lic_dirs =3D [d.getVar('COMMON_LICENSE_DIR')] +
> (d.getVar('LICENSE_PATH') or "").split()
> +    return {fn for lic_dir in lic_dirs if os.path.isdir(lic_dir) for fn
> in os.listdir(lic_dir)}
> +
> +
> +def _licensecheck_expression(result, text, available, min_percent):
> +    """Turn one licensecheck result into an SPDX expression, or None."""
> +    ids =3D []
> +    for m in result.get('matches', []):
> +        if m.get('url'):
> +            continue
> +        ident =3D m['id']
> +        if ident in _DEPRECATED_GNU:
> +            near =3D text[m['start']:m['end'] + 2000]
> +            later =3D _LATER_RE.search(near) or
> _LATER_RE.search(text[:2000])
> +            ident +=3D '-or-later' if later else '-only'
> +        if ident not in ids:
> +            ids.append(ident)
> +    if not ids or any(i not in available for i in ids):
> +        return None, set(ids)
> +    # A match is a complete license text, even when other text lowers th=
e
> +    # coverage. Offer a choice only when the licenses cover most of the
> file.
> +    choice =3D result.get('percent', 0) >=3D min_percent and
> _CHOICE_RE.search(text)
> +    op =3D ' OR ' if len(ids) > 1 and choice else ' AND '
> +    return op.join(sorted(ids)), set(ids)
> +
> +
> +def scan_licenses(paths, licensecheck, d, min_percent=3D80.0):
> +    """
> +    Identify the licenses in files with the licensecheck tool.
> +
> +    Returns a dict that maps each path to (node, ids): node is an
> +    oe.spdx_license node, or None when the licenses in the file are not
> +    identified with confidence; ids is the set of license identifiers th=
at
> +    were found, also when node is None.
> +
> +    An SPDX-License-Identifier line is used as it is. Otherwise every
> +    license that licensecheck finds is used, if each one has a text in
> +    COMMON_LICENSE_DIR or LICENSE_PATH. The licenses are joined with OR
> when
> +    they cover at least min_percent of the file and the file offers a
> choice
> +    between them, and with AND otherwise. A file without a license that
> only
> +    dedicates the code to the public domain is LicenseRef-PD.
> +    """
> +    import json
> +    import subprocess
> +
> +    available =3D _available_licenses(d)
> +    results =3D {}
> +    paths =3D list(paths)
> +    for i in range(0, len(paths), 200):
> +        chunk =3D paths[i:i + 200]
> +        output =3D subprocess.check_output([licensecheck] + chunk,
> text=3DTrue)
> +        for line in output.splitlines():
> +            r =3D json.loads(line)
> +            results[r['file']] =3D r
> +
> +    scanned =3D {}
> +    for path in paths:
> +        with open(path, 'r', errors=3D'replace') as f:
> +            text =3D f.read()
> +        node =3D None
> +        header =3D _SPDX_HEADER_RE.search(text)
> +        expr =3D header.group(1).strip() if header else None
> +        ids =3D set(re.findall(r'[A-Za-z0-9.+-]+', expr)) - {'AND', 'OR'=
,
> 'WITH'} if expr else set()
> +        # Use the header only when each license has a text; exceptions
> have none
> +        lics =3D set(re.findall(r'[A-Za-z0-9.+-]+', re.sub(r'\bWITH\s+\S=
+',
> '', expr or ''))) - {'AND', 'OR'}
> +        if not expr or any(i not in available for i in lics):
> +            expr, ids =3D _licensecheck_expression(results.get(path, {})=
,
> text, available, min_percent)
> +            if not ids and _PUBLIC_DOMAIN_RE.search(text):
> +                expr, ids =3D 'LicenseRef-PD', {'LicenseRef-PD'}
> +        if expr:
> +            try:
> +                node =3D oe.spdx_license.parse(expr)
> +            except oe.spdx_license.ParseError:
> +                node =3D None
> +            if node is not None and any(
> +                    isinstance(n, oe.spdx_license.LicenseId) and
> n.deprecated for n in node.iter()):
> +                node =3D None
> +        scanned[path] =3D (node, ids)
> +    return scanned
> --
> 2.56.1
>
>

--=20
- Thou shalt not follow the NULL pointer, for chaos and madness await thee
at its end
- "Use the force Harry" - Gandalf, Star Trek II

--00000000000029ca7106619b47d0
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><div class=3D"gmail_default" style=3D"fon=
t-size:small"><br></div></div><br><div class=3D"gmail_quote gmail_quote_con=
tainer"><div dir=3D"ltr" class=3D"gmail_attr">On Mon, Nov 30, 2026 at 10:49=
=E2=80=AFPM Tim Orling &lt;<a href=3D"mailto:tim.orling@konsulko.com">tim.o=
rling@konsulko.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote=
" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);=
padding-left:1ex">A hash finds a license only when the text matches common-=
licenses, and<br>
only one license per file. Go modules often ship a variant of a license<br>
text, or several licenses in one file, which become spdx=3DUnknown and<br>
need a line each in license-hashes.csv.<br>
<br>
Add GO_MOD_LICENSE_SCANNER. Set to &quot;licensecheck&quot;, do_update_modu=
les<br>
scans each license file with licensecheck-native and:<br>
<br>
- uses an SPDX-License-Identifier line as it is<br>
- otherwise declares every license found that has a text in<br>
=C2=A0 COMMON_LICENSE_DIR or LICENSE_PATH, with -only or -or-later for the<=
br>
=C2=A0 GNU licenses<br>
- joins them with OR only when the file offers a choice and they cover<br>
=C2=A0 at least 80% of it, and with AND otherwise<br>
- names a public domain dedication LicenseRef-PD<br>
- warns when it finds less than the hash match<br>
- leaves out files such as COPYRIGHT or NOTICE that add no license to<br>
=C2=A0 the ones that the module&#39;s other license files declare<br></bloc=
kquote><div><br></div><div><br></div><div><div class=3D"gmail_default" styl=
e=3D"font-size:small">FWIW, these look good to me.=C2=A0</div><div class=3D=
"gmail_default" style=3D"font-size:small"><br></div><div class=3D"gmail_def=
ault" style=3D"font-size:small">I&#39;m going to pick up some similar chang=
es for meta-virtualization. I can&#39;t</div><div class=3D"gmail_default" s=
tyle=3D"font-size:small">adopt these directly as the way this integrates fo=
r license scanning doesn&#39;t</div><div class=3D"gmail_default" style=3D"f=
ont-size:small">work in all the modes/methods of module handling in meta-vi=
rt.</div><div class=3D"gmail_default" style=3D"font-size:small"><br></div><=
div class=3D"gmail_default" style=3D"font-size:small">But I can close some =
of the functionality gaps and then keep mine close.</div><div class=3D"gmai=
l_default" style=3D"font-size:small"><br></div><div class=3D"gmail_default"=
 style=3D"font-size:small">Cheers,</div><div class=3D"gmail_default" style=
=3D"font-size:small"><br></div><div class=3D"gmail_default" style=3D"font-s=
ize:small">Bruce</div><br></div><div>=C2=A0</div><blockquote class=3D"gmail=
_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204=
,204);padding-left:1ex">
<br>
AI-Generated: Claude Opus 5.5<br>
Signed-off-by: Tim Orling &lt;<a href=3D"mailto:tim.orling@konsulko.com" ta=
rget=3D"_blank">tim.orling@konsulko.com</a>&gt;<br>
---<br>
=C2=A0.../go-mod-update-modules.bbclass=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0| 43 +++++++++<br>
=C2=A0meta/lib/oe/license_finder.py=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0| 93 +++++++++++++++++++<br>
=C2=A02 files changed, 136 insertions(+)<br>
<br>
diff --git a/meta/classes-recipe/go-mod-update-modules.bbclass b/meta/class=
es-recipe/go-mod-update-modules.bbclass<br>
index fc618dd750..bcb80e130d 100644<br>
--- a/meta/classes-recipe/go-mod-update-modules.bbclass<br>
+++ b/meta/classes-recipe/go-mod-update-modules.bbclass<br>
@@ -12,6 +12,13 @@ do_update_modules[network] =3D &quot;1&quot;<br>
=C2=A0#<br>
=C2=A0# These files are machine-generated and should not be modified.<br>
<br>
+# Set to &quot;licensecheck&quot; to identify the licenses with licenseche=
ck-native, the<br>
+# license detection that <a href=3D"http://pkg.go.dev" rel=3D"noreferrer" =
target=3D"_blank">pkg.go.dev</a> uses. It finds every license in a file,<br=
>
+# also when a file holds several, and texts that differ from the ones in<b=
r>
+# common-licenses.<br>
+GO_MOD_LICENSE_SCANNER ??=3D &quot;&quot;<br>
+do_update_modules[depends] +=3D &quot;${@&#39;licensecheck-native:do_popul=
ate_sysroot&#39; if d.getVar(&#39;GO_MOD_LICENSE_SCANNER&#39;) =3D=3D &#39;=
licensecheck&#39; else &#39;&#39;}&quot;<br>
+<br>
=C2=A0python do_update_modules() {<br>
=C2=A0 =C2=A0 =C2=A0import subprocess, tempfile, json, re, urllib.parse<br>
=C2=A0 =C2=A0 =C2=A0from oe.license_finder import find_licenses_up<br>
@@ -77,6 +84,42 @@ python do_update_modules() {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0for node, file, md5 in find=
_licenses_up(pkg_dir, mod_dir, d, first_only=3DTrue, extra_hashes=3Dextra_h=
ashes):<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0lic_files[os.=
path.join(path, file)] =3D (node, md5)<br>
<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 scanner =3D d.getVar(&quot;GO_MOD_LICENSE_SCAN=
NER&quot;)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 if scanner not in (&quot;&quot;, &quot;license=
check&quot;):<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 bb.fatal(f&quot;GO_MOD_LICENSE_S=
CANNER: unsupported value {scanner!r}&quot;)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 if scanner:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 from oe.license_finder import sc=
an_licenses<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 tool =3D os.path.join(d.getVar(&=
quot;STAGING_BINDIR_NATIVE&quot;), &quot;licensecheck&quot;)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 scanned =3D scan_licenses([os.pa=
th.join(mod_cache_dir, f) for f in lic_files], tool, d)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 found_ids =3D {}<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 for lic_file, (node, md5) in lis=
t(lic_files.items()):<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 new, ids =3D scann=
ed[os.path.join(mod_cache_dir, lic_file)]<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 found_ids[lic_file=
] =3D ids<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if new is None:<br=
>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 cont=
inue<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if not isinstance(=
node, oe.spdx_license.UnknownId):<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 old =
=3D {i.to_string() for i in node.iter() if isinstance(i, oe.spdx_license.Li=
censeId)}<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if n=
ot old &lt;=3D ids:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 bb.warn(f&quot;{lic_file}: the hash matches {node.to_string()}, =
licensecheck finds {new.to_string()}&quot;)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 lic_files[lic_file=
] =3D (new, md5)<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 # Files such as COPYRIGHT or NOT=
ICE next to the license files often<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 # hold no license text. Leave ou=
t a file that is not identified when<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 # the other license files of its=
 module declare every license that<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 # licensecheck finds in it, so t=
hat no license is left out.<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 for lic_file, (node, md5) in lis=
t(lic_files.items()):<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if not isinstance(=
node, oe.spdx_license.UnknownId):<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 cont=
inue<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 licdir =3D os.path=
.dirname(lic_file)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 declared =3D set()=
<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 for other, (onode,=
 _) in lic_files.items():<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if o=
ther !=3D lic_file and os.path.dirname(other) =3D=3D licdir \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 and not isinstance(onode, oe.spdx_license.UnknownI=
d):<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 declared |=3D {i.to_string() for i in onode.iter() if isinstance=
(i, oe.spdx_license.LicenseId)}<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if declared and fo=
und_ids[lic_file] &lt;=3D declared:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 bb.n=
ote(f&quot;{lic_file}: no license beyond {&#39; &#39;.join(sorted(declared)=
)}, left out&quot;)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 del =
lic_files[lic_file]<br>
+<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0licenses =3D []<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0lic_files_chksum =3D []<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0for lic_file in lic_files:<br>
diff --git a/meta/lib/oe/license_finder.py b/meta/lib/oe/license_finder.py<=
br>
index cd290adf59..e8e44dab4a 100644<br>
--- a/meta/lib/oe/license_finder.py<br>
+++ b/meta/lib/oe/license_finder.py<br>
@@ -218,3 +218,96 @@ def find_licenses(srctree, d, first_only=3DFalse, extr=
a_hashes=3D{}):<br>
=C2=A0def find_licenses_up(srcdir, topdir, d, first_only=3DFalse, extra_has=
hes=3D{}):<br>
=C2=A0 =C2=A0 =C2=A0licfiles =3D find_license_files(topdir, first_only, src=
dir)<br>
=C2=A0 =C2=A0 =C2=A0return match_licenses(licfiles, topdir, d, extra_hashes=
)<br>
+<br>
+<br>
+# licensecheck still uses SPDX&#39;s deprecated GNU identifiers<br>
+_DEPRECATED_GNU =3D {&#39;GPL-1.0&#39;, &#39;GPL-2.0&#39;, &#39;GPL-3.0&#3=
9;, &#39;LGPL-2.0&#39;, &#39;LGPL-2.1&#39;, &#39;LGPL-3.0&#39;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&#39;=
AGPL-1.0&#39;, &#39;AGPL-3.0&#39;, &#39;GFDL-1.1&#39;, &#39;GFDL-1.2&#39;, =
&#39;GFDL-1.3&#39;}<br>
+_LATER_RE =3D re.compile(r&#39;(or|\(at\s+your\s+option\))\s+any\s+later\s=
+version&#39;, re.I)<br>
+# A choice between licenses, not GPL&#39;s &quot;at your option, any later=
 version&quot;<br>
+_CHOICE_RE =3D re.compile(r&#39;at\s+your\s+option,?\s+(under\s+)?either|d=
ual[-\s]licen[sc]ed|&#39;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 r&#39;licensed\s+under\s+either|you\s+(may|can)\s+choose\s+(eith=
er|between)&#39;, re.I)<br>
+_PUBLIC_DOMAIN_RE =3D re.compile(r&#39;(dedicated|released|put|placed)\s+(=
in)?to\s+the\s+public\s+domain&#39;, re.I)<br>
+_SPDX_HEADER_RE =3D re.compile(r&#39;SPDX-License-Identifier:\s*([^\s`*][^=
\n`*]*)&#39;)<br>
+<br>
+<br>
+def _available_licenses(d):<br>
+=C2=A0 =C2=A0 lic_dirs =3D [d.getVar(&#39;COMMON_LICENSE_DIR&#39;)] + (d.g=
etVar(&#39;LICENSE_PATH&#39;) or &quot;&quot;).split()<br>
+=C2=A0 =C2=A0 return {fn for lic_dir in lic_dirs if os.path.isdir(lic_dir)=
 for fn in os.listdir(lic_dir)}<br>
+<br>
+<br>
+def _licensecheck_expression(result, text, available, min_percent):<br>
+=C2=A0 =C2=A0 &quot;&quot;&quot;Turn one licensecheck result into an SPDX =
expression, or None.&quot;&quot;&quot;<br>
+=C2=A0 =C2=A0 ids =3D []<br>
+=C2=A0 =C2=A0 for m in result.get(&#39;matches&#39;, []):<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 if m.get(&#39;url&#39;):<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 continue<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 ident =3D m[&#39;id&#39;]<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 if ident in _DEPRECATED_GNU:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 near =3D text[m[&#39;start&#39;]=
:m[&#39;end&#39;] + 2000]<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 later =3D _LATER_RE.search(near)=
 or _LATER_RE.search(text[:2000])<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ident +=3D &#39;-or-later&#39; i=
f later else &#39;-only&#39;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 if ident not in ids:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ids.append(ident)<br>
+=C2=A0 =C2=A0 if not ids or any(i not in available for i in ids):<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 return None, set(ids)<br>
+=C2=A0 =C2=A0 # A match is a complete license text, even when other text l=
owers the<br>
+=C2=A0 =C2=A0 # coverage. Offer a choice only when the licenses cover most=
 of the file.<br>
+=C2=A0 =C2=A0 choice =3D result.get(&#39;percent&#39;, 0) &gt;=3D min_perc=
ent and _CHOICE_RE.search(text)<br>
+=C2=A0 =C2=A0 op =3D &#39; OR &#39; if len(ids) &gt; 1 and choice else &#3=
9; AND &#39;<br>
+=C2=A0 =C2=A0 return op.join(sorted(ids)), set(ids)<br>
+<br>
+<br>
+def scan_licenses(paths, licensecheck, d, min_percent=3D80.0):<br>
+=C2=A0 =C2=A0 &quot;&quot;&quot;<br>
+=C2=A0 =C2=A0 Identify the licenses in files with the licensecheck tool.<b=
r>
+<br>
+=C2=A0 =C2=A0 Returns a dict that maps each path to (node, ids): node is a=
n<br>
+=C2=A0 =C2=A0 oe.spdx_license node, or None when the licenses in the file =
are not<br>
+=C2=A0 =C2=A0 identified with confidence; ids is the set of license identi=
fiers that<br>
+=C2=A0 =C2=A0 were found, also when node is None.<br>
+<br>
+=C2=A0 =C2=A0 An SPDX-License-Identifier line is used as it is. Otherwise =
every<br>
+=C2=A0 =C2=A0 license that licensecheck finds is used, if each one has a t=
ext in<br>
+=C2=A0 =C2=A0 COMMON_LICENSE_DIR or LICENSE_PATH. The licenses are joined =
with OR when<br>
+=C2=A0 =C2=A0 they cover at least min_percent of the file and the file off=
ers a choice<br>
+=C2=A0 =C2=A0 between them, and with AND otherwise. A file without a licen=
se that only<br>
+=C2=A0 =C2=A0 dedicates the code to the public domain is LicenseRef-PD.<br=
>
+=C2=A0 =C2=A0 &quot;&quot;&quot;<br>
+=C2=A0 =C2=A0 import json<br>
+=C2=A0 =C2=A0 import subprocess<br>
+<br>
+=C2=A0 =C2=A0 available =3D _available_licenses(d)<br>
+=C2=A0 =C2=A0 results =3D {}<br>
+=C2=A0 =C2=A0 paths =3D list(paths)<br>
+=C2=A0 =C2=A0 for i in range(0, len(paths), 200):<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 chunk =3D paths[i:i + 200]<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 output =3D subprocess.check_output([licenseche=
ck] + chunk, text=3DTrue)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 for line in output.splitlines():<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 r =3D json.loads(line)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 results[r[&#39;file&#39;]] =3D r=
<br>
+<br>
+=C2=A0 =C2=A0 scanned =3D {}<br>
+=C2=A0 =C2=A0 for path in paths:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 with open(path, &#39;r&#39;, errors=3D&#39;rep=
lace&#39;) as f:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 text =3D f.read()<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 node =3D None<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 header =3D _SPDX_HEADER_RE.search(text)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 expr =3D header.group(1).strip() if header els=
e None<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 ids =3D set(re.findall(r&#39;[A-Za-z0-9.+-]+&#=
39;, expr)) - {&#39;AND&#39;, &#39;OR&#39;, &#39;WITH&#39;} if expr else se=
t()<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 # Use the header only when each license has a =
text; exceptions have none<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 lics =3D set(re.findall(r&#39;[A-Za-z0-9.+-]+&=
#39;, re.sub(r&#39;\bWITH\s+\S+&#39;, &#39;&#39;, expr or &#39;&#39;))) - {=
&#39;AND&#39;, &#39;OR&#39;}<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 if not expr or any(i not in available for i in=
 lics):<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 expr, ids =3D _licensecheck_expr=
ession(results.get(path, {}), text, available, min_percent)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if not ids and _PUBLIC_DOMAIN_RE=
.search(text):<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 expr, ids =3D &#39=
;LicenseRef-PD&#39;, {&#39;LicenseRef-PD&#39;}<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 if expr:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 try:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 node =3D oe.spdx_l=
icense.parse(expr)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 except oe.spdx_license.ParseErro=
r:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 node =3D None<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if node is not None and any(<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 isin=
stance(n, oe.spdx_license.LicenseId) and n.deprecated for n in node.iter())=
:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 node =3D None<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 scanned[path] =3D (node, ids)<br>
+=C2=A0 =C2=A0 return scanned<br>
-- <br>
2.56.1<br>
<br>
</blockquote></div><div><br clear=3D"all"></div><div><br></div><span class=
=3D"gmail_signature_prefix">-- </span><br><div dir=3D"ltr" class=3D"gmail_s=
ignature">- Thou shalt not follow the NULL pointer, for chaos and madness a=
wait thee at its end<br>- &quot;Use the force Harry&quot; - Gandalf, Star T=
rek II<br><br></div></div>

--00000000000029ca7106619b47d0--
