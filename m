Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10622.1798033665950842749
 for <openembedded-core@lists.openembedded.org>;
 Wed, 23 Dec 2026 05:47:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Sy9CLjPv;
 spf=pass (domain: gmail.com, ip: 209.85.160.176, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-56073bddeb9so23853651cf.0
        for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 05:47:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798033665; cv=none;
        d=google.com; s=arc-20260327;
        b=KoRhCIEiNeSXMwLtsLgEx1+y0NH7qftrcqYSsJ3x5neVFskXStDg95nQeHC1qCuF9R
         tvTei6fVDug+WqWGTK9AFHGlupV6tEY0BwDXbX343fQWoNKzkQ6oT7+St7pNlYb2rZTb
         C+qRzgo892IiWeRX+jhDudh/QlXl4I1A6KzI1VSog74D3vKWDun0ttHnjVP5QzOpWQI5
         0TLl/4mGH87tsF1T6ZzhVgcouYGW+gIjBEhVcC54NsVdRRaEQ2T1thtuKdfTcWX1G5Mi
         ZP4K3LH+lpYHSiZrLCfrpXnuDwP3Nveg7eJpJDCe5Yjat5ynqFLMaBgr9iKoKmHcE2B7
         UYMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=FCQOJz7GX/iUQcxMRJAYkqdqufGosytC9zpW5pEwZWM=;
        fh=Al63iBqpnWdxoGOyXQs96BAws153C5gqvfsj//rJxCE=;
        b=RYStAB9ua5lSNRQSouQ2B+E9GHloxcXOhHXJzyE5mp+NgozDtjmhaYgsWnj/fz8Y4f
         s96Z4+few9FZ8lITgvAb5CjlLIyXDoR+PQJvSob2rB9obnN3XHyCB/7QnDScp5T2FUrX
         ciFpSDBfI8p+7HJV5WcZ1QtEySsBQcaHtqm39YNgbwwCoKL3ZDsfJ+NQqeFL6fP3vRcE
         qqGjV83ohHY7EoHdS5fTahIhCi7fdhsQ70OQcO+dZwoPRDkXA+8ukBDnPYpIEyALf6v8
         6szQUNwQAnGjvEkRAUYTJU0wy7y+PxsvuMdr874GYOvGQQfxsV1fUSdn3Hrnxmfqpyr3
         taWw==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798033665; x=1798638465; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FCQOJz7GX/iUQcxMRJAYkqdqufGosytC9zpW5pEwZWM=;
        b=Sy9CLjPvKWvh90h3QmhkYpgZDk0cEsyVuUyzAG7jT9rZi5wY6rrUyvfCAwOAm6aqsf
         x+cJa2tNyPGD1p/cXCDvbkIIuf5Q+Q+7y/yzbkqa+eAyZOXrpeW0LL3+H2/I+3Mh8L8Q
         I6vw7K6QHuZ5PBB8mPgRLULPgxn4AGxnChKJQL9+TaTGeTiLsiLsH72NgEmZhncm7rGc
         GX5xSXUK1ae13wErBl5ZXTl0jNxAZmkbM2lgynTIWPMRFa7JWyrqL+NHcB+KZ9jeAlFy
         pKcJc+viEFU4JDYdGTD+/OmNoagE4X+laEBiXHD4QIR77fD50SfusZHpTO9EXZ+WjpEl
         Vrbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798033665; x=1798638465;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FCQOJz7GX/iUQcxMRJAYkqdqufGosytC9zpW5pEwZWM=;
        b=yFLP9d1Pwy2UgwVM2lIay1C6jFPVK7VKGqeJdhuuFgHkUpurfnTig8OYvCLRiIt0Gh
         2xAoiAR2B5oQYV8nwDcweCxGrYYM5NARfyZD//abvqs0DO4PzzZ0orVEXHp7nOKFaDyn
         ihvcohV28IfIOzOof16WM9eGCHtDbIoGINfiRfTbfgEKV5oBHEzJPqOBUXukdv8xl2v4
         TmtNx1mcOYlcdJpH7FgLhd9Q08zoKEhQ247SYFqRJoPGjfncX7s7NFJpflkV8VycAbSv
         IF4odYg0hI/wdnnBsGiHgJe9c6HtqGFYYtt2dAGwLs7nUXTZcN+JmyEBMBJ6nJAPEToF
         rcEA==
X-Gm-Message-State: AB4q+uHkwmez0ABSo1BK+FKM8ieVn0Z539P9RHpcczLBO9xR0JdPAQnf
	ZBDq5WFquiIlVyos+NyZ4fH9FHhAvTzjaxqB4H874xBMrbr8c6pdfj7uUK2dXMfpAEeR7yiWVOx
	E8bM0/fEtw9U8G/joYR8B4bAfxfsbE/xPoNsk
X-Gm-Gg: AZFdTZfUw4TioINc8PNyXN5dZRtkGGKEfCqf3CLhhWDTzBwoCqZeO/QHMHMUSddkjB6
	k6EtUV2Hez6lh8cjMopCyNoWxffi6OsWHqMqacN4IoCEEAT3HNIf6EHmcB1wyfBASd9gbZK8End
	piWdYKDvet8LZqoRnHmogkXV5X74qHu2xTdQ+d9BA3MDPmROLwkTtBjw7+0mgVAvHUmK7Y4C9OM
	d+t5AXAQL8X5wYqIigFa2+eAX5RSSWFeWiTR9CORxvLvthSSEfBkkm1a3SJrRm3zOO5plVnogXb
	gQjckSp7Mcu1T8tpNpK+PUofH1cg6+qeaAlMcpsE1fKXT44sSZF3GzxqQlsd91tQSdyB8SVPSPi
	Ap0MHE3fPWkRU1Txp8aWKZf7H2AU3W1JOlM7e/VZQGQlYzaBhaBem3dXK/6rmZz54hocXm7Wu8O
	I2o2Tyl4ef2XM9Ut0rdiDH1i96MQCEuRYjFSuR
X-Received: by 2002:ac8:5d07:0:b0:536:6c22:e340 with SMTP id
 d75a77b69052e-5608c99cef2mr104267751cf.23.1798033664930; Wed, 23 Dec 2026
 05:47:44 -0800 (PST)
MIME-Version: 1.0
References: <20261223-list-fragments-output-improvements-v1-1-ae2377520062@bootlin.com>
In-Reply-To: <20261223-list-fragments-output-improvements-v1-1-ae2377520062@bootlin.com>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Wed, 23 Dec 2026 14:47:33 +0100
X-Gm-Features: Aa3M54qm4slUwTmieixaB_Q4vGrfsI8wpaXadsjo88-pYb5yEyFOkjSWvCBpXAs
Message-ID: <CANNYZj8QFNTVzAVYggR2VkxgrP90u9ALKLy8JgA7PQ7r+0S6yA@mail.gmail.com>
Subject: Re: [OE-core] [PATCH] bitbake-config-build: improve list-fragments output
To: antonin.godard@bootlin.com
Cc: openembedded-core@lists.openembedded.org, 
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: multipart/alternative; boundary="000000000000e479ba06634d55f8"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 13:47:50 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253605

--000000000000e479ba06634d55f8
Content-Type: text/plain; charset="UTF-8"

On Wed, 23 Dec 2026 at 14:34, Antonin Godard via openembedded-core
<antonin.godard=bootlin.com@lists.openembedded.org> wrote:

> Example output for 'bitbake-config-build list-fragments':
> https://paste.ack.tf/142901
>
> Example output for 'bitbake-config-build list-fragments --verbose':
> https://paste.ack.tf/405a69


Nice! Thanks!

Alex

--000000000000e479ba06634d55f8
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr">On Wed, 23 Dec 2026 at 14:34, Antonin God=
ard via openembedded-core &lt;antonin.godard=3D<a href=3D"mailto:bootlin.co=
m@lists.openembedded.org">bootlin.com@lists.openembedded.org</a>&gt; wrote:=
</div><div class=3D"gmail_quote gmail_quote_container"><blockquote class=3D=
"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(2=
04,204,204);padding-left:1ex">Example output for &#39;bitbake-config-build =
list-fragments&#39;:<br>
<a href=3D"https://paste.ack.tf/142901" rel=3D"noreferrer" target=3D"_blank=
">https://paste.ack.tf/142901</a><br>
<br>
Example output for &#39;bitbake-config-build list-fragments --verbose&#39;:=
<br>
<a href=3D"https://paste.ack.tf/405a69" rel=3D"noreferrer" target=3D"_blank=
">https://paste.ack.tf/405a69</a></blockquote><div><br></div><div>Nice! Tha=
nks!</div><div><br></div><div>Alex</div></div></div>

--000000000000e479ba06634d55f8--
