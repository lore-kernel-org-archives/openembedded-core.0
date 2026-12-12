Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.32477.1797073387838510990
 for <openembedded-core@lists.openembedded.org>;
 Sat, 12 Dec 2026 03:03:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@mvista.com header.s=google header.b=N/a0zsOu;
 spf=pass (domain: mvista.com, ip: 74.125.82.54, mailfrom: vanusuri@mvista.com)
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5d5df1f13so1274130c88.0
        for <openembedded-core@lists.openembedded.org>; Sat, 12 Dec 2026 03:03:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mvista.com; s=google; t=1797073387; x=1797678187; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ub9Pq0XcDV2KcHRfuHRiw7XaGz2eBap6BR6z+B2yHW0=;
        b=N/a0zsOuM6pRmlzujvqXRTzGXNPWJfX6Igb8gXd5N/4VnCxPDQ5Imgq9amD1loaApy
         3f3PuSWKw+NXw3/t/dGcsUnJGL0n6otUf5+2y4IucRkGwsK5aWPsj/7v8fNqx0ATjoxA
         g2lgQCZvwNzwE9p77MsUGkh9UWU/qK2veYMww=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797073387; x=1797678187;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ub9Pq0XcDV2KcHRfuHRiw7XaGz2eBap6BR6z+B2yHW0=;
        b=T7nclDUvglKBxJJb3CxfzbPIfgvjSalnrL9Sl6wiMJwE5PWIJOf7GtowYQ1JH3U5nc
         Ad+vzT0dWJ5eT2iAGq1zn6PTACe0Z8f08z+rHIRqhLFBpOIKI4OrrRyDTHsicmHOEyam
         S2J+tIAxm4a6tnxWXED0KBFag0fKfm3tZrnVCyer+N/CWhqWvlPMykQpb2XHFIIJf/+C
         oDvkf89qnhKLvjiSalg7ItDjCMbvbKzyUK61kfBeX/9YlCSkVz8GwWyojJM+YyVm77He
         5DFI7iEs3jXJ9DgSP1Fo898PYO5BgiaMi7z8znSriuwAmRwNQwbzo8nL8IsUlcKiR1ft
         6TVA==
X-Gm-Message-State: APuU4Z8Rmk3YCJwrmX1i8S9Nsw7PfAljegwpbHGs0WSgsSHWsGvviES4
	w3mMbndKu8tLqpScPwPynsGsvTVdOWRmCxuVgQGWwHp61d+YKi9F+0+zCa/0Ic/ual6lRQvwmmB
	jSpbb
X-Gm-Gg: AZFdTZdovnj1zMtJI9yb8lulV1VVOzMSsZou/Cg8udfg2JEold+4t5kG6BUgWtOSEPg
	uZsELZo2yUy2SXVPAjZY1/c3flToEip4balpjnOucDHR4muWshYZUsxkFURl3EvfouMI6jKQg/p
	itzcdjqjIsJHeyomswi5S7F5s25OPceRrpl2gf7JdmrPpuTO2k5WcXSfccMHjE9ZYUTUPKdWRgZ
	K1ZjxmvC4d+JUDpjyfSmTwIUlMv82mFxKk5iPh2u2c38C5KXR/I/+7/JaCo6p/wYP6OOOA3Vip/
	rKfvcW4EMhklEu9yKdRhwq1su4yq1W2nuoKjqORkb3S0jLasDKXxr+S6oFyihUMzGH6sA92x6Uy
	hNTCgIgRKuM90x8Bpnh/Cizt6cUyX7L5uNEHrIJnDC1j136n9jWgOcKHM7j6nIu1BGN/a+0H1pk
	AIn9cLoW3AMmBsvZxHhigQapVg+ajqPJJhxc4k0iV/tMRpCyzMVeKwlQTJ8RBYyaAWAuZJS5Cdv
	1ezpSIfGCCSlJsY7V6X9KubvzutX8ESo2c8K4W+6iFzqkM7pQG2SibqII2b1GJC30gKtdSa9Zdl
	wuCeD/3sumS5u+1bP3UTFqTYseu4Yblp
X-Received: by 2002:a05:7022:3a02:b0:1b5:227:7d1f with SMTP id a92af1059eb24-1b621b6bd65mr1455954c88.11.1797073387143;
        Sat, 12 Dec 2026 03:03:07 -0800 (PST)
Return-Path: <vanusuri@mvista.com>
Received: from atlas.mvista.com ([182.74.28.237])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b6221366c9sm5584668c88.6.2026.12.12.03.03.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:03:06 -0800 (PST)
From: Vijay Anusuri <vanusuri@mvista.com>
To: openembedded-core@lists.openembedded.org
Cc: Vijay Anusuri <vanusuri@mvista.com>
Subject: [OE-core][scarthgap][patch 2/2] gstreamer1.0-plugins-base: Fix CVE-2026-85150
Date: Sat, 12 Dec 2026 11:02:51 +0000
Message-Id: <20261212110251.4091116-2-vanusuri@mvista.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261212110251.4091116-1-vanusuri@mvista.com>
References: <20261212110251.4091116-1-vanusuri@mvista.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 12 Dec 2026 11:03:10 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252694
Content-Type: text/plain; charset="utf-8"

Pick commit from [1]

[1] https://gitlab.freedesktop.org/gstreamer/gstreamer/-/merge_requests/12431
[2] https://access.redhat.com/errata/RHSA-2026:69100

Signed-off-by: Vijay Anusuri <vanusuri@mvista.com>
---
 .../CVE-2026-85150.patch                      | 64 +++++++++++++++++++
 .../gstreamer1.0-plugins-base_1.22.12.bb      |  1 +
 2 files changed, 65 insertions(+)
 create mode 100644 meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base/CVE-2026-85150.patch

diff --git a/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base/CVE-2026-85150.patch b/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base/CVE-2026-85150.patch
new file mode 100644
index 0000000000..0fdb720c9e
--- /dev/null
+++ b/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base/CVE-2026-85150.patch
@@ -0,0 +1,64 @@
+From bfeda94b70b265f0969e5831580c6a793093e97f Mon Sep 17 00:00:00 2001
+From: Matthew Waters <matthew@centricular.com>
+Date: Wed, 2 Sep 2026 16:14:23 +1000
+Subject: [PATCH] rtsp/message: fix crash when an auth value started with
+ whitespace
+
+When parsing a field like 'key= ",foo=bar' the space after the '=' would
+be
+considered the end of the key value pair.
+
+The '=' would be found and the key (before the '=') extracted. Then the
+value
+parsing would skip any initial whitespace. advancing beyond the ' '. The
+value
+would then be g_strndup(value, end - value). As `end < value`, This
+attempts to
+copy -1 bytes and fail.
+
+Fix by using the end of the item after skipping over any whitespace.
+
+Fixes
+https://gitlab.freedesktop.org/gstreamer/gstreamer/-/work_items/5278
+
+Part-of:
+<https://gitlab.freedesktop.org/gstreamer/gstreamer/-/merge_requests/12431>
+
+Upstream-Status: Backport [https://gitlab.freedesktop.org/gstreamer/gstreamer/-/commit/bfeda94b70b265f0969e5831580c6a793093e97f]
+CVE: CVE-2026-85150
+Signed-off-by: Vijay Anusuri <vanusuri@mvista.com>
+---
+ gst-libs/gst/rtsp/gstrtspmessage.c | 7 +++++--
+ 1 file changed, 5 insertions(+), 2 deletions(-)
+
+diff --git a/gst-libs/gst/rtsp/gstrtspmessage.c b/gst-libs/gst/rtsp/gstrtspmessage.c
+index ed62636..02ba5e5 100644
+--- a/gst-libs/gst/rtsp/gstrtspmessage.c
++++ b/gst-libs/gst/rtsp/gstrtspmessage.c
+@@ -1416,18 +1416,21 @@ parse_auth_credentials (GPtrArray * auth_credentials, const gchar * header,
+         if (eq[0] == '=') {
+           GstRTSPAuthParam *auth_param = g_new0 (GstRTSPAuthParam, 1);
+           const gchar *value;
++          const gchar *param_end;
+ 
+           /* have an actual param */
+           auth_param->name = g_strndup (header, eq - header);
+ 
+           value = eq + 1;
+           value = skip_lws (value);
+-          auth_param->value = g_strndup (value, item_end - value);
++          param_end = skip_item (value);
++
++          auth_param->value = g_strndup (value, param_end - value);
+           if (value[0] == '"')
+             decode_quoted_string (auth_param->value);
+ 
+           g_ptr_array_add (params, auth_param);
+-          header = item_end;
++          header = param_end;
+         } else {
+           /* at next scheme, header at start of it */
+           break;
+-- 
+2.34.1
+
diff --git a/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base_1.22.12.bb b/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base_1.22.12.bb
index 0f60e79b35..31224a4c7c 100644
--- a/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base_1.22.12.bb
+++ b/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base_1.22.12.bb
@@ -23,6 +23,7 @@ SRC_URI = "https://gstreamer.freedesktop.org/src/gst-plugins-base/gst-plugins-ba
            file://CVE-2025-47806.patch \
            file://CVE-2025-47807.patch \
            file://CVE-2026-18297.patch \
+           file://CVE-2026-85150.patch \
            "
 SRC_URI[sha256sum] = "73cfadc3a6ffe77ed974cfd6fb391c605e4531f48db21dd6b9f42b8cb69bd8c1"
 
-- 
2.34.1

