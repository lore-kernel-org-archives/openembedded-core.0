Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17071.1797499453563099203
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 01:24:13 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=as6AQR3I;
 spf=pass (domain: gmail.com, ip: 209.85.219.45, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-923e8083cc7so3886096d6.0
        for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 01:24:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797499452; cv=none;
        d=google.com; s=arc-20260327;
        b=Y62uw7RrknCXAgIabbATzf8JbELvBJkD6Cn0LgGnhmeHy31ChY8KSXtQXVHqCyd5Tk
         i8YvlfUWKeNczIERecx/QXqjh5c+HR6Psmdvul87R73tkH9i6rHCYQVyXq9dm7Hd1iJu
         YAle+JW1zhI06QDV93NuRn5wGp4pASqHnEzOC0al0e2VDDsjBdBCEEa/AF/oPVm9PRHG
         89RRRhICh3vy3VOzf5C60WEH27hzrbU1uEKI4Ti5wHWb98phXLw9WcB6pyx1KNgF2TMd
         SKIljGrK4+0g/SpqAOMCHiAdEPY7zDH66tHrkCeEiJS6pkByQ/9zjuEstGKu1v0qS6M1
         qzuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=BEAwni0yExZ9PeAVD/Lr2HN9klequiUHjAACovNafJs=;
        fh=KQ5OfFYhXCSl8R7jQf/8zq0+RbumJovsNhRbVyMWqow=;
        b=AmuL7+8ittKC3wIM+oTSEfG1n7d9LoFB8v4w8MPQKsnF56klkqiFHa8zMIhlPe70RB
         ezXPtp9xnBMGn2HH0zfZ2qvlMZ0M34G39ROcUqE6G9DqzE+BF61rO5LrOOIYSwePUYKl
         kjT92iBvNrRI894SLctvj5q+63VngqfskiOjLY6eqohit3toOo+K6G6PD+Cx1bzyZk0M
         VdBkyS18ZpwOKqHvXHUj0iVP4S+kZ128Woj9paMeiKaq6WIN13gyY+OrlKCwOT3s/Cyd
         z6aX7HravaBx1ocTwEQ0VIBeW0FGqDkSA97icRMDlRR/BTktJ0sFtYVdUmUT4/fnBJDz
         ArTA==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797499452; x=1798104252; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BEAwni0yExZ9PeAVD/Lr2HN9klequiUHjAACovNafJs=;
        b=as6AQR3IwNysMKGow7OZflkhOCPOjEWf2qI1a0C09dFIs7xm4aMWhb2m1MRe7W3XXS
         u13BpePWU5SchZb3am6+ltYqqlK+uP433EgzSPI4q9v/+XqKb9nBpgfJu8tCEAG8y2Lb
         tIkda49dnXbYeUTknn17evm9Lv7oJAmu+YrzD/KhatyknzvMjG7DUgpRtBC/wf/1qx5D
         CR4jVs3BmDOoICJPGCRtQHmlkJ+TjcY0yPm5eA3JYPsElDQPya9bGcgm/MSDWgABGNoj
         E+l8OEwXsfocGLAF4RnNBJG9tPII7UM1kUzyuhycSGTwQDWdDZugs5opcoWuSwdeP4Oz
         zDMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499452; x=1798104252;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BEAwni0yExZ9PeAVD/Lr2HN9klequiUHjAACovNafJs=;
        b=bs+kFyXi1OZTd08SOK0ltdPdBotYXhFjR/qIqgyD3w86SQC4AAHfqmeruqF1xHCrJ6
         zVmOy4dW3RZG2vk3RnxnA8Q9AVgQ7N7ROKyTfHC66gOuAQBaZ723egGEWjePkGjDl6cL
         +wFpGpSQDcj7PHQP14YALWhyJejC+JkAhdIJz4TV24F5mgTaMDpRaWUNXcjY4Amxuiee
         u5xipgI20ZMmM8Oor/GFoPuNv4vlYAIQtDkymj/NY0EhlGlJN9mCWW5aRMU9kkH6+FBv
         LIVaP/5/36eWFH+zLOriFaAexhRyV9+DxbLgdaFsBfRvLl26uNMhbbboiis8lAs1/TiE
         1hLQ==
X-Gm-Message-State: AB4q+uG++s1kO4o/y4ePYOAvJOjWVzwqOzCn4dmzw9b2xJj9Y9qffFBO
	ShAmorrY801rOmZ8OTskJz7QkpAS5e4c8zsu+nuJDsDZd5Ic+RozAm8ACmcaChLsUbYfSTpa3ii
	w7BnBBIw4zmybry+CQC+3YQguk+B4nlY=
X-Gm-Gg: AZFdTZctNResDc2inDVm7lRWV0nr+kQYJWWMqwwxO54yMvOv8m/RAbR8KA1elxxki4/
	trZ8hdKLyG/2AphK+QZGyC+9GwCtK8Jy6++Y1XOdyYYV0ug6rqK66hgrtRibjyDaAA+T+A2mzqc
	hL9F0uxkXnWccMnMdD9adMjibzYWcQ4W/38blYIseMpOt43bMLGVheeCR4InTBC3I+wQV2mdEkO
	hzAhz5xK2MLEU0pH2baAg1DmrErkggHb8b2IHXtdACqZ3k3lU8+xXkFIjDtm5e4Zms+teMClC61
	e04mYFEQxOs3ThZSW0E09RCKaasBPcAo57fVdcEkSyNBu2Cjhse90zMtb9XVpo55Mbdodsst1bU
	JjM06HI71AIj13DIc0UA2+BcOEH/dwo0fIFiA0I2ntbIA15SLvdREnNknVtLN5MuxbKI44Abi1t
	MeCoWntoOVXmfQYFCN
X-Received: by 2002:a05:6214:d83:b0:924:3251:7f75 with SMTP id
 6a1803df08f44-924535ecaa1mr20547046d6.43.1797499452479; Thu, 17 Dec 2026
 01:24:12 -0800 (PST)
MIME-Version: 1.0
References: <20261216183651.1753840-1-abinav.parupudi@windriver.com>
In-Reply-To: <20261216183651.1753840-1-abinav.parupudi@windriver.com>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Thu, 17 Dec 2026 10:24:01 +0100
X-Gm-Features: Aa3M54pJuACSvZfD5LEattSE9NHicUuyM2iCdep3dUU7Z2n-1raDlY6c3qRkVoo
Message-ID: <CANNYZj_PfQj-UTc1kOLkhugFrVsW0eDoMnKFKTpLq6NVheJC5w@mail.gmail.com>
Subject: Re: [OE-core] [PATCH] cdrtools-native: ignore alpha releases in the
 upstream version check
To: Abinav.Parupudi@windriver.com, Ross Burton <ross.burton@arm.com>
Cc: openembedded-core@lists.openembedded.org, Randy.MacLeod@windriver.com, 
	sumanth.gavini@windriver.com
Content-Type: multipart/alternative; boundary="000000000000595d130662d0f464"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 09:24:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253165

--000000000000595d130662d0f464
Content-Type: text/plain; charset="UTF-8"

Thank you for the reasearch. I think we should ask Ross, should we still
try to do something about cdrtools, or just let it be? It's legacy
technology, the component is native-only, so maybe it's best to just leave
it alone?

Alex

On Wed, 16 Dec 2026 at 22:09, Abinav Parupudi via openembedded-core
<Abinav.Parupudi=windriver.com@lists.openembedded.org> wrote:

> The SourceForge files page for cdrtools mentions cdrtools-3.02a09, an
> alpha from 2017, in its download banner. The version check picks it up
> and reports it as the latest release, so AUH proposes an upgrade from
> 3.01 to 3.02a09. The proposed upgrade fails to fetch, because the
> tarball lives under alpha/ and not in the path used by SRC_URI.
>
> Upstream has stopped developing cdrtools. Its README says to use
> schilytools instead, and 3.02a09 is the last alpha. Restrict the version
> check to plain numeric versions so alpha releases are not reported.
>
> Tested with devtool latest-version cdrtools-native:
>   before: Latest version: 3.02a09
>   after:  Latest version: 3.01
>
> Signed-off-by: Abinav Parupudi <abinav.parupudi@windriver.com>
> ---
>  meta/recipes-devtools/cdrtools/cdrtools-native_3.01.bb | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/meta/recipes-devtools/cdrtools/cdrtools-native_3.01.bb
> b/meta/recipes-devtools/cdrtools/cdrtools-native_3.01.bb
> index 231f5cdd28..d716c18968 100644
> --- a/meta/recipes-devtools/cdrtools/cdrtools-native_3.01.bb
> +++ b/meta/recipes-devtools/cdrtools/cdrtools-native_3.01.bb
> @@ -20,6 +20,9 @@ SRC_URI = " \
>
>  SRC_URI[sha256sum] =
> "ed282eb6276c4154ce6a0b5dee0bdb81940d0cbbfc7d03f769c4735ef5f5860f"
>
> +# Upstream is abandoned; ignore the 3.02a* alpha releases listed on
> SourceForge
> +UPSTREAM_CHECK_REGEX = "cdrtools-(?P<pver>\d+(\.\d+)+)\.tar"
> +
>  EXTRA_OEMAKE = "-e MAKEFLAGS= CPPOPTX='${CPPFLAGS}' COPTX='${CFLAGS}'
> C++OPTX='${CXXFLAGS}' LDOPTX='${LDFLAGS}' GMAKE_NOWARN='true'"
>
>  # Stop failures when 'cc' can't be found
>
> -=-=-=-=-=-=-=-=-=-=-=-
> Links: You receive all messages sent to this group.
> View/Reply Online (#253119):
> https://lists.openembedded.org/g/openembedded-core/message/253119
> Mute This Topic: https://lists.openembedded.org/mt/122796487/1686489
> Group Owner: openembedded-core+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-core/unsub [
> alex.kanavin@gmail.com]
> -=-=-=-=-=-=-=-=-=-=-=-
>
>

--000000000000595d130662d0f464
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Thank you for the reasearch. I think we should ask Ro=
ss, should we still try to do something about cdrtools, or just let it be? =
It&#39;s legacy technology, the component is native-only, so maybe it&#39;s=
 best to just leave it alone?</div><div><br></div><div>Alex</div></div><br>=
<div class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=3D"=
gmail_attr">On Wed, 16 Dec 2026 at 22:09, Abinav Parupudi via openembedded-=
core &lt;Abinav.Parupudi=3D<a href=3D"mailto:windriver.com@lists.openembedd=
ed.org">windriver.com@lists.openembedded.org</a>&gt; wrote:<br></div><block=
quote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1=
px solid rgb(204,204,204);padding-left:1ex">The SourceForge files page for =
cdrtools mentions cdrtools-3.02a09, an<br>
alpha from 2017, in its download banner. The version check picks it up<br>
and reports it as the latest release, so AUH proposes an upgrade from<br>
3.01 to 3.02a09. The proposed upgrade fails to fetch, because the<br>
tarball lives under alpha/ and not in the path used by SRC_URI.<br>
<br>
Upstream has stopped developing cdrtools. Its README says to use<br>
schilytools instead, and 3.02a09 is the last alpha. Restrict the version<br=
>
check to plain numeric versions so alpha releases are not reported.<br>
<br>
Tested with devtool latest-version cdrtools-native:<br>
=C2=A0 before: Latest version: 3.02a09<br>
=C2=A0 after:=C2=A0 Latest version: 3.01<br>
<br>
Signed-off-by: Abinav Parupudi &lt;<a href=3D"mailto:abinav.parupudi@windri=
ver.com" target=3D"_blank">abinav.parupudi@windriver.com</a>&gt;<br>
---<br>
=C2=A0meta/recipes-devtools/cdrtools/<a href=3D"http://cdrtools-native_3.01=
.bb" rel=3D"noreferrer" target=3D"_blank">cdrtools-native_3.01.bb</a> | 3 +=
++<br>
=C2=A01 file changed, 3 insertions(+)<br>
<br>
diff --git a/meta/recipes-devtools/cdrtools/<a href=3D"http://cdrtools-nati=
ve_3.01.bb" rel=3D"noreferrer" target=3D"_blank">cdrtools-native_3.01.bb</a=
> b/meta/recipes-devtools/cdrtools/<a href=3D"http://cdrtools-native_3.01.b=
b" rel=3D"noreferrer" target=3D"_blank">cdrtools-native_3.01.bb</a><br>
index 231f5cdd28..d716c18968 100644<br>
--- a/meta/recipes-devtools/cdrtools/<a href=3D"http://cdrtools-native_3.01=
.bb" rel=3D"noreferrer" target=3D"_blank">cdrtools-native_3.01.bb</a><br>
+++ b/meta/recipes-devtools/cdrtools/<a href=3D"http://cdrtools-native_3.01=
.bb" rel=3D"noreferrer" target=3D"_blank">cdrtools-native_3.01.bb</a><br>
@@ -20,6 +20,9 @@ SRC_URI =3D &quot; \<br>
<br>
=C2=A0SRC_URI[sha256sum] =3D &quot;ed282eb6276c4154ce6a0b5dee0bdb81940d0cbb=
fc7d03f769c4735ef5f5860f&quot;<br>
<br>
+# Upstream is abandoned; ignore the 3.02a* alpha releases listed on Source=
Forge<br>
+UPSTREAM_CHECK_REGEX =3D &quot;cdrtools-(?P&lt;pver&gt;\d+(\.\d+)+)\.tar&q=
uot;<br>
+<br>
=C2=A0EXTRA_OEMAKE =3D &quot;-e MAKEFLAGS=3D CPPOPTX=3D&#39;${CPPFLAGS}&#39=
; COPTX=3D&#39;${CFLAGS}&#39; C++OPTX=3D&#39;${CXXFLAGS}&#39; LDOPTX=3D&#39=
;${LDFLAGS}&#39; GMAKE_NOWARN=3D&#39;true&#39;&quot;<br>
<br>
=C2=A0# Stop failures when &#39;cc&#39; can&#39;t be found<br>
<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
Links: You receive all messages sent to this group.<br>
View/Reply Online (#253119): <a href=3D"https://lists.openembedded.org/g/op=
enembedded-core/message/253119" rel=3D"noreferrer" target=3D"_blank">https:=
//lists.openembedded.org/g/openembedded-core/message/253119</a><br>
Mute This Topic: <a href=3D"https://lists.openembedded.org/mt/122796487/168=
6489" rel=3D"noreferrer" target=3D"_blank">https://lists.openembedded.org/m=
t/122796487/1686489</a><br>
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

--000000000000595d130662d0f464--
