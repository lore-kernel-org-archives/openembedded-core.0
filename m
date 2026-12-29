Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.869.1798506513150913496
 for <openembedded-core@lists.openembedded.org>;
 Mon, 28 Dec 2026 17:08:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=uH6ioouo;
 spf=pass (domain: konsulko.com, ip: 209.85.214.172, mailfrom: tim.orling@konsulko.com)
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f7607efdb3so50888695ad.3
        for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 17:08:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1798506512; x=1799111312; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JG247SBr5emFlRxXYDRO10kK83jxOd32ot5JC/DEeKM=;
        b=uH6ioouoYL9qEwjlhMp+qdZBBnbiYtSwCCLNjA6FDvJZL0vdO11yDANzSNQYxlYrcl
         irffeRQsVOQfLMmEFft24VbR94lGNYcPHU6w1JWJ+k5ffO0RjjGFtnZ3y53LtMfHLxYM
         imui+Bxk2R3hq9gs+PrgaQdgmkDAiaxZGavfg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506512; x=1799111312;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JG247SBr5emFlRxXYDRO10kK83jxOd32ot5JC/DEeKM=;
        b=VnIphM29D+pwVr/37GETCjC5Ut0zK+Tw/4/s+ZzOsRr2y088m+tzFawgXGsgSD55+x
         Zg1HNBnKyY80iAOxXKdrUjKXzCDg7aP/BBLbHL6Go8SwyXoBoSsblqKUN02Z5wbquYgB
         8N4LqLyr2VmfFkEDJ1HgAryiURNOO4OxzEvgpnnOOJi7a8RNhTtqPop6a4gnbY+dC4TO
         QukEd0T39V0GjBQzZ0ynR5dX7oaL88p43ehTcgZCQmJKr/5oY2RGRuGLG/QOrwEB+GSx
         rgNaZn52svF7mZEvQafZlY9hQ3WCYh/znxKFUgoEd5plmGQfpiY0HKnAMNr9YPh4b1jd
         hQrg==
X-Gm-Message-State: AB4q+uErhaYb2Tzkw3eDlFZOKORkwZ17b0BFSXO7nAPaXfrOEwSl+tFc
	6P9cqCAeJ0Nbv03brRSEjso+SHw1TLT5sVb9OTuxbNmW5NN47IsKC+6Hah/ejA8NjMO70Ay7MvY
	cA/SS
X-Gm-Gg: AZFdTZc+49gsmWdno4vavzpqKmAzdNGcKaceg4M/oV1apTFyv/OVuXeIqMHsKFt9Nfa
	Rx/j2U86hPUCkI2TPqMljYZwfwvksHMbT3vTaNL9kWElXkxaWHLvZ4P2Vupc57Q6pj9W8IDWI14
	QI7qGoHzaZQTt4GZXNy/Qa4XYj/eamaMo6kSMuVCwpNTT+2Iww07j2G32JU4usWbrEQHf2IBfHj
	WzypKAEOhLWC8UVgSZ3sSHspjkxIgZukJC8IGlMOI8qo096sZp0fawTeO/P/7d/WxLSVtzxnhYF
	Kq3/tAAtNu3gMmRjahgHn1TAdKPAo/69L7DeKUAgM76LB8R28WZRc7yQHqnNCnNVsSptjcDNwUR
	LH5GSf9FZRIHVc0opirSNVcAOVNacWBHzWMNHu15kvYKrO2rvaXOzslBftJjTttQh5WMcvmN/KJ
	OXKFWCc8ilhJtdiOMEVjmJ0MfQdicjT1GoaCog3Vy7WysSWsBTRzpZTL/Yoj2WHd9usihWySGtL
	oJPlTAbxiZneUzZFYFf6678eXFa0wI+4wGjcgawFTF0xkumKoEnhGgyVWDTbQ2SZ4Pc5ydZi0qC
	j4yXinfLsFrYHebixL5JofHZOwWcJ2ps0Iks5g3ZK9ZWAQfyOgEh5axM1wrDZhl3hrLkA9Mf3a/
	taJ7y3qe+MJOIA/SCUoc7o/3l0wZn4PN2m2U=
X-Received: by 2002:a17:903:b0e:b0:2f7:349f:a746 with SMTP id d9443c01a7336-2f7722fd226mr194688755ad.16.1798506512171;
        Mon, 28 Dec 2026 17:08:32 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost ([2606:c800:6024:2000:8aa:ec1c:f08:6f97])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f74abc8134sm163298915ad.35.2026.12.28.17.08.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:08:31 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [PATCH 3/7] expat: fix five CVEs
Date: Mon, 28 Dec 2026 17:08:11 -0800
Message-ID: <20261229010820.1002351-3-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261229010820.1002351-1-tim.orling@konsulko.com>
References: <20261229010820.1002351-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 29 Dec 2026 01:08:38 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253769
Content-Type: text/plain; charset="utf-8"

Backport the upstream fixes for CVE-2026-137951, CVE-2026-137992,
CVE-2026-139881, CVE-2026-141595 and CVE-2026-141596, as 2.11.0 is still
the latest release.

CVE-2026-154165 stays open. Its fix depends on subparser changes made
after 2.11.0 and does not build without them.

Tested with the expat ptests on qemux86-64 and qemuarm64.

AI-Generated: Uses Claude Code (Claude Opus 5.6)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 .../expat/expat/CVE-2026-137951.patch         |  29 +++
 .../expat/expat/CVE-2026-137992.patch         |  47 +++++
 .../expat/expat/CVE-2026-139881-01.patch      |  25 +++
 .../expat/expat/CVE-2026-139881-02.patch      |  41 +++++
 .../expat/expat/CVE-2026-141595-01.patch      | 119 ++++++++++++
 .../expat/expat/CVE-2026-141595-02.patch      | 169 ++++++++++++++++++
 .../expat/expat/CVE-2026-141596-01.patch      |  25 +++
 .../expat/expat/CVE-2026-141596-02.patch      |  27 +++
 .../expat/expat/CVE-2026-141596-03.patch      |  79 ++++++++
 meta/recipes-core/expat/expat_2.11.0.bb       |   9 +
 10 files changed, 570 insertions(+)
 create mode 100644 meta/recipes-core/expat/expat/CVE-2026-137951.patch
 create mode 100644 meta/recipes-core/expat/expat/CVE-2026-137992.patch
 create mode 100644 meta/recipes-core/expat/expat/CVE-2026-139881-01.patch
 create mode 100644 meta/recipes-core/expat/expat/CVE-2026-139881-02.patch
 create mode 100644 meta/recipes-core/expat/expat/CVE-2026-141595-01.patch
 create mode 100644 meta/recipes-core/expat/expat/CVE-2026-141595-02.patch
 create mode 100644 meta/recipes-core/expat/expat/CVE-2026-141596-01.patch
 create mode 100644 meta/recipes-core/expat/expat/CVE-2026-141596-02.patch
 create mode 100644 meta/recipes-core/expat/expat/CVE-2026-141596-03.patch

diff --git a/meta/recipes-core/expat/expat/CVE-2026-137951.patch b/meta/recipes-core/expat/expat/CVE-2026-137951.patch
new file mode 100644
index 0000000000..65b7384018
--- /dev/null
+++ b/meta/recipes-core/expat/expat/CVE-2026-137951.patch
@@ -0,0 +1,29 @@
+From 71bdf2beef13f1635be5c31710ab8d9eae75a6ba Mon Sep 17 00:00:00 2001
+From: hyc-alt <250169095+hyc-alt@users.noreply.github.com>
+Date: Thu, 26 Nov 2026 17:12:05 +0100
+Subject: [PATCH] lib: Fix `storeSelfEntityValue` for `XML_GE == 0 &&
+ defined(XML_UNICODE)`
+
+CVE: CVE-2026-137951
+Upstream-Status: Backport [https://github.com/libexpat/libexpat/commit/caa656b196091ab0aaf9086c445b77e1c545331e]
+Signed-off-by: Tim Orling <tim.orling@konsulko.com>
+---
+ lib/xmlparse.c | 5 +++--
+ 1 file changed, 3 insertions(+), 2 deletions(-)
+
+diff --git a/lib/xmlparse.c b/lib/xmlparse.c
+index c252bce8..33192a51 100644
+--- a/lib/xmlparse.c
++++ b/lib/xmlparse.c
+@@ -8042,8 +8042,9 @@ static enum XML_Error
+ storeSelfEntityValue(XML_Parser parser, ENTITY *entity) {
+   // This will store "&amp;entity123;" in entity->textPtr
+   // to end up as "&entity123;" in the handler.
+-  const char *const entity_start = "&amp;";
+-  const char *const entity_end = ";";
++  const XML_Char entity_start[]
++      = {ASCII_AMP, ASCII_a, ASCII_m, ASCII_p, ASCII_SEMI, '\0'};
++  const XML_Char entity_end[] = {ASCII_SEMI, '\0'};
+ 
+   STRING_POOL *const pool = &(parser->m_dtd->entityValuePool);
+   if (! poolAppendString(pool, entity_start)
diff --git a/meta/recipes-core/expat/expat/CVE-2026-137992.patch b/meta/recipes-core/expat/expat/CVE-2026-137992.patch
new file mode 100644
index 0000000000..491fb607cd
--- /dev/null
+++ b/meta/recipes-core/expat/expat/CVE-2026-137992.patch
@@ -0,0 +1,47 @@
+From 53abed05ffaeb6a557788851ae632c89709e94a7 Mon Sep 17 00:00:00 2001
+From: Sebastian Pipping <sebastian@pipping.org>
+Date: Fri, 27 Nov 2026 14:45:53 +0100
+Subject: [PATCH] lib: Fix incomplete attribute list duplicate detection
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+Reported-by: Bartłomiej Dmitruk  <bartek.dmitruk@gmail.com>
+
+CVE: CVE-2026-137992
+Upstream-Status: Backport [https://github.com/libexpat/libexpat/commit/accaab524822d6191bc2ddbeeb7f01e0a56c37fc]
+Signed-off-by: Tim Orling <tim.orling@konsulko.com>
+---
+ lib/xmlparse.c | 19 +++++++++----------
+ 1 file changed, 9 insertions(+), 10 deletions(-)
+
+diff --git a/lib/xmlparse.c b/lib/xmlparse.c
+index 33192a51..4cf84be5 100644
+--- a/lib/xmlparse.c
++++ b/lib/xmlparse.c
+@@ -8219,16 +8219,15 @@ static int
+ defineAttribute(ELEMENT_TYPE *type, ATTRIBUTE_ID *attId, bool isCdata,
+                 bool isId, const XML_Char *value, XML_Parser parser) {
+   DEFAULT_ATTRIBUTE *att;
+-  if (value || isId) {
+-    /* The handling of default attributes gets messed up if we have
+-       a default which duplicates a non-default. */
+-    NAMED *const nameFound
+-        = lookup(parser, &(type->defaultAttForName), attId->name, 0);
+-    if (nameFound)
+-      return 1;
+-    if (isId && ! type->idAtt && ! attId->xmlns)
+-      type->idAtt = attId;
+-  }
++
++  NAMED *const nameFound
++      = lookup(parser, &(type->defaultAttForName), attId->name, 0);
++  if (nameFound)
++    return 1;
++
++  if (isId && ! type->idAtt && ! attId->xmlns)
++    type->idAtt = attId;
++
+   if (type->nDefaultAtts == type->allocDefaultAtts) {
+     /* Detect and prevent integer overflow */
+     if (type->allocDefaultAtts > SIZE_MAX / 2) {
diff --git a/meta/recipes-core/expat/expat/CVE-2026-139881-01.patch b/meta/recipes-core/expat/expat/CVE-2026-139881-01.patch
new file mode 100644
index 0000000000..4ee78b2641
--- /dev/null
+++ b/meta/recipes-core/expat/expat/CVE-2026-139881-01.patch
@@ -0,0 +1,25 @@
+From b41c37e45b966c20eb33f4bfc88ad46802ca2500 Mon Sep 17 00:00:00 2001
+From: Sebastian Pipping <sebastian@pipping.org>
+Date: Mon, 30 Nov 2026 14:04:48 +0100
+Subject: [PATCH] lib: Fix type of `success` in `writeRandomBytes_dev_urandom`
+
+CVE: CVE-2026-139881
+Upstream-Status: Backport [https://github.com/libexpat/libexpat/commit/307189a1aca41873aed81df4640a8f60874fc5e2]
+Signed-off-by: Tim Orling <tim.orling@konsulko.com>
+---
+ lib/random_dev_urandom.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/lib/random_dev_urandom.c b/lib/random_dev_urandom.c
+index 9353fbbd..3c61061c 100644
+--- a/lib/random_dev_urandom.c
++++ b/lib/random_dev_urandom.c
+@@ -46,7 +46,7 @@
+ /* Extract entropy from /dev/urandom */
+ bool
+ writeRandomBytes_dev_urandom(void *target, size_t count) {
+-  int success = false; /* full count bytes written? */
++  bool success = false; /* full count bytes written? */
+   size_t bytesWrittenTotal = 0;
+ 
+   const int fd = open("/dev/urandom", O_RDONLY | O_CLOEXEC);
diff --git a/meta/recipes-core/expat/expat/CVE-2026-139881-02.patch b/meta/recipes-core/expat/expat/CVE-2026-139881-02.patch
new file mode 100644
index 0000000000..497f14ab12
--- /dev/null
+++ b/meta/recipes-core/expat/expat/CVE-2026-139881-02.patch
@@ -0,0 +1,41 @@
+From b1c73abd1a60eba7897da6b86de45a8ffcedefdb Mon Sep 17 00:00:00 2001
+From: Cameron Sparks <cam@sparksd.net>
+Date: Mon, 30 Nov 2026 14:10:24 +0100
+Subject: [PATCH] lib: Fix handling of short reads in
+ `writeRandomBytes_dev_urandom`
+
+CVE: CVE-2026-139881
+Upstream-Status: Backport [https://github.com/libexpat/libexpat/commit/37ab297fd1a32f6e22192ab881b24cb46b9abf82]
+Signed-off-by: Tim Orling <tim.orling@konsulko.com>
+---
+ lib/random_dev_urandom.c | 5 +++--
+ 1 file changed, 3 insertions(+), 2 deletions(-)
+
+diff --git a/lib/random_dev_urandom.c b/lib/random_dev_urandom.c
+index 3c61061c..4c961463 100644
+--- a/lib/random_dev_urandom.c
++++ b/lib/random_dev_urandom.c
+@@ -54,20 +54,21 @@ writeRandomBytes_dev_urandom(void *target, size_t count) {
+     return false;
+   }
+ 
++  ssize_t bytesWrittenMore;
+   do {
+     void *const currentTarget = (char *)target + bytesWrittenTotal;
+     const size_t bytesToWrite = count - bytesWrittenTotal;
+ 
+     errno = 0;
+ 
+-    const ssize_t bytesWrittenMore = read(fd, currentTarget, bytesToWrite);
++    bytesWrittenMore = read(fd, currentTarget, bytesToWrite);
+ 
+     if (bytesWrittenMore > 0) {
+       bytesWrittenTotal += bytesWrittenMore;
+       if (bytesWrittenTotal >= count)
+         success = true;
+     }
+-  } while (! success && (errno == EINTR));
++  } while (! success && (bytesWrittenMore > 0 || errno == EINTR));
+ 
+   close(fd);
+   return success;
diff --git a/meta/recipes-core/expat/expat/CVE-2026-141595-01.patch b/meta/recipes-core/expat/expat/CVE-2026-141595-01.patch
new file mode 100644
index 0000000000..803f03d4c2
--- /dev/null
+++ b/meta/recipes-core/expat/expat/CVE-2026-141595-01.patch
@@ -0,0 +1,119 @@
+From 9c152f929777df727dcd4e09baf3c2e2a79a9575 Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Nurullah=20=C3=96zatak?= <ozataknurullah@gmail.com>
+Date: Tue, 1 Dec 2026 16:13:38 +0300
+Subject: [PATCH] lib: avoid per-tag scan over valueless default attribute
+ declarations
+
+CVE: CVE-2026-141595
+Upstream-Status: Backport [https://github.com/libexpat/libexpat/commit/8c34d95953889670ac0e43e15a5e7f924e70bd2d]
+Signed-off-by: Tim Orling <tim.orling@konsulko.com>
+---
+ lib/xmlparse.c | 38 ++++++++++++++++++++++++++++++++++----
+ 1 file changed, 34 insertions(+), 4 deletions(-)
+
+diff --git a/lib/xmlparse.c b/lib/xmlparse.c
+index 4cf84be5..336aa7fa 100644
+--- a/lib/xmlparse.c
++++ b/lib/xmlparse.c
+@@ -383,6 +383,11 @@ typedef struct {
+   size_t nDefaultAtts;
+   size_t allocDefaultAtts;
+   DEFAULT_ATTRIBUTE *defaultAtts;
++  // Indices into `defaultAtts` of entries that carry a value, so that
++  // storeAtts can skip valueless declarations (e.g. #IMPLIED).
++  // Capacity is `allocDefaultAtts`, same as for `defaultAtts`.
++  size_t nValueDefaultIndex;
++  size_t *valueDefaultIndex;
+   HASH_TABLE defaultAttForName;
+ } ELEMENT_TYPE;
+ 
+@@ -4508,9 +4513,10 @@ storeAtts(XML_Parser parser, const ENCODING *enc, const char *attStr,
+     parser->m_idAttIndex = -1;
+ 
+   /* do attribute defaulting */
+-  for (size_t i = 0; i < nDefaultAtts; i++) {
+-    const DEFAULT_ATTRIBUTE *da = elementType->defaultAtts + i;
+-    if (! (da->id->name)[-1] && da->value) {
++  for (size_t i = 0; i < elementType->nValueDefaultIndex; i++) {
++    const DEFAULT_ATTRIBUTE *da
++        = elementType->defaultAtts + elementType->valueDefaultIndex[i];
++    if (! (da->id->name)[-1]) {
+       if (da->id->prefix) {
+         if (da->id->xmlns) {
+           enum XML_Error result = addBinding(parser, da->id->prefix, da->id,
+@@ -8244,12 +8250,21 @@ defineAttribute(ELEMENT_TYPE *type, ATTRIBUTE_ID *attId, bool isCdata,
+       return 0;
+     }
+ 
++    /* Grow the index list first: if the second allocation fails, the
++     * element type is left with its previous, still consistent capacity
++     * and defineAttribute() can be retried by the next declaration. */
++    size_t *const tempIndex
++        = REALLOC(parser, type->valueDefaultIndex, (count * sizeof(size_t)));
++    if (tempIndex == NULL)
++      return 0;
++    type->valueDefaultIndex = tempIndex;
++
+     DEFAULT_ATTRIBUTE *const temp = REALLOC(
+         parser, type->defaultAtts, (count * sizeof(DEFAULT_ATTRIBUTE)));
+     if (temp == NULL)
+       return 0;
+-    type->allocDefaultAtts = count;
+     type->defaultAtts = temp;
++    type->allocDefaultAtts = count;
+   }
+   att = type->defaultAtts + type->nDefaultAtts;
+   att->id = attId;
+@@ -8276,6 +8291,8 @@ defineAttribute(ELEMENT_TYPE *type, ATTRIBUTE_ID *attId, bool isCdata,
+     nameAndDefaultAttribute->initialized = true;
+   }
+ 
++  if (value)
++    type->valueDefaultIndex[type->nValueDefaultIndex++] = type->nDefaultAtts;
+   type->nDefaultAtts += 1;
+   return 1;
+ }
+@@ -8591,6 +8608,7 @@ dtdReset(DTD *p, XML_Parser parser) {
+       break;
+     hashTableDestroy(&(e->defaultAttForName));
+     FREE(parser, e->defaultAtts);
++    FREE(parser, e->valueDefaultIndex);
+   }
+   hashTableClear(&(p->generalEntities));
+ #ifdef XML_DTD
+@@ -8633,6 +8651,7 @@ dtdDestroy(DTD *p, XML_Bool isDocEntity, XML_Parser parser) {
+       break;
+     hashTableDestroy(&(e->defaultAttForName));
+     FREE(parser, e->defaultAtts);
++    FREE(parser, e->valueDefaultIndex);
+   }
+   hashTableDestroy(&(p->generalEntities));
+ #ifdef XML_DTD
+@@ -8732,9 +8751,16 @@ dtdCopy(XML_Parser oldParser, DTD *newDtd, const DTD *oldDtd,
+       if (oldE->nDefaultAtts > SIZE_MAX / sizeof(DEFAULT_ATTRIBUTE)) {
+         return 0;
+       }
++      newE->valueDefaultIndex
++          = MALLOC(parser, oldE->nDefaultAtts * sizeof(size_t));
++      if (! newE->valueDefaultIndex) {
++        return 0;
++      }
+       newE->defaultAtts
+           = MALLOC(parser, oldE->nDefaultAtts * sizeof(DEFAULT_ATTRIBUTE));
+       if (! newE->defaultAtts) {
++        FREE(parser, newE->valueDefaultIndex);
++        newE->valueDefaultIndex = NULL;
+         return 0;
+       }
+     }
+@@ -8742,6 +8768,10 @@ dtdCopy(XML_Parser oldParser, DTD *newDtd, const DTD *oldDtd,
+       newE->idAtt = (ATTRIBUTE_ID *)lookup(oldParser, &(newDtd->attributeIds),
+                                            oldE->idAtt->name, 0);
+     newE->allocDefaultAtts = newE->nDefaultAtts = oldE->nDefaultAtts;
++    newE->nValueDefaultIndex = oldE->nValueDefaultIndex;
++    if (oldE->nValueDefaultIndex)
++      memcpy(newE->valueDefaultIndex, oldE->valueDefaultIndex,
++             oldE->nValueDefaultIndex * sizeof(size_t));
+     if (oldE->prefix)
+       newE->prefix = (PREFIX *)lookup(oldParser, &(newDtd->prefixes),
+                                       oldE->prefix->name, 0);
diff --git a/meta/recipes-core/expat/expat/CVE-2026-141595-02.patch b/meta/recipes-core/expat/expat/CVE-2026-141595-02.patch
new file mode 100644
index 0000000000..db0fb2d4fb
--- /dev/null
+++ b/meta/recipes-core/expat/expat/CVE-2026-141595-02.patch
@@ -0,0 +1,169 @@
+From 23760b9218308a6e69fe9eab3ab64b2fa838ef34 Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Nurullah=20=C3=96zatak?= <ozataknurullah@gmail.com>
+Date: Tue, 1 Dec 2026 16:13:38 +0300
+Subject: [PATCH] tests: cover implied default attributes added without a value
+
+CVE: CVE-2026-141595
+Upstream-Status: Backport [https://github.com/libexpat/libexpat/commit/9f447ecd39a35f0255b571af82bd298feea072d7]
+Signed-off-by: Tim Orling <tim.orling@konsulko.com>
+---
+ tests/basic_tests.c | 139 ++++++++++++++++++++++++++++++++++++++++++++
+ 1 file changed, 139 insertions(+)
+
+diff --git a/tests/basic_tests.c b/tests/basic_tests.c
+index 7d508340..6601cee1 100644
+--- a/tests/basic_tests.c
++++ b/tests/basic_tests.c
+@@ -3345,6 +3345,140 @@ START_TEST(test_default_attr_index_after_dtd_copy) {
+ }
+ END_TEST
+ 
++static void XMLCALL
++record_attributes_handler(void *userData, const XML_Char *name,
++                          const XML_Char **atts) {
++  CharData *const storage = userData;
++  UNUSED_P(name);
++
++  for (size_t i = 0; atts[i] != NULL; i += 2) {
++    CharData_AppendXMLChars(storage, atts[i], -1);
++    CharData_AppendXMLChars(storage, XCS("="), 1);
++    CharData_AppendXMLChars(storage, atts[i + 1], -1);
++    CharData_AppendXMLChars(storage, XCS(";"), 1);
++  }
++}
++
++START_TEST(test_implied_attribute_specified) {
++  /* Declarations without a default value (e.g. #IMPLIED) are not reported
++   * by themselves, but must still take part in whitespace normalization and
++   * duplicate detection when the attribute is specified in the document. */
++  const char *const text = "<!DOCTYPE doc [\n"
++                           "  <!ATTLIST doc a CDATA #IMPLIED>\n"
++                           "  <!ATTLIST doc b NMTOKENS #IMPLIED>\n"
++                           "]>\n"
++                           "<doc a=' x  y ' b=' x  y '/>";
++  CharData storage;
++  CharData_Init(&storage);
++  XML_Parser parser = XML_ParserCreate(NULL);
++  assert_true(parser != NULL);
++  XML_SetUserData(parser, &storage);
++  XML_SetStartElementHandler(parser, record_attributes_handler);
++  if (XML_Parse_SINGLE_BYTES(parser, text, (int)strlen(text), XML_TRUE)
++      == XML_STATUS_ERROR)
++    xml_failure(parser);
++  CharData_CheckXMLChars(&storage, XCS("a= x  y ;b=x y;"));
++  XML_ParserFree(parser);
++}
++END_TEST
++
++START_TEST(test_implied_attribute_unspecified) {
++  /* The declaration alone yields no attributes */
++  const char *const bare = "<!DOCTYPE doc [\n"
++                           "  <!ATTLIST doc a CDATA #IMPLIED>\n"
++                           "]>\n"
++                           "<doc/>";
++  CharData storage;
++  CharData_Init(&storage);
++  XML_Parser parser = XML_ParserCreate(NULL);
++  assert_true(parser != NULL);
++  XML_SetUserData(parser, &storage);
++  XML_SetStartElementHandler(parser, record_attributes_handler);
++  if (XML_Parse_SINGLE_BYTES(parser, bare, (int)strlen(bare), XML_TRUE)
++      == XML_STATUS_ERROR)
++    xml_failure(parser);
++  CharData_CheckXMLChars(&storage, XCS(""));
++  XML_ParserFree(parser);
++}
++END_TEST
++
++START_TEST(test_implied_attribute_duplicate) {
++  expect_failure("<!DOCTYPE doc [\n"
++                 "  <!ATTLIST doc a CDATA #IMPLIED>\n"
++                 "]>\n"
++                 "<doc a='1' a='2'/>",
++                 XML_ERROR_DUPLICATE_ATTRIBUTE,
++                 "Duplicate attribute not faulted");
++}
++END_TEST
++
++START_TEST(test_implied_attribute_with_value_default) {
++  /* Valueless declarations before, between and after a declaration with a
++   * default value must not prevent the default from being applied. */
++  const char *const text = "<!DOCTYPE doc [\n"
++                           "  <!ATTLIST doc a CDATA #IMPLIED\n"
++                           "               b CDATA 'dflt'\n"
++                           "               c CDATA #IMPLIED\n"
++                           "               d CDATA 'other'\n"
++                           "               e CDATA #IMPLIED>\n"
++                           "]>\n"
++                           "<doc d='given'/>";
++  CharData storage;
++  CharData_Init(&storage);
++  XML_Parser parser = XML_ParserCreate(NULL);
++  assert_true(parser != NULL);
++  XML_SetUserData(parser, &storage);
++  XML_SetStartElementHandler(parser, record_attributes_handler);
++  if (XML_Parse_SINGLE_BYTES(parser, text, (int)strlen(text), XML_TRUE)
++      == XML_STATUS_ERROR)
++    xml_failure(parser);
++  CharData_CheckXMLChars(&storage, XCS("d=given;b=dflt;"));
++  XML_ParserFree(parser);
++}
++END_TEST
++
++static void XMLCALL
++count_start_element_handler(void *userData, const XML_Char *name,
++                            const XML_Char **atts) {
++  UNUSED_P(name);
++  UNUSED_P(atts);
++  (*(size_t *)userData)++;
++}
++
++START_TEST(test_many_implied_attributes_many_tags) {
++  /* Many valueless declarations on one element type combined with many start
++   * tags of that type used to cost O(declarations * tags). */
++  const unsigned DECLS = 500;
++  const unsigned TAGS = 5000;
++  const size_t capacity = 64 * (DECLS + TAGS);
++  char *const text = malloc(capacity);
++  assert_true(text != NULL);
++  size_t len = 0;
++  size_t tags_seen = 0;
++
++  len += (size_t)snprintf(text + len, capacity - len,
++                          "<!DOCTYPE doc [\n<!ATTLIST e\n");
++  for (unsigned i = 0; i < DECLS; i++)
++    len += (size_t)snprintf(text + len, capacity - len,
++                            "  a%u CDATA #IMPLIED\n", i);
++  len += (size_t)snprintf(text + len, capacity - len,
++                          "  v CDATA 'dflt'>\n]>\n<doc>");
++  for (unsigned i = 0; i < TAGS; i++)
++    len += (size_t)snprintf(text + len, capacity - len, "<e/>");
++  len += (size_t)snprintf(text + len, capacity - len, "</doc>");
++
++  XML_Parser parser = XML_ParserCreate(NULL);
++  assert_true(parser != NULL);
++  XML_SetUserData(parser, &tags_seen);
++  XML_SetStartElementHandler(parser, count_start_element_handler);
++  if (XML_Parse(parser, text, (int)len, XML_TRUE) == XML_STATUS_ERROR)
++    xml_failure(parser);
++  XML_ParserFree(parser);
++  free(text);
++  assert_true(tags_seen == TAGS + 1); // + <doc>
++}
++END_TEST
++
+ /* Test reset works correctly in the middle of processing an internal
+  * entity.  Exercises some obscure code in XML_ParserReset().
+  */
+@@ -7713,6 +7847,11 @@ make_basic_test_case(Suite *s) {
+                  test_duplicate_cdata_attribute_multiple_attlistdecl_3);
+   tcase_add_test(tc_basic, test_duplicate_id_attribute_multiple_attlistdecl);
+   tcase_add_test__if_xml_ge(tc_basic, test_default_attr_index_after_dtd_copy);
++  tcase_add_test(tc_basic, test_implied_attribute_specified);
++  tcase_add_test(tc_basic, test_implied_attribute_unspecified);
++  tcase_add_test(tc_basic, test_implied_attribute_duplicate);
++  tcase_add_test(tc_basic, test_implied_attribute_with_value_default);
++  tcase_add_test(tc_basic, test_many_implied_attributes_many_tags);
+   tcase_add_test__if_xml_ge(tc_basic, test_reset_in_entity);
+   tcase_add_test(tc_basic, test_resume_invalid_parse);
+   tcase_add_test(tc_basic, test_resume_resuspended);
diff --git a/meta/recipes-core/expat/expat/CVE-2026-141596-01.patch b/meta/recipes-core/expat/expat/CVE-2026-141596-01.patch
new file mode 100644
index 0000000000..b0671186e9
--- /dev/null
+++ b/meta/recipes-core/expat/expat/CVE-2026-141596-01.patch
@@ -0,0 +1,25 @@
+From 8fdcdd763eba92cb65bcac878c8ff3cb8268448d Mon Sep 17 00:00:00 2001
+From: Sebastian Pipping <sebastian@pipping.org>
+Date: Mon, 30 Nov 2026 18:36:12 +0100
+Subject: [PATCH] lib: Drop a needless `else` from `doContent`
+
+CVE: CVE-2026-141596
+Upstream-Status: Backport [https://github.com/libexpat/libexpat/commit/e5ba0c5160c7c6a8e6a827bf65add4fd2f97d94a]
+Signed-off-by: Tim Orling <tim.orling@konsulko.com>
+---
+ lib/xmlparse.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/lib/xmlparse.c b/lib/xmlparse.c
+index 336aa7fa..68d1fb4d 100644
+--- a/lib/xmlparse.c
++++ b/lib/xmlparse.c
+@@ -4208,7 +4208,7 @@ doContent(XML_Parser parser, int startTagLevel, const ENCODING *enc,
+           = doCdataSection(parser, enc, &next, end, nextPtr, haveMore, account);
+       if (result != XML_ERROR_NONE)
+         return result;
+-      else if (! next) {
++      if (! next) {
+         parser->m_processor = cdataSectionProcessor;
+         return result;
+       }
diff --git a/meta/recipes-core/expat/expat/CVE-2026-141596-02.patch b/meta/recipes-core/expat/expat/CVE-2026-141596-02.patch
new file mode 100644
index 0000000000..9418408644
--- /dev/null
+++ b/meta/recipes-core/expat/expat/CVE-2026-141596-02.patch
@@ -0,0 +1,27 @@
+From 8c2e5048baffd6335a1e967542d84a1e4e5f4054 Mon Sep 17 00:00:00 2001
+From: Sebastian Pipping <sebastian@pipping.org>
+Date: Mon, 30 Nov 2026 19:34:17 +0100
+Subject: [PATCH] lib: Address clang-tidy concern about potential NULL pointer
+ arithmetic in `internalEntityProcessor`
+
+CVE: CVE-2026-141596
+Upstream-Status: Backport [https://github.com/libexpat/libexpat/commit/71c726791f8970125d0b9ff3b678039242145b5c]
+Signed-off-by: Tim Orling <tim.orling@konsulko.com>
+---
+ lib/xmlparse.c | 3 +++
+ 1 file changed, 3 insertions(+)
+
+diff --git a/lib/xmlparse.c b/lib/xmlparse.c
+index 68d1fb4d..c60563f0 100644
+--- a/lib/xmlparse.c
++++ b/lib/xmlparse.c
+@@ -7457,6 +7457,9 @@ internalEntityProcessor(XML_Parser parser, const char *s, const char *end,
+ 
+     if (result != XML_ERROR_NONE)
+       return result;
++
++    assert(next != NULL);
++
+     // Check if entity is complete, if not, mark down how much of it is
+     // processed
+     if (textEnd != next
diff --git a/meta/recipes-core/expat/expat/CVE-2026-141596-03.patch b/meta/recipes-core/expat/expat/CVE-2026-141596-03.patch
new file mode 100644
index 0000000000..bb3594a48e
--- /dev/null
+++ b/meta/recipes-core/expat/expat/CVE-2026-141596-03.patch
@@ -0,0 +1,79 @@
+From 023deed67b6f859cc39e98ff467b40866fd6e217 Mon Sep 17 00:00:00 2001
+From: Sebastian Pipping <sebastian@pipping.org>
+Date: Mon, 30 Nov 2026 18:31:40 +0100
+Subject: [PATCH] lib: Fix handling of suspension during entity-based CDATA
+ section
+
+Co-authored-by: Luis Arancibia <arancibialuisalejandro@gmail.com>
+
+CVE: CVE-2026-141596
+Upstream-Status: Backport [https://github.com/libexpat/libexpat/commit/c30aaa27adb664881d8bb1175c3dcdafa9559265]
+Signed-off-by: Tim Orling <tim.orling@konsulko.com>
+---
+ lib/entities.h |  1 +
+ lib/xmlparse.c | 26 +++++++++++++++++++++-----
+ 2 files changed, 22 insertions(+), 5 deletions(-)
+
+diff --git a/lib/entities.h b/lib/entities.h
+index 51e3ed5c..00edce39 100644
+--- a/lib/entities.h
++++ b/lib/entities.h
+@@ -54,6 +54,7 @@ typedef struct {
+   /* An entity can be open while being already completely processed (!hasMore).
+     The reason is the delayed closing of entities until their inner
+     entities are processed and closed */
++  bool insideCdata;
+   bool is_param;
+   bool is_internal; /* true if declared in internal subset outside PE */
+ #  if XML_GE == 1
+diff --git a/lib/xmlparse.c b/lib/xmlparse.c
+index c60563f0..59df09ca 100644
+--- a/lib/xmlparse.c
++++ b/lib/xmlparse.c
+@@ -4209,7 +4209,13 @@ doContent(XML_Parser parser, int startTagLevel, const ENCODING *enc,
+       if (result != XML_ERROR_NONE)
+         return result;
+       if (! next) {
+-        parser->m_processor = cdataSectionProcessor;
++        OPEN_INTERNAL_ENTITY *const openEntity = parser->m_openInternalEntities;
++        if (openEntity) {
++          openEntity->entity->insideCdata = true;
++          parser->m_processor = internalEntityProcessor;
++        } else {
++          parser->m_processor = cdataSectionProcessor;
++        }
+         return result;
+       }
+     } break;
+@@ -7450,9 +7456,19 @@ internalEntityProcessor(XML_Parser parser, const char *s, const char *end,
+                         tok, next, &next, XML_FALSE, XML_FALSE,
+                         XML_ACCOUNT_ENTITY_EXPANSION);
+     } else {
+-      result = doContent(parser, openEntity->startTagLevel,
+-                         parser->m_internalEncoding, textStart, textEnd, &next,
+-                         XML_FALSE, XML_ACCOUNT_ENTITY_EXPANSION);
++      if (entity->insideCdata) {
++        const char *start = textStart;
++        result = doCdataSection(parser, parser->m_internalEncoding, &start,
++                                textEnd, &next, XML_FALSE,
++                                XML_ACCOUNT_ENTITY_EXPANSION);
++        if (start) { // i.e. CDATA end reached
++          entity->insideCdata = false;
++          triggerReenter(parser);
++        }
++      } else
++        result = doContent(parser, openEntity->startTagLevel,
++                           parser->m_internalEncoding, textStart, textEnd,
++                           &next, XML_FALSE, XML_ACCOUNT_ENTITY_EXPANSION);
+     }
+ 
+     if (result != XML_ERROR_NONE)
+@@ -7462,7 +7478,7 @@ internalEntityProcessor(XML_Parser parser, const char *s, const char *end,
+ 
+     // Check if entity is complete, if not, mark down how much of it is
+     // processed
+-    if (textEnd != next
++    if ((textEnd != next || entity->insideCdata)
+         && (parser->m_parsingStatus.parsing == XML_SUSPENDED
+             || (parser->m_parsingStatus.parsing == XML_PARSING
+                 && parser->m_reenter))) {
diff --git a/meta/recipes-core/expat/expat_2.11.0.bb b/meta/recipes-core/expat/expat_2.11.0.bb
index 14f6025799..6936684c19 100644
--- a/meta/recipes-core/expat/expat_2.11.0.bb
+++ b/meta/recipes-core/expat/expat_2.11.0.bb
@@ -10,6 +10,15 @@ VERSION_TAG = "${@d.getVar('PV').replace('.', '_')}"
 
 SRC_URI = "${GITHUB_BASE_URI}/download/R_${VERSION_TAG}/expat-${PV}.tar.xz  \
            file://run-ptest \
+           file://CVE-2026-137951.patch \
+           file://CVE-2026-137992.patch \
+           file://CVE-2026-139881-01.patch \
+           file://CVE-2026-139881-02.patch \
+           file://CVE-2026-141595-01.patch \
+           file://CVE-2026-141595-02.patch \
+           file://CVE-2026-141596-01.patch \
+           file://CVE-2026-141596-02.patch \
+           file://CVE-2026-141596-03.patch \
            "
 
 GITHUB_BASE_URI = "https://github.com/libexpat/libexpat/releases/"
-- 
2.47.3

