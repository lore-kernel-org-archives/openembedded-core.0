Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9365.1798028596839249280
 for <openembedded-core@lists.openembedded.org>;
 Wed, 23 Dec 2026 04:23:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=nRY1nKe2;
 spf=pass (domain: gmail.com, ip: 209.85.219.45, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-9249ee83464so12446076d6.1
        for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 04:23:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798028596; cv=none;
        d=google.com; s=arc-20260327;
        b=siAu9Eu6O6rJbjckCIA0JL3UYqGGM63cknkCMJ46pCIC2jft06eu91TI2mhRpw88Ny
         HGxhaVWgVnY7vm9jPYHzHNnvYMLrmYGBvORla7ejchf2dD1lxzjtZlYk81sbugOpQlPa
         2bBywd/x153GH/69aKO5Cg4201Nwux4nTJFBSZAWD9hv2RPs+BfOopUCxk+aGbOzQ8CJ
         pCg7HX0Z0YTLnstxYy8YPSKDn3Qm7z5bG0+aCERwbS5x50ipnRtwpXEwLWl1EBFegEqY
         PS2PjP7zPsKao2Y7ZZqxkbBHAY0x+miipdjB6RvxvhKA0DAzmjS1N1H1+2cN/XmCwabO
         M1Ww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=YMCM1tB9r4zs0ffS2PB9Jyrndm6Tw5w/BPJtS3B1Jn0=;
        fh=10MlPWjELvYraffpwtLOPiypoF2u7Mo2JnF2iknq1Tg=;
        b=it1xRQKVfD+sNU25BeG14StpIFFdOc1bLOKlpXYZaA7Isa1TPLueDAy//dLlTp0eYx
         uq5dKs0A7p+gT77yLj1KfSYXg+FLgE7M1hbk72ckoworgggLXkGEyKuiOUnOLIpqGFLs
         QAEaV5qeWuUZuVnupdoc1MswS77CezeqCgfwT/92mZ5Qw4V4sLH+mz/c+M5zWaz2QPsa
         3//iyt5ngxokG2xfAGbGu4n8UJT73S+ElioQF6LJddGoc0SMgUgz9JjOl45UyDe38Tsx
         2wGhro2I56+NHF2TNrw307mrZOzc9zwtyTB0VGsSCJvL/UqviFsDAgvVpbDuSpUGiKu0
         s+JA==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798028596; x=1798633396; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YMCM1tB9r4zs0ffS2PB9Jyrndm6Tw5w/BPJtS3B1Jn0=;
        b=nRY1nKe2EXp1QQhYYB1ZL2NJrtkolbLtXzA6iXuNS9qF+cwURoRErCTZgPNJ545Aem
         0b0szNmRiQVOFuQJ7Q73fUhFweLUi3oQbOv3znlBYidmvYldcu/HBvHoFRpBo72rGEv7
         hUQFR6hvufYgVqkGKnyNQGl+6NYyrbhw0lPl1lE261i0LsD4twypyrUP1Ho8HgPY3F01
         dQtZaWdRCkIpN5KrnAUOFGou+pTare0wUuRRSEHIIK+s45FNGw9tBfxlpPCva3hzPwfm
         XKieLiygwwjVAYmVxoaKKQWuL2N4xpn5PhNnDxHZrYupTCTf+nA93HPlz3KGWg/qbG4k
         Zv7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028596; x=1798633396;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YMCM1tB9r4zs0ffS2PB9Jyrndm6Tw5w/BPJtS3B1Jn0=;
        b=uYJgkd68S4VeNsvTzSeklUpb7x6D8/SUPO0Yjn57T95SG3xZkDTWtebJYTm/vU1bb7
         JDpHlZcYCatBAsBHRGrYzbwA3tMHxqLTou7XHYj4ILGKq8kzst1brIGIw62svGEpkNvV
         SnLszvf3x0wufg5XW8W/3xDv/GwWmUjAjdg/2iKlt4jvhpJdbq1hLVbyDiG/oeiDvmOv
         Bv76UL0To0jKUQV6LDWn938wBQilDH7r8zID4GAmVielWK+gt9dCw2AJ9UZXkdrrZ6f/
         dfrFZTLI4a1IlLy/FM7Z0tka/2X3Bs5BCT4Z4GQ07uA8Tj0CTnokHKhhrADx9JzXEP1e
         lzRg==
X-Forwarded-Encrypted: i=1; AL+hErG2px/G31Sr9mhd/g0ZuQNBpwZr2KVN4luAZQdSkcZunprcNczshmLsfwF/G5lh5D2m+kKoskujmAFgB7rEA1gUFw==@lists.openembedded.org
X-Gm-Message-State: AB4q+uGlhMpkmE6wsK9E1/4yV/0oLhjE5ZMVu31TnsJ/LlYfu8sq5LJL
	z+NdlzsSEKrR83UTJO/mOVBC8r/qtmmLa6sUo9zX7A7KofrZnrWH6FUREQBaHkmBNuAZ0xa7yOQ
	DfvBgndqojnTljQ9tga6hScPBx9S40BU=
X-Gm-Gg: AZFdTZeCtauty3MtzJfMU+FkibBH+ZEQh41gBQU7sqfUg4M0heGEsl4tzpEBiKFbSL5
	rcnsFRL9qsAFrCaaTt8hJUzfu10ux5aIMRn9mHa/ne6g5HcszZkobq4uGVKzBVNgAPpl9d2GHX2
	mFf7aEe5gRJGK7heOj0VZUWitEYvGkjI6uMbkv1AmdnMJFVY5suQ4FevAT+D90J88+md/FhViRY
	YwjOUT1LQmQZk+ZWsWuzAhVdXzpPZd6r79Sr7Gi5P+K6eM1gpuyTtBS6vEKPVTOBfygpzL80bGK
	/cOKvysVWyIjIwHlZE64GBHRgAm7LlFujMyk2Rmng8WXDdJYzLQtAX0YA+Y2I54HHs1qbmfnNSd
	3CsIjoZgyItEi4VKnw+wkim6aYBfwqGmpGIYPnTs6oE7jj2LWWCtDHPI2bvUCoiWCJ1FfHClbRV
	yhA9oaUOSNyLNCU+U=
X-Received: by 2002:a05:6214:5911:b0:924:83bd:e1a3 with SMTP id
 6a1803df08f44-9249fccb60cmr95918456d6.34.1798028595689; Wed, 23 Dec 2026
 04:23:15 -0800 (PST)
MIME-Version: 1.0
References: <20261218224423.554153-1-marek.vasut@mailbox.org>
 <CANNYZj-=tEvdafzOZFm7HnEvNco5Sp-3EzXruXX=EB3YtOdknQ@mail.gmail.com>
 <463ba487-9060-4040-9706-798d05d26fe8@mailbox.org> <b9e8bf2072ea60c89bfb29e25a80abbba4b7f28c.camel@ericsson.com>
 <CANNYZj8Zg6m0cAEsYuOsfM4uONiM9iHV=N_4n_nkCOir4aWtwg@mail.gmail.com> <422b136a717d8e3635f4517987e892804b918c88.camel@ericsson.com>
In-Reply-To: <422b136a717d8e3635f4517987e892804b918c88.camel@ericsson.com>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Wed, 23 Dec 2026 13:23:04 +0100
X-Gm-Features: Aa3M54ooVRrOTlJYyDCkYxncDTZUm8M4Q5nPTwrV7E4qADiMAlUnxcPe_21MvxI
Message-ID: <CANNYZj-pRUdtUddzt7Fjbu9ssUF15YCgEMuzLtjHV0+VAnHo5Q@mail.gmail.com>
Subject: Re: [OE-core] [PATCH] lib/oe/patch: Restore Upstream-Status regex
 into qa.py
To: Daniel Turull <daniel.turull@ericsson.com>
Cc: "marek.vasut@mailbox.org" <marek.vasut@mailbox.org>, 
	"openembedded-core@lists.openembedded.org" <openembedded-core@lists.openembedded.org>, 
	"richard.purdie@linuxfoundation.org" <richard.purdie@linuxfoundation.org>, 
	"mathieu.dubois-briand@bootlin.com" <mathieu.dubois-briand@bootlin.com>
Content-Type: multipart/alternative; boundary="000000000000bdfc9306634c27b7"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 12:23:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253598

--000000000000bdfc9306634c27b7
Content-Type: text/plain; charset="UTF-8"

On Wed, 23 Dec 2026 at 13:18, Daniel Turull <daniel.turull@ericsson.com>
wrote:

> I actually tried that approach and it still imports bb even if you import
> only a
> variable.
>
> openembedded-core/meta/lib$ python3 -c "import UPSTREAM_STATUS_RE from
> oe.patch"
>   File "<string>", line 1
>     import UPSTREAM_STATUS_RE from oe.patch
>     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
> SyntaxError: Did you mean to use 'from ... import ...' instead?
>
>
>
> openembedded-core/meta/lib$ python3 -c "from oe.patch import
> UPSTREAM_STATUS_RE"
> Traceback (most recent call last):
>   File "<string>", line 1, in <module>
>   File
> "/home/daniel/dev/yocto-master/openembedded-core/meta/lib/oe/patch.py",
> line 12, in <module>
>     import oe.path
>   File
> "/home/daniel/dev/yocto-master/openembedded-core/meta/lib/oe/path.py",
> line 14, in <module>
>     import bb.parse
> ModuleNotFoundError: No module named 'bb'
>

Right, then it should be moved where it doesn't cause issues and imported
specifically, but don't create new micro-modules please.

Alex

--000000000000bdfc9306634c27b7
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr">On Wed, 23 Dec 2026 at 13:18, Daniel Turu=
ll &lt;<a href=3D"mailto:daniel.turull@ericsson.com">daniel.turull@ericsson=
.com</a>&gt; wrote:</div><div class=3D"gmail_quote gmail_quote_container"><=
blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-l=
eft:1px solid rgb(204,204,204);padding-left:1ex">I actually tried that appr=
oach and it still imports bb even if you import only a<br>
variable.<br>
<br>
openembedded-core/meta/lib$ python3 -c &quot;import UPSTREAM_STATUS_RE from=
 oe.patch&quot;<br>
=C2=A0 File &quot;&lt;string&gt;&quot;, line 1<br>
=C2=A0 =C2=A0 import UPSTREAM_STATUS_RE from oe.patch<br>
=C2=A0 =C2=A0 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^<br>
SyntaxError: Did you mean to use &#39;from ... import ...&#39; instead?<br>
<br>
<br>
<br>
openembedded-core/meta/lib$ python3 -c &quot;from oe.patch import UPSTREAM_=
STATUS_RE&quot;<br>
Traceback (most recent call last):<br>
=C2=A0 File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;<br>
=C2=A0 File &quot;/home/daniel/dev/yocto-master/openembedded-core/meta/lib/=
oe/patch.py&quot;,<br>
line 12, in &lt;module&gt;<br>
=C2=A0 =C2=A0 import oe.path<br>
=C2=A0 File &quot;/home/daniel/dev/yocto-master/openembedded-core/meta/lib/=
oe/path.py&quot;,<br>
line 14, in &lt;module&gt;<br>
=C2=A0 =C2=A0 import bb.parse<br>
ModuleNotFoundError: No module named &#39;bb&#39;<br></blockquote><div><br>=
</div><div>Right, then it should be moved where it doesn&#39;t cause issues=
 and imported specifically, but don&#39;t create new micro-modules please.<=
/div><div><br></div><div>Alex=C2=A0</div></div></div>

--000000000000bdfc9306634c27b7--
