Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.277.1798307921954110659
 for <openembedded-core@lists.openembedded.org>;
 Sat, 26 Dec 2026 09:58:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=lnba0Sp2;
 spf=pass (domain: konsulko.com, ip: 209.85.214.182, mailfrom: tim.orling@konsulko.com)
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f7607efdb3so36770195ad.3
        for <openembedded-core@lists.openembedded.org>; Sat, 26 Dec 2026 09:58:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1798307921; x=1798912721; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ooZLH4gjO+MFlYXxR2JAtvRF1pov30fdEmOLMiY71Qg=;
        b=lnba0Sp256VvAMoX3ESpRXh7LXsQPPSLsxi8k5D+3RyfnsoFyGymfkoPYSbuT9ssJS
         Nc8FNM12zSCxXT35k2HRlfpduGD1jv9OZ4nbEtuUR88Ur5Az/Zcczp2TY36h9Jjrwgjr
         yuj/nALnqH38vlamlt8+Cvth6TLNpEFRpWCcQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798307921; x=1798912721;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ooZLH4gjO+MFlYXxR2JAtvRF1pov30fdEmOLMiY71Qg=;
        b=pZyTbkKXJXoYA3Pnm77Z3wmHy6YquPS+dWvJNJSdlKMtFAGd5jRIBpvf/UHDpaDnSH
         NPZKdg97ypOgmqKlQ9mgeE7rmsyFpQA5ZJIV4hurNauBkrjtmkJlZctGnJSQT8gY0/kg
         Gqs98AFLAbncM74FaRdYwsPLnQ8kPc4W48pHyF9wBIPBc3yx+i/jWuENRyDmskXxXctH
         xNax7NAl1OoZIWfbUCB4/N4SNq0aCpoFs314LEyenuGaTvAJZYUZ/HjW7TIDT3h6Ur8g
         6qZB63Z3cm8pPXFefZM+M0g3JtumpHog3riLlTXnCqs4uiIqm8buur3/5IY6K80svVvP
         HdgA==
X-Gm-Message-State: AB4q+uF4aF7d4wobALP5wdWVf/1cVi4QLaH7moQ1kXL7TnH0FLva1Ogm
	rfaTxgd05+HqPVoCkFMTdB3V2WVMYjLkazuIWrfu9Mr1tDpybnyv3LiTAfh+YuyJq0TvZ6qRX2N
	ZXPEH
X-Gm-Gg: AZFdTZdskf3q/lJ/B+6QALsykqdgfdHEl/MKZxyHfCGu1t1bf9b1ehOHQmmz8nkFNwA
	0BbKecaBXg093BIVL5S0MTHbohPqXKrXENBMIdLkCpTdVPoa+yHFYWBQB5UNpYu2xs3jZeb6hLV
	MEg7GLwuEa3qv51xgcqUB3Rqo+oZzUkKm3V08hfjoWrlH/gEylgaWZA/YI5PErEaneUuhhufMYO
	6Xqam1MU7XSNk5lnCY/CpviElFSP+rjz/HlZcOEXnprse/SUh5MVVNKT2ZZvrqQbsqVwMBtbdz3
	3uwMSB2dkdziwGW0wqnT3C9UYq6zPEnbfOY9IBzQKL0hs0HIepowcVAShPbs2DtNYecz7w8tiWG
	9E77MRbxAuh13FgTjNlvtx7L8H0C0mxQTq3y4uqNJQV45Cyq8as/XIuhQGnF2CnSH8GCNZt6Fe2
	ve72/m1C8LSBhrD35g3W4Aa6l8uV/2KWgi2/xCchJwzT14iNsaaWV1RJPuHEX7z2zY/rY2OdVE/
	iusvbgufPrm2Dam8mE1Jz6JYUagx/t8P9MTHoSBsNj+l84lDICwIQbUKvRGmKrI/A8T87F/3Fx5
	GjY3CGn2a5jKGyjASS2XTy3aWv8PGf8tA8b25n1Ef74aeAMZMRyWtquKr/xmDaY8RkSO8zDXDiF
	22Bj7uq0UjELK5WLUOUjPeOXJrmd3500KVJB4Og==
X-Received: by 2002:a17:903:46c8:b0:2f7:61a8:24ef with SMTP id d9443c01a7336-2f7722fc8b7mr134900885ad.15.1798307921380;
        Sat, 26 Dec 2026 09:58:41 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost ([2606:c800:6024:2000:112d:7d8c:64e5:758d])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59b4b341esm149447845ad.1.2026.12.26.09.58.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 09:58:41 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [PATCH] libconvert-asn1-perl: upgrade 0.37 -> 0.39
Date: Sat, 26 Dec 2026 09:57:56 -0800
Message-ID: <20261226175756.1203363-7-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261226175756.1203363-1-tim.orling@konsulko.com>
References: <20261226175756.1203363-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 26 Dec 2026 17:58:50 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253692
Content-Type: text/plain; charset="utf-8"

Decoding now rejects a zero-length INTEGER or ENUMERATED and a BOOLEAN
whose length is not 1, which used to take its value from the next
element, and reports a REAL with a zero-length exponent as a REAL
error.

Changelog:
https://metacpan.org/dist/Convert-ASN1/changes

Tested with the libconvert-asn1-perl ptest on qemux86-64.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 ...ibconvert-asn1-perl_0.37.bb => libconvert-asn1-perl_0.39.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-extended/perl/{libconvert-asn1-perl_0.37.bb => libconvert-asn1-perl_0.39.bb} (92%)

diff --git a/meta/recipes-extended/perl/libconvert-asn1-perl_0.37.bb b/meta/recipes-extended/perl/libconvert-asn1-perl_0.39.bb
similarity index 92%
rename from meta/recipes-extended/perl/libconvert-asn1-perl_0.37.bb
rename to meta/recipes-extended/perl/libconvert-asn1-perl_0.39.bb
index 7ff7263c22..2746667a16 100644
--- a/meta/recipes-extended/perl/libconvert-asn1-perl_0.37.bb
+++ b/meta/recipes-extended/perl/libconvert-asn1-perl_0.39.bb
@@ -7,7 +7,7 @@ LIC_FILES_CHKSUM = "file://README.md;beginline=91;endline=97;md5=ceff7fd286eb6d8
 
 SRC_URI = "${CPAN_MIRROR}/authors/id/T/TI/TIMLEGGE/Convert-ASN1-${PV}.tar.gz"
 
-SRC_URI[sha256sum] = "012b90bbb931e049340a114dbc510f845309d9ca76cc6c4fad751d317b4bf0fa"
+SRC_URI[sha256sum] = "2973765a23719017bf7a3e8c0682335381478167d3ea2c5d44e7979ec3653e43"
 
 S = "${UNPACKDIR}/Convert-ASN1-${PV}"
 
-- 
2.47.3

