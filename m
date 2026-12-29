Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1334.1798508459085921624
 for <openembedded-core@lists.openembedded.org>;
 Mon, 28 Dec 2026 17:40:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=t6TB/Bdl;
 spf=pass (domain: gmail.com, ip: 209.85.215.181, mailfrom: bbnpreetsingh@gmail.com)
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce48a9322f6so793545a12.1
        for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 17:40:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798508458; x=1799113258; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cVv2R5ABP+kFqR+1sls3zvY5lPn3MUH+of0yucVlbQ0=;
        b=t6TB/BdljgTKrYNBSmEK9BwbW99yy109MqfQlhY+E9vH9dfQt0XK8dORyS+oYoLV0w
         MoDN9oFybxUmaTqvh37v2omJ6bckPPK1c/EnBtw7vRoRqRuFxqn4bH5ggGGEbssCuP8Z
         c3E20koMLPDAO4Go7teovHx1SHNcbJjZ4tBOnbNqR2shwenKfO8V8xnqjLu6kvzawcVs
         QHmsptpOnLQBgJhHjxpq9sDsZ/1/kLLarSG+WsJWKi+fzi4mnlCKp8zPkKiF75IAUmyV
         UbjdcUYarzqwkiZz6q9jAadK9kSrfC5OO493zNFVdJKTSkuy8e6HqAm3ceIHJmTNBGiG
         y3qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798508458; x=1799113258;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cVv2R5ABP+kFqR+1sls3zvY5lPn3MUH+of0yucVlbQ0=;
        b=tXZvGfZw8kmuBDy4G5OM35FKgDX+oOZbREKdGFogVwPkD1/1oHYdFOgAD72a1rAO23
         XEjjN7IOzu8B6Qzhwrr1iP2hd9V6tLO4F8daRpmpc4/ZjJCCbA4IEJifm9HzM6tohfCW
         dq6vpp0Lkx+l64rde99NXbSp1+T/DD9cHUq+IltiFc75HSGVUQC8twX+IJqI1XXty3KX
         06zhnL/hYrI1XkOhH3kTJObKNjrf6UEeRrU4AS+FIoIGSg3PM6ryPuX9wsYkmZ2UZ2TW
         hDqZDmelFK4XvupDFO6OH0q2xfyXvWd0OoHYvIjhaJSD+gx2fRXNPy8FhkbQTvtPczLB
         z4wA==
X-Gm-Message-State: AB4q+uGgIj08SWOsNgm05r8LryphUdaR96mSsgnToF1QBoC0GqEWY1+P
	tRmoiw6uMakWUXEZgJAkiIECZa7mfJnJAjDc2AT3Yez721oYQbRthfV/AncMDfF1
X-Gm-Gg: AZFdTZfp+WzQJZDsA7hvvgXEP3Ffp+ddkYjBt3xN6xhYZ2gBzcDj0pG1Q/W9RmJ39LB
	xNKqrAV/A4FmYsgAzqdYa7N7YtaivzeY6PJB0IPe9c0hOE6S3GLl+n0BZJsKj5tdYEhoPnju0P9
	U3C4rD3vUCYg1YEZlcA4xaRorFpr8kBkYT+ILwJ/mDeE9mQXJw5Ubyi63++LbNnZKtXE2Q2dVZk
	BjPh/JE/jssnwc9pRN+V4z95kDG0eKlq++ZYJalb8vFOUyDPol9WCv8AyNfLqmL+Lcv2XY8yema
	vru0pUvaQPhwyueVwkJ/vH4SPdGkgfY2IG6jacsSGp/uIlCM9wZoyhCJkwFybazy61+WXv11su2
	co9depnL/gwq5vkE4DgIev7AKIlrI/4GEIdUEUIYGc4Qt0nJV5DsDs4jGzIyOsq3ivtex4YekFl
	Zo5ylhzupHfmgPrvRpnRMEU5XCZxceA6/Pa4RUEYwZ+6VODWZzGWrcG1LTp1mlvbcRDGJcLnvlR
	yI2xQhCmSClA4sHHOQbvTsBybT8zHhp/uF3Rge4u8XYBtN4p7iq21v0NdZfHsoISvv+UFK9uJiK
	NWw3bGSySOrrhBoQC7ZAPz9FSGdLG93hbLbq4GylnsNTZOixZTVjKJAs2rKdC377O5b1fnCqsJR
	XOUoNm95F1A==
X-Received: by 2002:a17:90b:1c09:b0:3b9:bda1:a6bb with SMTP id 98e67ed59e1d1-3bbbb7df0a3mr19023418a91.58.1798508458349;
        Mon, 28 Dec 2026 17:40:58 -0800 (PST)
Return-Path: <bbnpreetsingh@gmail.com>
Received: from localhost.localdomain ([108.180.159.198])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb75416c47sm45931419a91.13.2026.12.28.17.40.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:40:57 -0800 (PST)
From: Babanpreet Singh <bbnpreetsingh@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: Re: [PATCH] lib/oe/package: allow wildcards in INHIBIT_PACKAGE_STRIP_FILES
Date: Tue, 29 Dec 2026 01:40:57 +0000
Message-ID: <20261229014057.7-1-bbnpreetsingh@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217201203.7-1-bbnpreetsingh@gmail.com>
References: <20261217201203.7-1-bbnpreetsingh@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 29 Dec 2026 01:41:00 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253775
Content-Type: text/plain; charset="utf-8"

Hi,

Gentle ping on this patch. It still applies cleanly to current master.

Thanks,
Baban
