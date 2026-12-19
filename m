Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.14172.1797682482739629570
 for <openembedded-core@lists.openembedded.org>;
 Sat, 19 Dec 2026 04:14:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=KemYyOwG;
 spf=pass (domain: gmail.com, ip: 74.125.82.48, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b7839816d1so4093103c88.1
        for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 04:14:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797682482; x=1798287282; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EyC7z02X0EbgemwV9KyC9doUwWlQk0K5gEBZb434a/c=;
        b=KemYyOwGGingxUiOafNEc4hnA8drTPGEUjDhn493JPvVVAYy3vF6AVuASTluP7N9/c
         aJndR5W1g66d5Gb59HMhVljg7dq+cS9yywH2Ttld2X/BZgfOpi4lFFWC2p/iapPiphj4
         vJovEuvB7D5pC3pc32FzYCVjX0of+Imeu1k9SDZOykU958ODKBS440yczj7eBtW/1lnl
         2lH+0BQtQ0LqsYqi8/+jSqBUFpqd2wzA+p3ZVmjogEcUaK8KPuaEuHZ5OGM3UTzbGuA8
         vsdELqGFiojODW7DzViN2cDCcGBZldDaBtbLy/jMmV2LTCrVIq3/hEtEk8LM5FKYx7Qm
         u+qA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797682482; x=1798287282;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EyC7z02X0EbgemwV9KyC9doUwWlQk0K5gEBZb434a/c=;
        b=GdHHVWuYJoopU7iaq+UcxqHYjJKD2fAm8tR7xlOMcEucRf8j+E4M/0pnQ3W08el2+q
         OCRwYKU6mpDS9nNd9xetN3cAKEB09oNgLLuRxq9iiKGzJ71ysYVJz9uAof084zjVhGEa
         pePTt5wqHZfNLdew1SWp7vA2jU8RPQc1zvqS2ICwfWS1tWT3Z9JiGyBbyiYju9qigdES
         h5Wt3Hxj2LmpY1eiyN9o5cBVzEk7zH7tLKL3x2GQYLcOK7kcDspc/KCIj5/j2tJD/h2J
         shECQ84XivNbiASVrEvcrFP2T1bH6+JtHaMqox2nA/7SkE7bU7B9UrnVJmVHHbT3Er8l
         RqHA==
X-Gm-Message-State: AB4q+uEfSUawQHoRX8qm2uKkU4zD1SAYC8dDbdEpCBt4suXUIUapagY7
	X61MFxCeaCP8rdCUft+kEsP8f/W7pTW9e/OBAzwWh8wHkVoSQWwa1Ae2BXUajE9jm5s=
X-Gm-Gg: AZFdTZfmdbiCPEFioty3SSVQZxxSo4j/CXVKuXGJqCUqUUTADs4NVVH+aowTtmVoyLX
	DURarqzPRJJnexEMowlxi3XZvTsoKOjg1NZzqvCSeVVS2urjrzgeJBzkpbf89eeYzZjLIl4+1AN
	a3o3qB4hFii33ccCJJg96D08OaYK3E136ZcJUQrc9evn0AomAwYww4/8ljgXHOXpxaUwGNJVXS9
	nYd87241JUWVqx3U6/zdHM/1LTlFU1KrQ1pxinakNdbdN9eDqavj+/589hc4aXr5tNCuzh8/dkg
	YeG/OdTKEe7UxX+fE2Vd2O1R+6zOkI6WnkqjNmcCN5bc0wAQ1o/5ipoSUvx4inxFiNFEX0cuTRi
	LIJM51LKTyZbFuS5lZjTDZr7pP43z2cwjQOcLxpj7pMltZdRU1PZ8TeU407Jhkko6fRpgn8cfbV
	WHDcsmL4G+btvaeTolH1ssNih7Kw/MAGQiXqGKbdEoQT/dLNQ8toDhtGOnFeM1YxII2eAxvHwGi
	OWL4Xo0BdZui4o/rAOPkb04xfV4tEtDNppbv6+DD8dHe+4j38VNZ3OXMY5+mYBVcsGLsQ73gYka
	Y4kuVe1oHnLJahK4RRMSOtxrrwJB1SK54iMgkJgJcCQ21w53ftJXpyC5Xu5CJXfxzs9v0Kjyfv5
	XmhlZnbO0OltPOnsHk89BZJhDAjN5E7xz9aeG33WYdQ8Qy59O+5Y+q6x1eL3rN0L8iC9n9bkUjq
	iRcXCQUyo/AaNh5X3biUo+ndv8OnTLxbndyi6T/yAcfYFS6fz82rwG7dLSEZ71xIozzTodzVDy6
	epNl5R4a6iQOip7R6Uc7iYnuRzA3kVKvxX3ua1fMMvAhk96rtQ1CG09z0fs44SKuawnFWp2gd6m
	rp1/dXK+VT9r767oHMCQAkfRBw==
X-Received: by 2002:a05:7022:287:10b0:1b7:7637:2513 with SMTP id a92af1059eb24-1c14e8d7fe0mr1655213c88.13.1797682481996;
        Sat, 19 Dec 2026 04:14:41 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm5861172c88.7.2026.12.19.04.14.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 04:14:41 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-core@lists.openembedded.org
Cc: bruce.ashfield@gmail.com,
	mengcc@amazon.com
Subject: Re: [RFC PATCH 3/3] kernel-devsrc: normalize the LLVM tools in auto.conf.cmd
Date: Sat, 19 Dec 2026 04:14:40 -0800
Message-ID: <20261219121440.151030-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219022607.3045537-4-bruce.ashfield@gmail.com>
References: <20261219022607.3045537-4-bruce.ashfield@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 12:14:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253374
Content-Type: text/plain; charset="utf-8"

This doesn't stop syncconfig from re-running yet. With LLVM=1 kbuild sets
HOSTCC=clang and HOSTCXX=clang++, but the seds right below still record gcc and
g++. On a clang kernel those need to become clang and clang++ too.

Also, LD is only ld.lld when ld-is-lld is in DISTRO_FEATURES. Otherwise it is
ld.bfd, gets rewritten to "ld", and still differs from LLVM=1. Worth handling,
or narrowing the commit message.
