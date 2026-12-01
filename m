Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.16250.1796144730606918543
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 09:05:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=k1zFTZaP;
 spf=pass (domain: smile.fr, ip: 209.85.128.42, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso5887675e9.2
        for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 09:05:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796144729; x=1796749529; darn=lists.openembedded.org;
        h=in-reply-to:references:cc:from:subject:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iYyJKvwZ0npMo6lIdKbejgLiTpMwO98eTt3Zo4PjzN8=;
        b=k1zFTZaP9OUXdGK0uvaY0goGVbr6nHDzO+PIi9girXSPGt4H2zKkVEm9YOZhdlR48D
         RZWMyrCZI7v3VMxfW2ct0rW0WoleLOmwCOQV88yh3Qz8guAlIZQ8pIvAJ6Ie4WeTyIcF
         sWs9HsV8IoSX+JoGvhzYhkya2rjQvf0Ng5nsznPeDPD7C/NXOSFhXNXvdZNoYQJXP+cn
         YLLNUhBk9sEe+dqKGGD5AQ7nC6knzub+E1l5zLDij5owxb7iI1YnOx+avK0PiW6lWjrh
         N9QGMTDylW/U4RrJhbw0NB1I7ta6eney7Z2kOI4dHJmasQjVjoCmVenuMCAL+KCaXMd3
         xc4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796144729; x=1796749529;
        h=in-reply-to:references:cc:from:subject:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iYyJKvwZ0npMo6lIdKbejgLiTpMwO98eTt3Zo4PjzN8=;
        b=Rd3RASkLPscrKDSP/CD12gV31VnzhTZ4VoqnTqbUzKeyXFdwEdsmOjPeBChV6SbaPG
         0mdvIvajhnMHKygnIfk4mePLB9CYjvtawRR7NwacVevpabdhuS+pmbLz5oDYw+Blac5t
         yQ37sx8WOvz7wdgxwNFi5qZlZO6QFP8lXvF2DMEOgPgwwJwPgTmCIA0+HtA1jOT8zrAJ
         LqN4OIBmd8hpE718AFUk7LUw4vAwCFUWEa9ASTQVruu2n75FwPlCYxLQe7aW6gpUMaI9
         v3VwRA5N31tssyBroWJCP7tq06+UI3w3HHHSs04asfbV3uImYUk54oRlsODf1qPPlhjG
         MoNQ==
X-Forwarded-Encrypted: i=1; AL+hErGw1q2XYzS7KhY3Ra+Oj4o/2xjovNwHzNqscMNK4cS8jt/pdUkptzF7OwltzkKJL6vWTMDk0PUkAxWaM/N8A9K0FA==@lists.openembedded.org
X-Gm-Message-State: APuU4Z8GsZLbWxj9oVUILHKOvUFbcMG2BGCb9a5zzpQmePLYFqCyNypW
	twq4yRzhOy+EcvxG7SxGSp2Pt0fzllGbpc0eLznnCKJs2IPS3EtgoDhJ5qyGofoYX00=
X-Gm-Gg: AZFdTZeFB7P5GXGQIOzSRB+AbvTNmd0auaYwMYsnhA9vMPgVEm96u1H0ztX3EHqPpyd
	4sd6Y8oSMEmFZiQeQjgCyw4FevhwCREH9X3gHWIJr09vw78pD+3oDw01z4AGMPP1+R1CcYOrNl+
	cV0nzqs1H6g3z27fyg4aL8PeuhZEqbFGlLtGAIAM2giWIvS2uqdWyAshziFVU3258IavCmnTyGM
	qKxsNAeUh10XKNO8jZh/WjHChWRWhLYY8lAxOzjufGLwXciuNbwctBiB1e9HDZ/lmibPdh0Lk1n
	Qx3Tcm5xi4p924+s1lPoauOK/TmvvgrXC+G/j/OgdPWpDRBOmPs0Ab7/MoBro7bAdglV26rXWLC
	kkfWtoPdIkQSWzAWFGV4wM2tI+zLKSuxfzNahzUa89dfvGNwBaFkj97An2mfqPhkmAsPpiNQFXm
	pGC+vOphX0jQwTA2QbJ0LqC6OyHbIwlaXEPajeJTXlNSCtMEAhWwpQVgWLOTitWWY1LYiNQG/Pi
	jinLHxg/x0scmImnn36I/U/wB3IDrarrl/czi45xyyUWxynEAQYunFZld+4mBEJDVUFUvlMS6UJ
	LCE4aBeVOXeiVMQ1tyAfueijFhT4gGBJR5IYVtp5k5BxrTw3w7iBEPgYXXkHuttmT/N4JN3ZIxl
	H94Mqj+VlppJfPYoDvjc=
X-Received: by 2002:a05:600c:5303:b0:4ba:495c:2f5d with SMTP id 5b1f17b1804b1-4bb8880767amr687426835e9.9.1796144728718;
        Tue, 01 Dec 2026 09:05:28 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa0020b0c7d5d76130ef.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:20b0:c7d5:d761:30ef])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9066f6e6sm529570105e9.3.2026.12.01.09.05.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 09:05:28 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 18:05:27 +0100
Message-Id: <DN9K60UO13BZ.WNP24SX7K26S@smile.fr>
To: "Karsten Meinecke" <kmeinecke@triplebit-solutions.de>,
 <openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core][scarthgap][PATCH] insane: fix unimplemented-ptest
 error handling
From: "Yoann Congal" <yoann.congal@smile.fr>
Cc: "Maxin John" <maxin.john@gehealthcare.com>, "Mathieu Dubois-Briand"
 <mathieu.dubois-briand@bootlin.com>, "Richard Purdie"
 <richard.purdie@linuxfoundation.org>
X-Mailer: aerc 0.20.0
References: <20261127095135.420733-1-kmeinecke@triplebit-solutions.de>
In-Reply-To: <20261127095135.420733-1-kmeinecke@triplebit-solutions.de>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 17:05:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251764

On Fri Nov 27, 2026 at 10:51 AM CET, Karsten Meinecke wrote:
> From: Maxin John <maxin.john@gehealthcare.com>
>
> Avoid TypeError when the unimplemented-ptest check encounters
> a FileNotFoundError.
>
> Signed-off-by: Maxin John <maxin.john@gehealthcare.com>
> Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
> Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
> (cherry picked from commit b62d5e681741394ad90501a83a1c66b0e3ab7ce3)
> Signed-off-by: Karsten Meinecke <kmeinecke@triplebit-solutions.de>
> ---
>  meta/classes-global/insane.bbclass | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/meta/classes-global/insane.bbclass b/meta/classes-global/ins=
ane.bbclass
> index 9004a9dce2..7631d3c730 100644
> --- a/meta/classes-global/insane.bbclass
> +++ b/meta/classes-global/insane.bbclass
> @@ -1357,7 +1357,7 @@ python do_qa_patch() {
>          except FileNotFoundError:
>              # pathlib.Path.glob() might throw this when file/directory
>              # disappear while scanning.
> -            bb.note("unimplemented-ptest: FileNotFoundError exception wh=
ile scanning (disappearing file while scanning?). Check was ignored." % d.g=
etVar('PN'))
> +            bb.note("Recipe %s QA: unimplemented-ptest: FileNotFoundErro=
r exception while scanning (disappearing file while scanning?). Check was i=
gnored." % d.getVar('PN'))
>              pass
>          return False
> =20

Hello,

Can you send the same for wrynose?

Thanks!
--=20
Yoann Congal
Smile ECS

