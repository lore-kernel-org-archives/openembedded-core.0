Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.99192.1797339449124319017
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 04:57:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=Jqr5uY9O;
 spf=pass (domain: smile.fr, ip: 209.85.221.47, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-48e09aa5264so495433f8f.2
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 04:57:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797339447; x=1797944247; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H+Q1l1BNnCwuxKap9Ogts6xMD62Ga0AcxGCVBPF2n6Q=;
        b=Jqr5uY9O9CypkA5wGtP+7VLsHvTxbymE0Pq3idy8hreA6xxVAEazHCNKurghBq3uch
         lPja8pUzxPfgN+YXO2QCCyjriRryXJY9eNcHkCslvem+9lwQo8hDYUAz7QY2ctMrOqLx
         G/5UtCdxsDqVWi7Xt6EJ6AxactKtF85dRrcRBeIfnqCWBswiUjX6kzcrYt3HT1Q0Ghd6
         kbgipaUbY6yWCWCfPxY3KTFqaQIf0b0g8paPRDyiJcMTyJaSl20e7yJVY+RWOzYd+wdy
         AB30QjVHsljMWxUcnhDExXVioRJKVKc2Tohtgpnd4vd3GjDcrbR7SPnj3DtChQNyVlfX
         +lmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339447; x=1797944247;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=H+Q1l1BNnCwuxKap9Ogts6xMD62Ga0AcxGCVBPF2n6Q=;
        b=duCIkOI2LALA4oA3ous8PxJ0384uR/HDoNY3wWyzKo+9IKf/r2PunPmYMkq9oaaQ86
         PEZRxx/b1e7TdJZ46FR7JudWhLC4Rd2Y7W79FWlw4h71yRicTi3NrbBxslyajOVPM5MT
         9+gvMtwrsC0jzHyb3/oQWYwpMuGIitVzVH2lfRQzlVUi/BP7qQ+2E23JV1a9d1lT4n5s
         323cPU8nZDhHwhNsxuNWDWPWYX1KLjoUOwpywWKmIyFenkmq2/yw2Loag+XoX8B4MPZ0
         ux1H0OLkLq84PRIMTA30/4KhuHgR5LWsrB49Q1+9rH6UyU9lTxI1rPjcfWxSg1h3BrST
         ETxw==
X-Forwarded-Encrypted: i=1; AL+hErEML2/hab08y78GHTFCVblS8WV+gNhZkkF3twLzBV2GFzElkBlAwU8qT6RMyr51x13zJemvdpZrhYDyjg68tV74kw==@lists.openembedded.org
X-Gm-Message-State: AB4q+uGJE1kskc5kM5rG1q7pvrk2Uvw6JxbhpX/OEocxk017EUV8U3N8
	fVj3ll4EMs7PAaFpKUPjXlw4fUfvz6yJlIfLUw9RNATxs8H7Q8wG030stvjs2tQ1W3M=
X-Gm-Gg: AZFdTZcC4WCyRcg5jyCDTBk3RYYoKRNiXCzcOfIbJBwuzRpUIsmHrgawN6eMgjR98aH
	42b/iEDKdOB0FwjM1bCqR4Su8ZbTy8Jc90IEDLsSVCv6itvD+wDgaXBDASmhHl0rOi71AARnaSF
	Xntnk/Q5dDPnTBfRycTKAlx8rOWp57V75yCRVNI/7Da1/DmkuXDys3Fb35HnbGl2F7czu7+q8T/
	3rNLSENhHg8tVNzRECuEipF4oq+Lhj6lXVMXXJVrvbMJ6KHQb0Z0EuosphCSiulxaPfQ6AmjgSI
	Z1jWl/N1OmvmHZRhJh0Vk+3BEXw2+Boc5pwpAFQrOtV/9rNLtT5MVZQ2NXz4Jcsr8lkTiOoqWwv
	2LwpQW393SzYtqAOsDZwLrKbYyplUs7l5d4/Jgtn96S5+CAAFGrXRMex8Nb7ESUJoOhk0lKXOfA
	lvY1VVyBo9rM+JR7rMGutZCkmBJF0Lt6rq83fVySc7dE8W0yDGpeRnLTZw1UD3euz852UEYOoWC
	qwP6OhZCzHoLKmZYhW3SgMTUfuMqrIvpgXGZMbKXiMe3TX5uz0KYtNag/D0HmWpuFWTdpVPwqUV
	Ia8EPKZmWzi0408mTMwHysqO/oOAe3ouNvLwf8oI5isHR6SOmL55cORag02WzbZoNWEudl5aVSD
	MbcxCPYlJTThb2X+7mqsmXmigtYXNXXkXE5s=
X-Received: by 2002:a05:6000:40cd:b0:4df:5f43:cdec with SMTP id ffacd0b85a97d-4e5590ce6camr16036947f8f.55.1797339447510;
        Tue, 15 Dec 2026 04:57:27 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (static-css-ccs-204145.business.bouyguestelecom.com. [176.157.204.145])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95edc6b55sm3461556f8f.37.2026.12.15.04.57.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 04:57:26 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 13:57:26 +0100
Message-Id: <DNLBNQZBPV0Q.26BKMDNTNERRS@smile.fr>
Subject: Re: [OE-core] [wrynose][PATCH 2/2] sqlite3: fix CVE-2026-50813
From: "Yoann Congal" <yoann.congal@smile.fr>
To: <jakub.szczudlo@nokia.com>, <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261214152154.26060-1-jakub.szczudlo@nokia.com>
 <20261214152154.26060-2-jakub.szczudlo@nokia.com>
 <DNKN752P2OAT.3O4SVODBU3SN3@smile.fr>
 <253511.1797338551636145533@lists.openembedded.org>
In-Reply-To: <253511.1797338551636145533@lists.openembedded.org>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 12:57:39 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252897

On Tue Dec 15, 2026 at 1:42 PM CET, Jakub Szczudlo via openembedded-core wr=
ote:
> Hi,
> as I checked blacksail use sqlite in version 3.53.4 and this CVEs are alr=
eady fixed in it.
> Patch also can only by reverse applied so it is a confirmation.

Ok, thanks for checking.
With the NVD analysis pending, can you send a
  CVE_STATUS[CVE-2026-50813] =3D "fixed-version: ..."
for master and blacksail to make it clear that we are not impacted?
With those (or an update to NVD data), I'll review this one for wrynose.

Regards,
--=20
Yoann Congal
Smile ECS

