Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11835.1796735274913051549
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 05:07:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=fwCPOQNa;
 spf=pass (domain: smile.fr, ip: 209.85.221.43, mailfrom: bastien.jauny@smile.fr)
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so3560955f8f.3
        for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 05:07:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796735273; x=1797340073; darn=lists.openembedded.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kBrduUwWNdylcFcO64L6uJ0ujIAwpodFfCT99xYcP1U=;
        b=fwCPOQNanvavsSKVDi2ypaAZ51zkPsVULWNioHh33lpSOhNHCn0XO6B8TMbV8bDNxL
         V0AoDtu4drh5+xM369YJtAjPKYn0x1fr5DmlV4obtkRCi/NRL0chzh95Ro3L5Zt3aCNH
         VwTkPDH8SkHaApgfTTztOLcb6MaRYXLikicbRyJrssCZgV4d/8ZHCBPuQq0hjJfMLGRq
         hRDpYBhPwgacZA1rbx2LI9m37HfsiROVlP1257uyCvnleB9AGfRH+67Sn0R0xyBkM9/d
         0vMxH74OSbDkzfYvFQR7jAfVMPBLaWY1CNw+wMYa88j/8UWIXgaIbekzuYNsIszb0Gvu
         vrQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735273; x=1797340073;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kBrduUwWNdylcFcO64L6uJ0ujIAwpodFfCT99xYcP1U=;
        b=Ek/hLpe9Z1VfsXBi9rPdOs5wZTOB2TvCyIagQG7lKfnsN5grp9RqHOry1nzUDkLo8r
         5+04Hc3q636kJGkzCRb5Hf9NeU58N8dPpa7D8Mj3lfuJqcH5ZmDWAh1dE0H/SGUzPsyP
         GM2Y0yyTeZHw1giK1QzspZXw6x5EhRsUvRHFimnK62lRSxLndv2TINBW6kuWMAEmHJct
         nLEu8yw/EP5DOBiN1DGzSmsuZzuERYiHr9VytMiEjjxw8mlVkNJf1aCnx9yJmosTBHAy
         eqAT4ONlCH5TNOYzXXteK6JEFc/kpMXnUXmoFP+/9POuEeY0fjDjYIh3X+Qrul1WqkQg
         wpCQ==
X-Forwarded-Encrypted: i=1; AL+hErGmI184p88ZJa1/vd6anUIjtQuYASMby/Bi5rJ+v/SlibBt/+Yn+M+SvmD30KxzcSt2Bdnf65TsEAMRAhA+bI4YKg==@lists.openembedded.org
X-Gm-Message-State: AB4q+uGzgF3sj/QGFiC9XY9WJocyh53UEp/G8g1bVoIwUXgZ0v6m0tIz
	ZsRT2nTPj7eH7gFV34OWaw6W0RyDtrQsB3vysKnSHvfXms6s8kcHUb2dIAnlM6em2KU=
X-Gm-Gg: AZFdTZc19lI8NxIaaAscoED6HoMgEJwQOC6O67In6IyzKojpbo/hOFErmIAWaD7ASpW
	aM+2YMBY9hZkaZKQrwD2q5scie1YZm/tJOTXEsQh8DwUeiPzpeb0ZLiSidpYThWYfOjY49OcP0y
	QSQWfK29BeCt8uYYLZN/sHnsMQj1tepzbafBzsnWxZhu4byB2eBNaaQqb1HkSoYOSkuS7ahd/AT
	xonM6VoyZm7yhetNLOXQNPqS+rV4NiX0vMUByC7x+tal2AZdvm4W4ApBFW1YcRf5ptwW1HE0gVk
	OcGkJnB1memULu4jNcpmZrVV4cYVsgTzHr++j/v9pP7c2anKBr9WzAOyohugS3ysX+vXSBIMAEz
	zVdGCtJU3raEmiD4XwIuAlVmUpjdPGEYY+EQYlKr4nP8AHVhjiq3XEH0Z3Hz93SZCw5xlp3LCYL
	11LYgfiVaNCDRrBUBhhfkKB5coREy0PNwI++8/dTeqwGrl5nY0+e5CRgaM7R3IeOUkUllzagCYN
	QWkHCuMW3Wqi2gu/1pjXR400fTp5xNQ18OIEB+E5kKRRpriAbv4HUOOU0hi7dovHmqTS2zT2xRP
	lOtapz4Q6Or9n1Llx5CZgBmSg1ziEFo2VFXqCmrZKlWlPN043+pv4ibL5K8qX8KvfehrwGK6LUW
	AtpvJXWtXOqgNen8+nckjNCvjB+1TJkBGvDKQJa0ZnY/VFy9s
X-Received: by 2002:a5d:42c6:0:b0:4cf:fa10:2d31 with SMTP id ffacd0b85a97d-4d1e9fe8ffamr20580199f8f.25.1796735273105;
        Tue, 08 Dec 2026 05:07:53 -0800 (PST)
Return-Path: <bastien.jauny@smile.fr>
Received: from localhost (static-css-ccs-204145.business.bouyguestelecom.com. [176.157.204.145])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174452809sm32641255f8f.53.2026.12.08.05.07.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 05:07:52 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 14:07:51 +0100
Message-Id: <DNFDHWTBS4IY.2IQQAWIWMMZGD@smile.fr>
From: "Bastien Jauny" <bastien.jauny@smile.fr>
To: <jinwang.li@oss.qualcomm.com>,
 <openembedded-core@lists.openembedded.org>, <yoann.congal@smile.fr>
Cc: <cheng.jiang@oss.qualcomm.com>, <wei.deng@oss.qualcomm.com>,
 <shuai.zhang@oss.qualcomm.com>, <xiuzhuo.shang@oss.qualcomm.com>
Subject: Re: [OE-core] [wrynose][PATCH] bluez5: backport obexd
 phonebook-dummy and NewMissedCalls fixes
X-Mailer: aerc 0.17.0
References: <20261124032429.3477445-1-jinwang.li@oss.qualcomm.com>
In-Reply-To: <20261124032429.3477445-1-jinwang.li@oss.qualcomm.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 13:08:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252290

On Tue Nov 24, 2026 at 4:24 AM CET, Jinwang Li via openembedded-core wrote:
> Backport three obexd fixes from upstream:
> - Fix FILE* leak in phonebook-dummy
> - Fix the size of the PBAP NewMissedCalls parameter (uint8, not uint16)
> - Report NewMissedCalls for the mch folder in the dummy backend
>
> Signed-off-by: Jinwang Li <jinwang.li@oss.qualcomm.com>
> ---
>  meta/recipes-connectivity/bluez5/bluez5.inc   |   3 +
>  ...exd-Fix-FILE-leak-in-phonebook-dummy.patch |  47 ++++++++
>  ...ap-Fix-NewMissedCalls-parameter-size.patch | 110 ++++++++++++++++++
>  ...d-pbap-Report-NewMissedCalls-for-mch.patch |  74 ++++++++++++
>  4 files changed, 234 insertions(+)
>  create mode 100644 meta/recipes-connectivity/bluez5/bluez5/0001-obexd-Fi=
x-FILE-leak-in-phonebook-dummy.patch
>  create mode 100644 meta/recipes-connectivity/bluez5/bluez5/0001-obexd-pb=
ap-Fix-NewMissedCalls-parameter-size.patch
>  create mode 100644 meta/recipes-connectivity/bluez5/bluez5/0001-obexd-pb=
ap-Report-NewMissedCalls-for-mch.patch

Hi,

This patch will need the same treatment as the precedent, could you
please:
- state the backported commits
- check the applicability to the wrynose version
- submit an adjacent blacksail patch if needed

Thank you,
--=20
Bastien Jauny
Smile

