Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9219.1797423931159004841
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 04:25:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=dxTWDqQQ;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.42, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so13109695e9.0
        for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 04:25:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797423930; x=1798028730; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VvjU37ZV45YftJF8StxMXMUfgnoJxIR2sh004wKERfk=;
        b=dxTWDqQQY+ZgmlPAenQw0qKsJ3Iqe/ebziOA1QourYSt7kvECWPVaUGiEsGlcZIAj+
         /yeHYlVEpo/2YhLyeO2ADUNQaoKkYciw3D82goMkf4behxX9ixjoZdkFZ4WFk2HnBQjT
         ixD1Exo89ANokKeoNoIxIxcHsQWHtJ8nJDyjM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423930; x=1798028730;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=VvjU37ZV45YftJF8StxMXMUfgnoJxIR2sh004wKERfk=;
        b=jHjsMWJElIK6Wele5eLDewHowUriXytFY41So8WLnR2Bv7KzkdxCAvDGgmLcL4NadA
         2yoMgHaqAbXlLkea5mpmJrS0lgkr0JGONb0LDKSeKB+seMb6A43yTVKIpKKN1kP/rbhd
         07bZAP++Y029cGmCnxFKC8EU/BI49mPIWWzd/my2qNyaERHWv5Y3cJ1rwy2Lp0DGNS6I
         msq1JfnkP3Aonh/K66Bz7O42Nr7BFJRs3GZiFmNM7L9YHWNS2k7/RMedGgAEdl8WAQvE
         Bd46EAgZ/J0gvUC85O+BVyqANYLllM8fBmqOGyapNU1J6jcfxP2gYdIJeL7pYl/YfFpk
         eqnw==
X-Gm-Message-State: AB4q+uEhHk1TkhJK+fgHnjSepjSQOUoZyXo+D6kFcoWbmjwRj7XeXdfM
	5aHHIyU6lxOb+4LqvyBTqtlm3HLH1QAufGnsknah5kVvY3g+uwmOM+UirKbJGrYwMazTchKLoIW
	ZuNXr/G4=
X-Gm-Gg: AZFdTZd3WRtdFZ6GwFuhsiD0vgsdqfScArvWWzyBphrr09YjUZtiEYpMlQN7kVkxg99
	iJYqFj2hcObejA/VJmPTN2Q/fRzI7C1fhZlb11C368kkHRg1oLgastqwVcFUd16b6HBhvxE5uIY
	/FMApzGuCe6GqkVe9FPlkXfn+vrQIYBHGxNxWM9RG5f5fZiwJXcuHfNlCb6MhcwTVWtFpQxIoY3
	/br8qpme6uuKv6puc+0BpSGI5Ja/1N/6Al0uItJ89boph15txzqgQwOhN2ZI+lKfnPWnSupmq6Y
	P3l7dF60Sg2GzYR4R5n1MxWciH65sWNu9m6JUEaqevP6e6RNPisYq3/fuEebQ3BjtGCTbzit0YX
	1sMWcYtzze9cYOwKHOur8fXyrUNrMnaVP7eNSnzgv+4aCewWij+P3HqDfUsq0DA9If4MmHtNjoe
	9CYgQUmtzGDSpmghrHq4Rl+vn10n91rQORMoYC63cWFVpMSG75ZmQKDtOCjT7jk4KcXHAVoxdQF
	vHM23La2CaDdjI3Eu+GgjYf7W58L0RovDhG2eVmT0WOGFAidb+SGdVyQnZLys3+67GXyCi6sKwI
	yBeoASd0xURqeIa0YN/zH6/xn5dUUUspkJAEhcB7s4GMpV+dt755Re6rQo5yr14MOtfQADOIXbb
	r6b0=
X-Received: by 2002:a05:600c:3e06:b0:4bb:d968:7cd6 with SMTP id 5b1f17b1804b1-4bd936bdf71mr43321415e9.8.1797423929798;
        Wed, 16 Dec 2026 04:25:29 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:5e11:811e:ed6a:deef])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8911sm112321535e9.4.2026.12.16.04.25.28
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:25:28 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 4/4] sanity: Drop BB_NO_NETWORK value check and use to_boolean()
Date: Wed, 16 Dec 2026 12:25:23 +0000
Message-ID: <20261216122523.1137437-4-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216122523.1137437-1-richard.purdie@linuxfoundation.org>
References: <20261216122523.1137437-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 12:25:37 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253097
Content-Type: text/plain; charset="utf-8"

The code in bitbake uses to_boolean so the values are checked and this
value sanity test is obsolete and can be dropped.

Switch to use to_boolean so the variable works with boolean values.

Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta/lib/oe/sanity.py | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/meta/lib/oe/sanity.py b/meta/lib/oe/sanity.py
index 358a6335219..da480700d16 100644
--- a/meta/lib/oe/sanity.py
+++ b/meta/lib/oe/sanity.py
@@ -189,14 +189,10 @@ def check_connectivity(d):
     test_uris = (d.getVar('CONNECTIVITY_CHECK_URIS') or "").split()
     retval = ""
 
-    bbn = d.getVar('BB_NO_NETWORK')
-    if bbn not in (None, '0', '1'):
-        return 'BB_NO_NETWORK should be "0" or "1", but it is "%s"' % bbn
-
     # Only check connectivity if network enabled and the
     # CONNECTIVITY_CHECK_URIS are set
-    network_enabled = not (bbn == '1')
     check_enabled = len(test_uris)
+    network_enabled = not bb.utils.to_boolean(d.getVar('BB_NO_NETWORK'), False)
     if check_enabled and network_enabled:
         # Take a copy of the data store and unset MIRRORS and PREMIRRORS
         data = bb.data.createCopy(d)
