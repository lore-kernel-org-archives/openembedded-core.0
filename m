Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4405.1796933732190869411
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 12:15:32 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=uKiSKUdJ;
 spf=pass (domain: gmail.com, ip: 209.85.128.48, mailfrom: alex.kanavin@gmail.com)
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so912195e9.3
        for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 12:15:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933731; x=1797538531; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mmagMtvOKLDz0BFSJkhb5Eq2IvQWmelQ2va03mLPino=;
        b=uKiSKUdJc9IRuWamYJMVQzR+pRr+M9cPDhjVPwzoIOU4SH2aRpknxb3iCJOXQTYf/R
         tU9bVzCCcHiZK3MciPQv3FvYH5m9oLUYLEJ8xQAQbP+Me4nVg6sdVW8wLINhBZAx0ixf
         Q1j/Nbw0nZ7tZ+Uut6jXPkkenxFv70qsSK2tS95cRRZ5HhNYAEoqA5Dtt7f2TI0LX/Rc
         kHdOGL0OPONjjYzFvZwGJBqPvFMJnm2N7qGGYCx9X4MrX2kdxjxAxAgjlYT7bVxlgrpK
         NBoAq0CXR0GM07q2CLvn3iHfHbTvbAhlp6fM974FANa4N9JZFsg5UODQmVp5aLKm/EN/
         DB9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933731; x=1797538531;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mmagMtvOKLDz0BFSJkhb5Eq2IvQWmelQ2va03mLPino=;
        b=zG8P8xJgT7pM2YEc9cRjI5PVofMtsAQUJWpeFa9qxsreiX9/xWFIrnhBpUz+qk7gUW
         g7ErZwa2xOZ+udOemjWj6L5dMAj2W+hMEwYFgF5Pq8X4Ad1sjoSZKp9R3Ej5071UgbpZ
         KvsJjwrhrZfhprJAl1cMHaxgvW1Y2GA6wXvCJGULK8bwh77baF2GW7gwjQpgsmgnzxLl
         nzONo4VxZR/9BH6V+F2PUCFj8Xp0tFv2eEfQebQuZlGGom+JaoD9R4QnZEh/xvInjwsB
         niuKf8iVlj5YnxLvi/Djv7nyPng36C9pxUOMFnaJwVJTfOL7NuG5iOUk4IrmnTUf1uhx
         d8bA==
X-Gm-Message-State: APuU4Z9XDKBvLQQLt/9lM0FIBSVpR7dGcF3Ea3+Tr5tGs94hanMr19c+
	W+jf5rjwn3Tip+sM6aLoJgvOjyOL4IvQHRYbaYiPZ6D5pstz/pq1SngCMc4zdw==
X-Gm-Gg: AZFdTZdG6fpchTisAZiGweyZDhNyxr9tZmVLdw72dwaUM6pQ7cZNNRzk9JKFHvfvfKF
	jyi4j9gJwQ8pzPvxFKybaV+6iQOV7jZZblWaTd4o07bB0DJdNUYqa3lXEpDK4oPk47krckmGh7K
	yfD311OrU1s65qD1q7s4QgM2COq6Pkt5Rmf+FGU6iGS0iNLuLm542LOZ+YaFBsgxnYUxoJvRVha
	F0LaQ9qiz2aIsSHkFbEvAvRa3fZs7O4kJPf8+Ph6plss9MFSo4EGNqe0q+ssBN65oT8zpVJJja/
	y0yJtX4I43/WUl/VpzeLBn5UBb/0P1MqLgZ4q74UeY64Nmanxtrru5sml2URxNU8XFhMlbPgJO/
	mpEiPRh7nQhYl8zEJsw/DgOqpBb3ikKuRDlOBolWo0NTZDHT0rA+WpUV72xcK4FfxYzQAGOBopy
	OtF00pK5wluYvyVLcqfI7eiy7TP/eIdFp8Jo+KQT9EZa2+l8/YJ6GNYj69foDtnUohNZcSXSpuc
	/DS7GXKYMrGMsPH9FyjJG0c07GSVuzyLkzgyZtrZr5KgC4e5eSty+zIWpgxPTTyXLw9avsvM97k
	A2/9RtQ7dbz/krtdco9NSE3W8q1ASxDFeiWo+sGdATTddx87EUX79WQHoOTbhMp9LQ==
X-Received: by 2002:a05:600c:4f4c:b0:4bb:7e4e:de69 with SMTP id 5b1f17b1804b1-4bc27a2e28bmr9473655e9.20.1796933730730;
        Thu, 10 Dec 2026 12:15:30 -0800 (PST)
Return-Path: <alex.kanavin@gmail.com>
Received: from Zen2.lab.linutronix.de. (drugstore.linutronix.de. [80.153.143.164])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27d31477sm8408145e9.1.2026.12.10.12.15.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:15:30 -0800 (PST)
From: Alexander Kanavin <alex.kanavin@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Alexander Kanavin <alex@linutronix.de>
Subject: [PATCH 15/25] python3-pdm: upgrade 2.29.4 -> 2.29.8
Date: Thu, 10 Dec 2026 21:15:05 +0100
Message-ID: <20261210201515.809939-15-alex.kanavin@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210201515.809939-1-alex.kanavin@gmail.com>
References: <20261210201515.809939-1-alex.kanavin@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 20:15:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252573
Content-Type: text/plain; charset="utf-8"

From: Alexander Kanavin <alex@linutronix.de>

Signed-off-by: Alexander Kanavin <alex@linutronix.de>
---
 .../python/{python3-pdm_2.29.4.bb => python3-pdm_2.29.8.bb}     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-pdm_2.29.4.bb => python3-pdm_2.29.8.bb} (80%)

diff --git a/meta/recipes-devtools/python/python3-pdm_2.29.4.bb b/meta/recipes-devtools/python/python3-pdm_2.29.8.bb
similarity index 80%
rename from meta/recipes-devtools/python/python3-pdm_2.29.4.bb
rename to meta/recipes-devtools/python/python3-pdm_2.29.8.bb
index 2a2c6d4c828..4e31dc20408 100644
--- a/meta/recipes-devtools/python/python3-pdm_2.29.4.bb
+++ b/meta/recipes-devtools/python/python3-pdm_2.29.8.bb
@@ -4,7 +4,7 @@ LICENSE = "MIT"
 SECTION = "devel/python"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=2eb31a2cc1a758c34b499f287dd04ef2"
 
-SRC_URI[sha256sum] = "48d013ba869b85538fea268107cd7a2c18fd91a6abf785fa4d7ed5951808582d"
+SRC_URI[sha256sum] = "be2299898a4e3eeca88fcc7eb5dfa6e6bc882e619936cad8205710c23ac45305"
 
 inherit pypi python_pdm
 
-- 
2.47.3

