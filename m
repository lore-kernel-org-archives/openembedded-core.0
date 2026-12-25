Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.28136.1798210180614263039
 for <openembedded-core@lists.openembedded.org>;
 Fri, 25 Dec 2026 06:49:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=W8kH4uP3;
 spf=pass (domain: gmail.com, ip: 209.85.221.51, mailfrom: 0x6395978@gmail.com)
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f1579078b9so471454f8f.1
        for <openembedded-core@lists.openembedded.org>; Fri, 25 Dec 2026 06:49:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798210179; cv=none;
        d=google.com; s=arc-20260327;
        b=Z5vk3iuXXOn3BbzyId/Awt7I9cSGxIkCW74uM0FT0EN9ox0rmSgEq1JdXv6s2lC/kC
         x+WETHHjGo/BYxFgrxq87evCYJIh+IODW0SPjP8tuoT0XB7f/mf8SEAc7/XC9hzxNxEl
         pVrQ88USzR2wl7584AjmGKVRef8cKCPw46/FpfEN5iZGtd3amiL6Zh2eSmasqNF5qcpU
         yOAF/WnEge8Q8M86xcBQxy+oJWCv4Iyo9Pzoicxi19D+Bo6+V3khWRPiHdJ6yxA7UgOH
         UxmDNxaLEp5WKwRorbOMJVqnVVINbupK7PfM6b4sS3gkfKSiyCqj55uvEwiqI6kPSnSW
         VghQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=wrSVMfbc0q4agit136p3RIE9e4mhfTpkhc3j88GFtug=;
        fh=od6/D616eaz+VzUMWMW0xCD0EvH25A6jK7FNoRkPQX8=;
        b=Ri5irz6hF+g/zoolRF+qX/f1Omru8uCAHcKAvEiP00es1FzdtO06PaAb3Y2bOugtJE
         tjDIH/cw92rQB7smjmwzP1tJjlA9AHma7INdLMGvK6v8qNfIRj7p4Dt1H+2oeubC9h/b
         ZXpdIcTAKFFWb9FLWVEcXZzT87etxRBccql045KNM0ZFH7QJ4qdhW8AgfHbUX+i1yUDu
         gOJaqInuUKqpCmSJrJibxQcizFya6b7D+V3bSJlarR1RZy04ln8Avg6vv4tNEZGxfj2M
         rba/sMR8yhLGo7rikIv9NubMGyOVr6e3cWXTFYqgyW2zdk7qVV8G8oHKaHoHfRK4vKyu
         KnCw==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798210179; x=1798814979; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wrSVMfbc0q4agit136p3RIE9e4mhfTpkhc3j88GFtug=;
        b=W8kH4uP3BY9LCzS2S1Y8mAYb5tzr49VgGtKO9PlbvEWVqITyPTyiQ0w7EK5yNDCfvz
         SCDxsOGJHk8NTPt+9mbKL6d1ojrE2THJDNdJlz6w/Q4stfO5KGiUN475CK7I1LjeJyy6
         SO7csgBd5dwb8MO/87GfDasUhc8fDYSSQhAyG0kLmvB4072WdmUkOKIqVQdWMC+WZVtx
         iIdpT38hqe8fAAcE/ldboS6ooMnmTM0IFeRXLAut4B2kaB/qFsy8filJNQwAV9Hvjxcq
         oGAm6j8+lOH4D4BFDoeKu9n75SXLv1dnA2yKCtGATfQJR6TqfSmUdYxgGtc1Pvg9ZHT+
         tDgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798210179; x=1798814979;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wrSVMfbc0q4agit136p3RIE9e4mhfTpkhc3j88GFtug=;
        b=q8qSIi9VYoEQb5vi6gB4+ZkZlTol6QYfu+/EUKd2tgELFkepAhBQhY6e/z4jutd+y7
         UtKwaDytvbWnmqSKJ4+fbUUh7gaPzQhsbHY37cHVyfe7P1Ho4pkFhNPcFAhU7H3qR1md
         BE7f3QZvAEasHhQh8R7VOs7S2AbTsMI9FI2WaVNPZFXvI1mNq9PWHWE8QSkXykIlysqS
         ML+jaBPZyrCMSX6YRU9+m+30BNQAfKf/zIJByLZnjh0f6tQvhI8RtmiaWcEx+SbI6jLL
         ylk0+brudG2jYRCo7XQhRm/45IHyeyfBF8DQ+FF4QWIxztgBfmW0N7tR0inmOGAkGTuK
         Dthw==
X-Gm-Message-State: AB4q+uGLd5NsRX18UWquctDxXoO7bxy8bjtZjviKSbqPQYVzqUuqp9fd
	x3I4rCfYiwWsJnqQExRYGbeWjIqnmBKQqdfgaFYMZjuWwCuh9yUIfFGTHfsMT6PCgMuca0+30D+
	l5zJ43khTd3NyX6TPz/oTEFzPQP0qZpZAlPvOM2E=
X-Gm-Gg: AZFdTZegBECCoDTL+fPwbLX/hio5jCEgPimeA2xw4HgJxoBwBh13ni2jqPgy3GqZaah
	AznA/xsRgkO0SoruQgjS5ja5M1CAys+jiMTluRn3tbhMKNNjnwokzgNtaYPj4xxZjpYHHw8XAuC
	W60Exuu7ZJfA3ECaDplCEOLdsUJ48pAkA2ycgE9UT+jba4kgthM241dJFu5mibVp4YR8MIAorAr
	JlAbQmFDWislF67eCpKFZVwEJf5CShIMrQxCIJRth45ivPRjTXeXWhxQrw1RhyhZ/h6PrbJQxIu
	gUYaROARf72aZJPC0b7nvJ4HYFL8GAdiHXafGO0p2orp43tQHGIUSE9YjFufxkjQxCEXg4RWnBF
	AUHQ2VnPjLjbO53VLEHq58xqitI8Bb8f4StpGLa8tSnnusL/19eGr+//oEHs8CfL+q7gduQcm50
	ngCQ==
X-Received: by 2002:a2e:a812:0:b0:3b3:b231:b05f with SMTP id
 38308e7fff4ca-3c2518f7002mr32615651fa.1.1798209702712; Fri, 25 Dec 2026
 06:41:42 -0800 (PST)
MIME-Version: 1.0
From: Alex T <0x6395978@gmail.com>
Date: Fri, 25 Dec 2026 17:41:31 +0300
X-Gm-Features: Aa3M54q-SG4U_sNd8BvCwkJ5Ba5pkUhUfdaUDYGlx4oYPiFDwQET9CZ-pkiRW18
Message-ID: <CAHZUZdyTgS6Bi-S7r98MOCNPrtAcW2_DQsr3sQQ=a6hBCgVqBw@mail.gmail.com>
Subject: [PATCH] python3-pip: add missing newline after forced shebang
To: openembedded-core@lists.openembedded.org
Cc: "tgamblin@baylibre.com" <tgamblin@baylibre.com>
Content-Type: multipart/alternative; boundary="0000000000008fdb650663765273"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 25 Dec 2026 18:08:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253672

--0000000000008fdb650663765273
Content-Type: text/plain; charset="UTF-8"

Hello,

no_shebang_mangling.patch forces the shebang to '#!/usr/bin/env python3'
but omits the trailing newline in the returned bytes.
With pip 26.0.1 this concatenates with the generated script body and
produces invalid launchers
such as '#!/usr/bin/env python3import sys', which fail with 'env:
python3import sys: No such file or directory'.

Add the missing newline to the returned shebang bytes.

Regards,
AT

AI-Generated: OpenCode, DeepSeek V4.1 Flash 1214
Signed-off-by: Alex Titov <0x6395978@gmail.com>
---
 .../python/python3-pip/no_shebang_mangling.patch                | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git
a/meta/recipes-devtools/python/python3-pip/no_shebang_mangling.patch
b/meta/recipes-devtools/python/python3-pip/no_shebang_mangling.patch
index 998d8a7..7b8e3f2 100644
--- a/meta/recipes-devtools/python/python3-pip/no_shebang_mangling.patch
+++ b/meta/recipes-devtools/python/python3-pip/no_shebang_mangling.patch
@@ -21,7 +21,7 @@ index 0338012..64b00a2 100644
                    https://hg.mozilla.org/mozilla-central/file/tip/mach
          """
 +        if '_PYTHON_SYSCONFIGDATA_NAME' in os.environ:
-+            return b'#!/usr/bin/env python3'
++            return b'#!/usr/bin/env python3\n'
          if os.name != 'posix':
              simple_shebang = True
          elif getattr(sys, "cross_compiling", False):
-- 
2.43.0

--0000000000008fdb650663765273
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Hello,</div><div><br></div><div>no_shebang_mangling.p=
atch forces the shebang to &#39;#!/usr/bin/env python3&#39; but omits the t=
railing newline in the returned bytes.</div><div>With pip 26.0.1 this conca=
tenates with the generated script body and produces invalid launchers</div>=
<div>such as &#39;#!/usr/bin/env python3import sys&#39;, which fail with &#=
39;env: python3import sys: No such file or directory&#39;.</div><br><div>Ad=
d the missing newline to the returned shebang bytes.</div><div><br></div><d=
iv>Regards,</div><div>AT</div><br>AI-Generated: OpenCode, DeepSeek V4.1 Fla=
sh 1214<br>Signed-off-by: Alex Titov &lt;<a href=3D"mailto:0x6395978@gmail.=
com">0x6395978@gmail.com</a>&gt;<br>---<br>=C2=A0.../python/python3-pip/no_=
shebang_mangling.patch =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0| 2 +-<br>=C2=A01 file changed, 1 insertion(+), 1 deletion(-)<br><br>dif=
f --git a/meta/recipes-devtools/python/python3-pip/no_shebang_mangling.patc=
h b/meta/recipes-devtools/python/python3-pip/no_shebang_mangling.patch<br>i=
ndex 998d8a7..7b8e3f2 100644<br>--- a/meta/recipes-devtools/python/python3-=
pip/no_shebang_mangling.patch<br>+++ b/meta/recipes-devtools/python/python3=
-pip/no_shebang_mangling.patch<br>@@ -21,7 +21,7 @@ index 0338012..64b00a2 =
100644<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 <a href=3D"https://hg.mozilla.org/mozilla-central/file/tip/mach">htt=
ps://hg.mozilla.org/mozilla-central/file/tip/mach</a><br>=C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 &quot;&quot;&quot;<br>=C2=A0+ =C2=A0 =C2=A0 =C2=A0 =C2=A0=
if &#39;_PYTHON_SYSCONFIGDATA_NAME&#39; in os.environ:<br>-+ =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0return b&#39;#!/usr/bin/env python3&#39;<br>++ =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return b&#39;#!/usr/bin/env python=
3\n&#39;<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if <a href=3D"http://os.name=
">os.name</a> !=3D &#39;posix&#39;:<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 simple_shebang =3D True<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 elif getattr(sys, &quot;cross_compiling&quot;, False):<br>-- <br>2.43.0</d=
iv>

--0000000000008fdb650663765273--
