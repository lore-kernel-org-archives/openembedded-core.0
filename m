Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.34561.1796052447363119735
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 07:27:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=L7bI4Qi1;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.52, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso106593435e9.1
        for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 07:27:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796052446; x=1796657246; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=iqvl+WpLa86qnKpMDxVPqEuaNtBUSUCI52o6Ho8pcck=;
        b=L7bI4Qi1vvJy5v4FtTdJLGQaogeqNUlEcUhU106aZ+j+eFU2K6DMQ1eRhdFm86tDwD
         /dRdYC+iW3INELl+orX89RxQHZmW24i3gdP05cmA6W1CM1OXoh8d5Bvyz+lrJVjuTDGu
         QQR6KNfTdAit5MRxTz4aRNqeIBSUeqMzg4yNk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052446; x=1796657246;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=iqvl+WpLa86qnKpMDxVPqEuaNtBUSUCI52o6Ho8pcck=;
        b=cdBxL49gn5dy9+l+5N96GbTo8ZVQpWQOzRMJruqvy6If27kwPhcYvLdCNrWGxxxQUg
         MvdWMIixTjER2q4t0kQFfEjLNQDo2TZhobm+V300gph+K9TITWNpdFrGeesBy0dswiKX
         tw3TrtSaPfqZKEjihDa/4UtXQ3eAlv1CGfSsD5KjBo+pHO6NIK4Dh9iwHWV2GLiJi6zV
         DxkBXLP+nHIVszpZ7t4FA3kJPVxB4ERUFXr2DsZVUMTGnefwebsobN7BxbF4lN2loeXu
         xsxop2QF+PnNpo2me+OrZ2kD1JOmKdvVoS5OJWQ0dMh8fGN3Nc/ChHVVKef0BP0AnE77
         Mg0w==
X-Gm-Message-State: APuU4Z/1CWTDFQLXRHyqsqlbYlb1xfI/eS8QQwwQ9o2aOpx+W1qqqFTV
	sKQxiAWfR5HgmQL3Ke7JQkSIxbBpc0AGVydOs3oIx8NmbkquHbkl8n8sKuSKhFi+cgazcgHvWBu
	11bpq0pU=
X-Gm-Gg: AZFdTZf+D2pK7PvOiYq9dcHU5i0eI22WFBNPrcK84dwTRFP0QB6h87fpSo9qnSPE+L4
	xI7sAEGS57IR6xWs7oK/hkQxr+WRMzccvprod3G2Tk3lhkuCOqiHzImdzAg5uKfXzkR83WGufH2
	Ohqk1i6/ZDUTlUTmG2qHC0F57VDo3T5fXR/nGCETF0kI4UOgtBjFel8/DNcOxN2mb/9GRwlsAb1
	JupdDJE+LxqBrA/mqJC5rxofJRvFfPbfQMPWp2XLXTjdBoALVd+5Lb5cbKIA/9p5iehL7LUOM0j
	55iExDzg1wK4U9XxZ8VYrnCLlP8XWtsWg4y60WGel8KQjxvuB4hyFxxAmQP2DGb5jZy9+M+Uknr
	D6gJHJ3GwoTkuoLyJj6JDmCoK+lFXoT6xeKTTG+yeQtI1M1o0uLAvi1PiNYq4robRuBDGmxfM+E
	iDknN3Hy5ZKygXyWV5U/ooeIzSsNoBnszSbBUYMhSiAeKg7rHTaUqZ+V4CSqGRffpec1jjZ6etc
	XmLJs1n09bBWPWLIdTLKOK4wi6by0HQJsDKtWK5Aw4vCGzrlWSEqdS9eDR3Cg2LWXaLYlZUpQjk
	N1QzjKO/mz/KiVTRvAp2/8tBm0LXd0IOKjv6f0Oe5XMCBGQLYQUAkh6WCjO/4nKr+GtU/3WTitI
	HdYk=
X-Received: by 2002:a05:600c:a088:b0:4a2:1a:a120 with SMTP id 5b1f17b1804b1-4bb8880ac02mr639780195e9.6.1796052445525;
        Mon, 30 Nov 2026 07:27:25 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:2444:81bb:2aff:8d84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b09bsm1704014155e9.4.2026.11.30.07.27.24
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:27:24 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 13/16] oeqa/selftest/devtool: Don't nest the temp layer around the OE-Core copy
Date: Mon, 30 Nov 2026 15:27:01 +0000
Message-ID: <20261130152704.3471590-13-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130152704.3471590-1-richard.purdie@linuxfoundation.org>
References: <20261130152704.3471590-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 15:27:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251622
Content-Type: text/plain; charset="utf-8"

test_devtool_update_recipe_local_files used the module's templayerdir as
a layer, but that directory also contains the copy of OE-Core used by the
tests, so the layers nested. Bitbake now detects that so use a separate
temporary directory for the layer.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta/lib/oeqa/selftest/cases/devtool.py | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/meta/lib/oeqa/selftest/cases/devtool.py b/meta/lib/oeqa/selftest/cases/devtool.py
index 7d815534996..37b2482a136 100644
--- a/meta/lib/oeqa/selftest/cases/devtool.py
+++ b/meta/lib/oeqa/selftest/cases/devtool.py
@@ -1661,7 +1661,11 @@ class DevtoolUpdateTests(DevtoolBase):
         self._check_repo_status(os.path.dirname(recipefile), expected_status)
         # Now try to update recipe in another layer, so first, clean it
         runCmd('cd %s; git clean -fd .; git checkout .' % os.path.dirname(recipefile))
-        # Create a temporary layer and add it to bblayers.conf
+        # Create a temporary layer and add it to bblayers.conf. This needs its
+        # own directory since the module's templayerdir contains the copy of
+        # OE-Core and layers can't nest.
+        templayerdir = tempfile.mkdtemp(prefix='devtoolqa')
+        self.track_for_cleanup(templayerdir)
         self._create_temp_layer(templayerdir, True, 'templayer')
         # Update recipe in templayer
         result = runCmd('devtool update-recipe %s -a %s' % (testrecipe, templayerdir))
