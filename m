Received: from aer-iport-1.cisco.com (aer-iport-1.cisco.com [173.38.203.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8970.1796722375186493431
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 01:32:55 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@cisco.com header.s=iport01 header.b=BGyko74F;
 spf=pass (domain: cisco.com, ip: 173.38.203.51, mailfrom: dkelaiya@cisco.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=22110; q=dns/txt;
  s=iport01; t=1796722375; x=1797931975;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=GKCxlLn/PEYoq7dF0TyWFPcdgSEQvFq+/UwJAT56VJs=;
  b=BGyko74FbaVyZJIKEjkKvOcmEJfSjpRavqOijpmzF9vNkMWQOZsJjjX0
   32zwMhAEYqsszXbu9yShLLXzDtdP3KTdWCGvEl8b4XhDT6p+ePuIyndZb
   6DeagehWwpHnZu6FJfNJlNvgpp6AMqdDqONmWwYVeQBw6gE5C2j6nC/WY
   Dnbewt6TXGteV6+ICFrRf0ZKKRkCMfFrnf8vu5dQd55mkwKG0SFoFlhX0
   YcKcsIsV4AbV6OLcKlLUitfnCWochs24mQ7IRbAb/R5MGlWZ1MzZ1Ei3D
   lsyMGfZxXtxyYxobZwOVU8/UZK4iUnkJgbtdsxiz/sdK494iZ+c/hURfl
   w==;
X-CSE-ConnectionGUID: yoeU86FDSoyKD3RC484l4Q==
X-CSE-MsgGUID: N0UsBUStQCCtY+Q4mZJKSg==
X-IPAS-Result: =?us-ascii?q?A0BJAgC+zRdr/85K/pBaHgEBCxIMggULgld1YENJA5ZKg?=
 =?us-ascii?q?RadFxSBag8BAQEPRA0EAQGFBY4mAiY0CQ4BAgQDAgMBAQEBAQEBAQEBAQEKA?=
 =?us-ascii?q?QEFAQEBAgEHBYEOE4ZPDZASAQIBHRgBGAEtLAMBAhYBAQFBHQEFIYMCAYJ0A?=
 =?us-ascii?q?xEGuXQbN4IsgQGDKQE/AgJAAVDbMwELFAGBOIVCiCddGAGEficbG4FygRWBO?=
 =?us-ascii?q?4E5doEFgTIqAgGBGA4gAVcJAgaFdgSCDRWBDIFUGAZkCYIVgxmGPhoCgUiDB?=
 =?us-ascii?q?oZtSIEeA1ksAVUTDQoLBwWBaAM1EioVbjIdgSM7F4EHGwYFgRyBHoESgQNbg?=
 =?us-ascii?q?SsmXQEhgQaBdgKCUYIAAgFGQQ4HRVMJJUMSRyQiCBIJARMaLAqBGjU8CSY/F?=
 =?us-ascii?q?QxnCxoFYQgCDQxyORAwHCQvBRcmPBsHgQwnHRsXDgIoBhUhC4ELGgUHaBgNS?=
 =?us-ascii?q?BEsNxUZBD5uB5UbeIE2agcBPBwIAisBByIBAQSBAX0GMwILAQEEGJJ0BwqQF?=
 =?us-ascii?q?YIhgTWfXAoog3uMJY4Ohy0aM4VbpRiZCIs4glOVODRohGuBaDyBWXAVO4JnC?=
 =?us-ascii?q?RY0GQ+OLgsLgXiBaIMqXYI5EMgLJzICBAUyAQEHAgcOAwuBaJAAAiQCgVgBA?=
 =?us-ascii?q?Q?=
IronPort-Data: A9a23:Gr1fk6Bp42uf5xVW/1biw5YqxClBgxIJ4kV8jS/XYbTApD9w1mMCy
 jBLXG2AO/qDZGane4xxYd++9EoP7cLWy982OVdlrnsFo1CmBibm6XV1Cm+qYkt+++WaFBoPA
 /02M4eGcYZsCC+G+39BC5C5xVFkz6aEW7HgP+DNPyF1VGdMRTwo4f5Zs7ZRbrVA357jUmthh
 fuo+5eBYQX9i2YtWo4pw/vrRC1H7ayaVAww5jTSVdgT1HfCmn8cCo4oJK3ZBxPQXolOE+emc
 P3Ixbe/83mx109F5gSNy+uTnuUiG9Y+DCDW4pZkc/HKbitq+kTe5p0G2M80Mi+7vdkmc+dZk
 72hvbToIesg0zaldO41C3G0GAkmVUFKFSOuzXWX6aSuI0P6n3TE0vJjMRFoE6Ej/fdULTp03
 qBIdDRRV0XW7w626OrTpuhEj8k5ac2uN4QFtzQ4kHfSDO0tRtbIRKCiCd1whWtswJoTQbCBO
 4xDMWQHgBfoO3WjPn8bC586lea5j1H0ciZTrxSeoq9fD237klErieCxaYO9ltqiY51ohWyln
 X7/1E/lM1IjaNmt6xm+/Sf57gPItWahMG4IL5W/7vNsjViZy2AfBRFTXlyhrNG9i1WiQJRYM
 0ES9y8koKQ++UDtScPyNzWgqWOAlgYWUsBTHvd85AyTooLF5A+fAC4PSThOYdgOr8o3QTFs2
 EXhoj/yLTViqviRDHma7LrR9W70MikOJmhEbigBJecY3+TeTEgIpkqnZr5e/GSd17UZxRmYL
 +i2kRUD
IronPort-HdrOrdr: A9a23:Avl7HKioD7+N6YKQif8Pu8j8cnBQXuwji2hC6mlwRA09TyVXra
 +TdZMgpHrJYVkqOU3I9ersBEDiewK/yXcK2+ks1N6ZNWGM0ldAR7sN0WKN+VHd8lXFh41g/J
 YlVbRiA9vtClU/p8P77A6kV+sE+rC8gcSVbSO09QYKcemsAJsQiDtENg==
X-Talos-CUID: =?us-ascii?q?9a23=3Ao9VzGWn0lm+44EQ+ZEeGbQGwZaLXOWzawUqAfWG?=
 =?us-ascii?q?UMmF4a5HOc3TMqP9gz/M7zg=3D=3D?=
X-Talos-MUID: =?us-ascii?q?9a23=3AaqSYTw7VV+PX9uDB/fn7xS5XxoxOu5m1In02jaw?=
 =?us-ascii?q?tkNW1dhUsPgW/rw+4F9o=3D?=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,85,1794873600"; 
   d="scan'208";a="65210411"
Received: from aer-l-core-05.cisco.com ([144.254.74.206])
  by aer-iport-1.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 08 Dec 2026 09:32:52 +0000
Received: from sjc-ads-5675.cisco.com (sjc-ads-5675.cisco.com [10.28.88.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by aer-l-core-05.cisco.com (Postfix) with ESMTPS id 46F5B180008E0;
	Tue,  8 Dec 2026 09:32:52 +0000 (GMT)
Received: by sjc-ads-5675.cisco.com (Postfix, from userid 1887444)
	id C710ECC1611; Tue,  8 Dec 2026 01:32:50 -0800 (PST)
From: "Darsh Kelaiya -X (dkelaiya - E INFOCHIPS PRIVATE LIMITED at Cisco)" <dkelaiya@cisco.com>
To: openembedded-core@lists.openembedded.org
Cc: yoann.congal@smile.fr,
	paul@pbarker.dev,
	Darsh Kelaiya <dkelaiya@cisco.com>
Subject: [OE-core][wrynose][PATCH v3 1/3] curl: fix CVE-2026-8926
Date: Tue,  8 Dec 2026 01:32:45 -0800
Message-Id: <20261208093247.906636-1-dkelaiya@cisco.com>
X-Mailer: git-send-email 2.35.6
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Outbound-Client-TLS: ANONYMOUS;sjc-ads-5675.cisco.com [10.28.88.189];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 10.28.88.189, sjc-ads-5675.cisco.com
X-Outbound-Node: aer-l-core-05.cisco.com
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 09:33:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252248
Content-Type: text/plain; charset="utf-8"

From: Darsh Kelaiya <dkelaiya@cisco.com>

Backport the upstream fix [1] for [2] to curl 8.19.0.

Include entry-selection changes and extended test 685 from [4].
Keep password-only entries valid for a user supplied in the URL,
while rejecting passwords tied to a different login. Reset login
matching state when changing entries.

Include upstream follow-up [3] to cover URL users absent from the
netrc file, with regression test 1646.

Select the final login and password at the end of each machine entry.
Extend tests/data/test1304 and tests/unit/unit1304.c for both
credential orders, replaced logins, account values and macros.
Document the retained parser API and test harness separately from
upstream's lexer/scanner rewrite. Preserve generic password-only
entries and the old blank-password API.

Configure a separate static build for the ptest unit runner and
install it under tests/unit. curl disables unit tests for shared
cross builds; this supplies unit1304 without changing production
libcurl's shared-library configuration.

[1] https://github.com/curl/curl/commit/4ae1d7cc2643e4773a136395f12bc02fc6867854
[2] https://curl.se/docs/CVE-2026-8926.html
[3] https://github.com/curl/curl/commit/7ca5f939c8403db7ede21e2ccb805a65d3329ef8
[4] https://github.com/curl/curl/commit/a327a5bdedfad6b486bca4e0a1a4fdac9ab298ca

Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
---
Changes in v3:
- Build libcurlu and the unit runner in a separate static ptest build.
- Install tests/unit/units so test1304 is available to target ptest.
- Reuse the target configure options and site cache for that build.
- Refresh recipe context after the current Wrynose fixes.
---
 .../curl/curl/CVE-2026-8926-dependent.patch   | 139 ++++++++++
 .../curl/curl/CVE-2026-8926_p1.patch          | 257 ++++++++++++++++++
 .../curl/curl/CVE-2026-8926_p2.patch          |  83 ++++++
 meta/recipes-support/curl/curl_8.19.0.bb      |  23 ++
 4 files changed, 502 insertions(+)
 create mode 100644 meta/recipes-support/curl/curl/CVE-2026-8926-dependent.patch
 create mode 100644 meta/recipes-support/curl/curl/CVE-2026-8926_p1.patch
 create mode 100644 meta/recipes-support/curl/curl/CVE-2026-8926_p2.patch

diff --git a/meta/recipes-support/curl/curl/CVE-2026-8926-dependent.patch b/meta/recipes-support/curl/curl/CVE-2026-8926-dependent.patch
new file mode 100644
index 0000000000..f497ce4bdf
--- /dev/null
+++ b/meta/recipes-support/curl/curl/CVE-2026-8926-dependent.patch
@@ -0,0 +1,139 @@
+From a327a5bdedfad6b486bca4e0a1a4fdac9ab298ca Mon Sep 17 00:00:00 2001
+From: Daniel Stenberg <daniel@haxx.se>
+Date: Mon, 9 Mar 2026 08:38:14 +0100
+Subject: [PATCH] netrc: refactor into smaller sub functions
+
+Fixes #20950 - test 685 is extended for this
+Closes #20932
+
+CVE: CVE-2026-8926
+Upstream-Status: Backport [https://github.com/curl/curl/commit/a327a5bdedfad6b486bca4e0a1a4fdac9ab298ca]
+
+Backport Changes:
+- Kept the curl 8.19.0 parser and login/password API instead of
+  extracting netrc_state, token, state, and finalization helpers.
+- Applied the password-presence check, generic-entry selection and
+  entry-state resets in the existing parser, without the helper moves.
+- Omitted netrc_finalize's password-return comment because the CVE
+  fix must reject entries with an explicitly mismatched login.
+
+Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
+---
+ docs/cmdline-opts/netrc.md         | 12 ++++++++++--
+ docs/libcurl/opts/CURLOPT_NETRC.md |  5 +++++
+ lib/netrc.c                        | 17 ++++++++++++++---
+ tests/data/test685                 |  4 +++-
+ 4 files changed, 32 insertions(+), 6 deletions(-)
+
+diff --git a/docs/cmdline-opts/netrc.md b/docs/cmdline-opts/netrc.md
+index 72b5ff9..03a7ed6 100644
+--- a/docs/cmdline-opts/netrc.md
++++ b/docs/cmdline-opts/netrc.md
+@@ -35,10 +35,18 @@ On Windows two filenames in the home directory are checked: *.netrc* and
+ *_netrc*, preferring the former. Older versions on Windows checked for
+ *_netrc* only.
+ 
+-A quick and simple example of how to setup a *.netrc* to allow curl to FTP to
+-the machine host.example.com with username 'myself' and password 'secret'
++A quick and simple example of how to setup a *.netrc* to allow curl to access
++the machine host.example.com with username `myself` and password `secret`
+ could look similar to:
+ 
+     machine host.example.com
+     login myself
+     password secret
++
++curl also supports the `default` keyword. This is the same as machine name
++except that default matches any name. There can be only one `default` token,
++and it must be after all machine tokens.
++
++When providing a username in the URL and a *.netrc* file, curl looks for the
++password for that specific user for the given host if such an entry appears in
++the file before a "generic" `machine` entry without `login` specified.
+diff --git a/docs/libcurl/opts/CURLOPT_NETRC.md b/docs/libcurl/opts/CURLOPT_NETRC.md
+index 65d87cf..1e3dbb1 100644
+--- a/docs/libcurl/opts/CURLOPT_NETRC.md
++++ b/docs/libcurl/opts/CURLOPT_NETRC.md
+@@ -50,6 +50,11 @@ and similar things are not supported).
+ The netrc file provides credentials for a hostname independent of which
+ protocol and port number that are used.
+ 
++When providing a username in the URL and a *.netrc* file, libcurl looks for
++and uses the password for that specific user for the given host if such an
++entry appears in the file before a "generic" `machine` entry without `login`
++specified.
++
+ libcurl does not verify that the file has the correct properties set (as the
+ standard Unix ftp client does). It should only be readable by user.
+ 
+diff --git a/lib/netrc.c b/lib/netrc.c
+index 1073cc5..5eb0c84 100644
+--- a/lib/netrc.c
++++ b/lib/netrc.c
+@@ -289,8 +289,7 @@ static NETRCcode parsenetrc(struct store_netrc *store,
+             retcode = NETRC_OUT_OF_MEMORY; /* allocation failed */
+             goto out;
+           }
+-          if(!specific_login || our_login)
+-            found |= FOUND_PASSWORD;
++          found |= FOUND_PASSWORD;
+           keyword = NONE;
+         }
+         else if(curl_strequal("login", tok))
+@@ -299,13 +298,22 @@ static NETRCcode parsenetrc(struct store_netrc *store,
+           keyword = PASSWORD;
+         else if(curl_strequal("machine", tok)) {
+           /* a new machine here */
+-          if(found & FOUND_PASSWORD) {
++          if(found & FOUND_PASSWORD &&
++             /* a password was provided for this host */
++
++             ((!specific_login || our_login) ||
++              /* either there was no specific login to search for, or this
++                 is the specific one we wanted */
++              (specific_login && !(found & FOUND_LOGIN)))) {
++            /* or we look for a specific login, but that was not specified */
++
+             done = TRUE;
+             break;
+           }
+           state = HOSTFOUND;
+           keyword = NONE;
+           found = 0;
++          our_login = FALSE;
+           Curl_safefree(password);
+           if(!specific_login)
+             Curl_safefree(login);
+@@ -313,6 +321,9 @@ static NETRCcode parsenetrc(struct store_netrc *store,
+         else if(curl_strequal("default", tok)) {
+           state = HOSTVALID;
+           retcode = NETRC_OK; /* we did find our host */
++          keyword = NONE;
++          found = 0;
++          our_login = FALSE;
+           Curl_safefree(password);
+           if(!specific_login)
+             Curl_safefree(login);
+diff --git a/tests/data/test685 b/tests/data/test685
+index a069ff8..5346cd1 100644
+--- a/tests/data/test685
++++ b/tests/data/test685
+@@ -26,13 +26,15 @@ Connection: close
+ http
+ </server>
+ <name>
+-netrc with no login - provided user
++netrc with no login - but provided user in URL
+ </name>
+ <command>
+ --netrc-optional --netrc-file %LOGDIR/netrc%TESTNUMBER http://user@%HOSTIP:%HTTPPORT/
+ </command>
+ <file name="%LOGDIR/netrc%TESTNUMBER" >
++machine %HOSTIP password firstthis login unknown
+ machine %HOSTIP password 5up3r53cr37
++machine %HOSTIP password d1ff3r3nt login anotherone
+ </file>
+ </client>
+ 
+-- 
+2.35.6
diff --git a/meta/recipes-support/curl/curl/CVE-2026-8926_p1.patch b/meta/recipes-support/curl/curl/CVE-2026-8926_p1.patch
new file mode 100644
index 0000000000..4f187cf472
--- /dev/null
+++ b/meta/recipes-support/curl/curl/CVE-2026-8926_p1.patch
@@ -0,0 +1,257 @@
+From 4ae1d7cc2643e4773a136395f12bc02fc6867854 Mon Sep 17 00:00:00 2001
+From: Stefan Eissing <stefan@eissing.org>
+Date: Fri, 15 May 2026 11:45:49 +0200
+Subject: [PATCH] netrc: scanner refactor
+
+Refactor the netrc scanner. Add test case for checking that the last
+matched machine with unmatched login does not return the password as
+success (unit1304).
+
+Closes #21624
+
+CVE: CVE-2026-8926
+Upstream-Status: Backport [https://github.com/curl/curl/commit/4ae1d7cc2643e4773a136395f12bc02fc6867854]
+
+Backport Changes:
+- Kept curl 8.19.0's parsenetrc() state machine and tokenizer;
+  applied the selection rules from upstream netrc_scan_end_entry()
+  without importing the lexer/scanner replacement.
+- Kept Curl_parsenetrc() and its char **loginp / char **passwordp
+  interface. Omitted the netrc.h and url.c API/credential plumbing
+  changes for Curl_netrc_scan() and Curl_creds.
+- Kept the existing file-loading helpers; omitted upstream's grammar
+  documentation, debug tracing and helper reordering.
+- In the old parser, replaced the early login/password return with
+  selection at machine, default, macdef and EOF boundaries. Reject
+  an explicitly mismatched final login; keep password-only entries.
+- Retained the old API's blank-password result for a matching login
+  without a password, rather than importing Curl_creds handling.
+- Consume account values and skip macro-body lines in the retained
+  tokenizer instead of using upstream's literal-token/macro helpers.
+- Adapted tests/unit/unit1304.c to the old API. Kept
+  UNITTEST_BEGIN_SIMPLE and string cleanup instead of upstream's
+  easy-handle setup. Retained the old assertion style and substring/
+  superstring inputs. Updated the three unmatched-login results and
+  ported the final host/unmatched-login regression.
+- Extended the existing tests/data/test1304 fixture, which upstream
+  does not modify, and added unit1304 assertions for both credential
+  orders, replaced logins, account values and macro bodies.
+
+Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
+---
+ lib/netrc.c           | 53 +++++++++++++++++++++++++--------------------------
+ tests/data/test1304   |  8 ++++++++
+ tests/unit/unit1304.c | 52 +++++++++++++++++++++++++++++++++++++++++++++++---
+ 3 files changed, 83 insertions(+), 30 deletions(-)
+
+diff --git a/lib/netrc.c b/lib/netrc.c
+index 5eb0c84..9f97781 100644
+--- a/lib/netrc.c
++++ b/lib/netrc.c
+@@ -53,7 +53,8 @@ enum host_lookup_state {
+ enum found_state {
+   NONE,
+   LOGIN,
+-  PASSWORD
++  PASSWORD,
++  ACCOUNT
+ };
+ 
+ #define FOUND_LOGIN    1
+@@ -148,6 +149,8 @@ static NETRCcode parsenetrc(struct store_netrc *store,
+       if(state == MACDEF) {
+         if((*tok == '\n') || (*tok == '\r'))
+           state = NOTHING; /* end of macro definition */
++        /* Macro contents are not netrc tokens. */
++        break;
+       }
+ 
+       if(!*tok || (*tok == '\n'))
+@@ -292,35 +295,32 @@ static NETRCcode parsenetrc(struct store_netrc *store,
+           found |= FOUND_PASSWORD;
+           keyword = NONE;
+         }
++        else if(keyword == ACCOUNT)
++          keyword = NONE; /* Ignore the account value. */
++        else if(curl_strequal("account", tok))
++          keyword = ACCOUNT;
+         else if(curl_strequal("login", tok))
+           keyword = LOGIN;
+         else if(curl_strequal("password", tok))
+           keyword = PASSWORD;
+-        else if(curl_strequal("machine", tok)) {
+-          /* a new machine here */
+-          if(found & FOUND_PASSWORD &&
+-             /* a password was provided for this host */
+-
+-             ((!specific_login || our_login) ||
+-              /* either there was no specific login to search for, or this
+-                 is the specific one we wanted */
+-              (specific_login && !(found & FOUND_LOGIN)))) {
+-            /* or we look for a specific login, but that was not specified */
+-
++        else if(curl_strequal("machine", tok) ||
++                curl_strequal("default", tok) ||
++                curl_strequal("macdef", tok)) {
++          /* Select credentials only after reading the whole entry. */
++          if((found & FOUND_PASSWORD) &&
++             (!specific_login || our_login ||
++              !(found & FOUND_LOGIN))) {
+             done = TRUE;
+             break;
+           }
+-          state = HOSTFOUND;
+-          keyword = NONE;
+-          found = 0;
+-          our_login = FALSE;
+-          Curl_safefree(password);
+-          if(!specific_login)
+-            Curl_safefree(login);
+-        }
+-        else if(curl_strequal("default", tok)) {
+-          state = HOSTVALID;
+-          retcode = NETRC_OK; /* we did find our host */
++          if(curl_strequal("machine", tok))
++            state = HOSTFOUND;
++          else if(curl_strequal("default", tok)) {
++            state = HOSTVALID;
++            retcode = NETRC_OK;
++          }
++          else
++            state = MACDEF;
+           keyword = NONE;
+           found = 0;
+           our_login = FALSE;
+@@ -328,10 +328,6 @@ static NETRCcode parsenetrc(struct store_netrc *store,
+           if(!specific_login)
+             Curl_safefree(login);
+         }
+-        if((found == (FOUND_PASSWORD | FOUND_LOGIN)) && our_login) {
+-          done = TRUE;
+-          break;
+-        }
+         break;
+       } /* switch (state) */
+       tok = ++tok_end;
+@@ -349,6 +345,9 @@ static NETRCcode parsenetrc(struct store_netrc *store,
+ 
+ out:
+   curlx_dyn_free(&token);
++  if(!retcode && specific_login && !our_login &&
++     ((found & FOUND_LOGIN) || !password))
++    retcode = NETRC_NO_MATCH;
+   if(!retcode) {
+     if(!password && our_login) {
+       /* success without a password, set a blank one */
+diff --git a/tests/data/test1304 b/tests/data/test1304
+index 35f2a54..638a7d8 100644
+--- a/tests/data/test1304
++++ b/tests/data/test1304
+@@ -21,6 +21,14 @@ netrc parsing unit tests
+ </command>
+ <file name="%LOGDIR/netrc%TESTNUMBER">
+ machine example.com login admin password passwd
++machine multi.example.com login alice password p1 login bob password p2
++machine order.example.com login alice password p1 password p2 login bob
++machine account.example.com login bob password p2 account login
++machine macro.example.com login alice password p1
++macdef boot
++login bob password wrong
++
++machine macro.example.com login bob password p2
+ machine curl.example.com login none password none
+ </file>
+ </client>
+diff --git a/tests/unit/unit1304.c b/tests/unit/unit1304.c
+index 231ddd4..5287061 100644
+--- a/tests/unit/unit1304.c
++++ b/tests/unit/unit1304.c
+@@ -37,6 +37,11 @@ static CURLcode test_unit1304(const char *arg)
+ {
+   char *login = NULL;
+   char *password = NULL;
++  size_t i;
++  static const char * const hosts[] = {
++    "multi.example.com", "order.example.com",
++    "account.example.com", "macro.example.com"
++  };
+ 
+   UNITTEST_BEGIN_SIMPLE
+ 
+@@ -59,7 +64,7 @@ static CURLcode test_unit1304(const char *arg)
+   login = curlx_strdup("me");
+   Curl_netrc_init(&store);
+   result = Curl_parsenetrc(&store, "example.com", &login, &password, arg);
+-  fail_unless(result == 0, "Host should have been found");
++  fail_unless(result == 1, "Login should not have been found");
+   abort_unless(password == NULL, "password is not NULL!");
+   Curl_netrc_cleanup(&store);
+   curlx_free(login);
+@@ -82,7 +87,7 @@ static CURLcode test_unit1304(const char *arg)
+   login = curlx_strdup("admi"); /* spellchecker:disable-line */
+   Curl_netrc_init(&store);
+   result = Curl_parsenetrc(&store, "example.com", &login, &password, arg);
+-  fail_unless(result == 0, "Host should have been found");
++  fail_unless(result == 1, "Login should not have been found");
+   abort_unless(password == NULL, "password is not NULL!");
+   Curl_netrc_cleanup(&store);
+   curlx_free(login);
+@@ -94,7 +99,7 @@ static CURLcode test_unit1304(const char *arg)
+   login = curlx_strdup("adminn");
+   Curl_netrc_init(&store);
+   result = Curl_parsenetrc(&store, "example.com", &login, &password, arg);
+-  fail_unless(result == 0, "Host should have been found");
++  fail_unless(result == 1, "Login should not have been found");
+   abort_unless(password == NULL, "password is not NULL!");
+   Curl_netrc_cleanup(&store);
+   curlx_free(login);
+@@ -166,6 +171,47 @@ static CURLcode test_unit1304(const char *arg)
+   fail_unless(strncmp(login, "none", 4) == 0, "login should be 'none'");
+   Curl_netrc_cleanup(&store);
+ 
++  /*
++   * Test for the last host where we do not want to see the password
++   * if the login does not match.
++   */
++  curlx_free(password);
++  password = NULL;
++  curlx_free(login);
++  login = curlx_strdup("hilarious");
++  Curl_netrc_init(&store);
++  result = Curl_parsenetrc(&store, "curl.example.com", &login, &password, arg);
++  fail_unless(result == 1, "Login should not have been found");
++  abort_unless(password == NULL, "password is not NULL!");
++  Curl_netrc_cleanup(&store);
++
++  /* Select final credentials in either order, skipping account values
++     and macro bodies. */
++  for(i = 0; i < CURL_ARRAYSIZE(hosts); i++) {
++    curlx_free(password);
++    password = NULL;
++    curlx_free(login);
++    login = curlx_strdup("bob");
++    Curl_netrc_init(&store);
++    result = Curl_parsenetrc(&store, hosts[i], &login, &password, arg);
++    fail_unless(result == 0, "Login should have been found");
++    abort_unless(password != NULL, "password is NULL!");
++    fail_unless(!strcmp(password, "p2"), "password should be p2");
++    Curl_netrc_cleanup(&store);
++  }
++
++  /* An earlier login must not match after a later one replaces it. */
++  curlx_free(password);
++  password = NULL;
++  curlx_free(login);
++  login = curlx_strdup("alice");
++  Curl_netrc_init(&store);
++  result = Curl_parsenetrc(&store, "multi.example.com",
++                          &login, &password, arg);
++  fail_unless(result == 1, "Login should not have been found");
++  abort_unless(password == NULL, "password is not NULL!");
++  Curl_netrc_cleanup(&store);
++
+   UNITTEST_END(t1304_stop(&password, &login))
+ }
+ 
+-- 
+2.35.6
diff --git a/meta/recipes-support/curl/curl/CVE-2026-8926_p2.patch b/meta/recipes-support/curl/curl/CVE-2026-8926_p2.patch
new file mode 100644
index 0000000000..98f1af7455
--- /dev/null
+++ b/meta/recipes-support/curl/curl/CVE-2026-8926_p2.patch
@@ -0,0 +1,83 @@
+From 7ca5f939c8403db7ede21e2ccb805a65d3329ef8 Mon Sep 17 00:00:00 2001
+From: Daniel Stenberg <daniel@haxx.se>
+Date: Sat, 16 May 2026 00:54:13 +0200
+Subject: [PATCH] test1646: netrc parsing without user match but user in URL
+
+Follow-up to 4ae1d7cc2643e
+
+CVE: CVE-2026-8926
+Upstream-Status: Backport [https://github.com/curl/curl/commit/7ca5f939c8403db7ede21e2ccb805a65d3329ef8]
+
+Backport Changes:
+- Registered test 1646 in the older curl 8.19.0 test-list row.
+
+Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
+---
+ tests/data/Makefile.am |  2 +-
+ tests/data/test1646    | 45 +++++++++++++++++++++++++++++++++++++++++++++
+ 2 files changed, 46 insertions(+), 1 deletion(-)
+
+diff --git a/tests/data/Makefile.am b/tests/data/Makefile.am
+index 13e47a3..ea700cd 100644
+--- a/tests/data/Makefile.am
++++ b/tests/data/Makefile.am
+@@ -218,7 +218,7 @@ test1620 test1621 test1622 test1623 test1624 \
+ \
+ test1630 test1631 test1632 test1633 test1634 test1635 test1636 test1637 \
+ \
+-test1640 test1641 test1642 test1643 test1647 test1648 test1649 \
++test1640 test1641 test1642 test1643 test1646 test1647 test1648 test1649 \
+ \
+ test1650 test1651 test1652 test1653 test1654 test1655 test1656 test1657 \
+ test1658 \
+diff --git a/tests/data/test1646 b/tests/data/test1646
+new file mode 100644
+index 0000000..3df03be
+--- /dev/null
++++ b/tests/data/test1646
+@@ -0,0 +1,45 @@
++<?xml version="1.0" encoding="US-ASCII"?>
++<testcase>
++<info>
++<keywords>
++netrc
++</keywords>
++</info>
++
++<reply>
++<data>
++HTTP/1.1 200 OK
++Content-Length: 6
++
++12345
++</data>
++</reply>
++
++# Client-side
++<client>
++<server>
++http
++</server>
++<name>
++netrc parsing without user match but user in URL
++</name>
++<command>
++--netrc --netrc-file %LOGDIR/netrc%TESTNUMBER http://alice@example.com:%HTTPPORT/%TESTNUMBER --resolve example.com:%HTTPPORT:%HOSTIP
++</command>
++<file name="%LOGDIR/netrc%TESTNUMBER" >
++machine example.com login bob password sekret
++</file>
++</client>
++
++# Verify data after the test has been "shot"
++<verify>
++<protocol crlf="headers">
++GET /%TESTNUMBER HTTP/1.1
++Host: example.com:%HTTPPORT
++Authorization: Basic %b64[alice:]b64%
++User-Agent: curl/%VERSION
++Accept: */*
++
++</protocol>
++</verify>
++</testcase>
diff --git a/meta/recipes-support/curl/curl_8.19.0.bb b/meta/recipes-support/curl/curl_8.19.0.bb
index 734f9c37b6..2934ef0957 100644
--- a/meta/recipes-support/curl/curl_8.19.0.bb
+++ b/meta/recipes-support/curl/curl_8.19.0.bb
@@ -46,6 +46,9 @@ SRC_URI = "https://curl.se/download/${BP}.tar.xz \
            file://CVE-2026-92388-2.patch \
            file://CVE-2026-92389.patch \
            file://CVE-2026-86409.patch \
+           file://CVE-2026-8926-dependent.patch \
+           file://CVE-2026-8926_p1.patch \
+           file://CVE-2026-8926_p2.patch \
            "
 
 SRC_URI:append:class-nativesdk = " \
@@ -152,8 +155,23 @@ do_install:append:class-nativesdk() {
 	install -m 644 ${UNPACKDIR}/environment.d-curl.sh ${D}${SDKPATHNATIVE}/environment-setup.d/curl.sh
 }
 
+PTEST_UNIT_BUILD = "${B}/ptest-unit"
+
+# Shared cross builds disable unit tests. Build their private static
+# library separately, keeping the production libcurl configuration.
+do_configure_ptest_base[prefuncs] += "autotools_sitefiles"
+do_configure_ptest_base[cleandirs] += "${PTEST_UNIT_BUILD}"
+
+do_configure_ptest() {
+	install -d ${PTEST_UNIT_BUILD}
+	cd ${PTEST_UNIT_BUILD}
+	oe_runconf --disable-shared --enable-static
+}
+
 do_compile_ptest() {
 	oe_runmake -C ${B}/tests
+	oe_runmake -C ${PTEST_UNIT_BUILD}/lib libcurlu.la
+	oe_runmake -C ${PTEST_UNIT_BUILD}/tests/unit units
 }
 
 do_install_ptest() {
@@ -166,6 +184,11 @@ do_install_ptest() {
 	done
 	rm -f ${D}${PTEST_PATH}/tests/libtest/libhostname.la
 
+	install -d ${D}${PTEST_PATH}/tests/unit
+	${PTEST_UNIT_BUILD}/libtool --mode=install install -m 0755 \
+		${PTEST_UNIT_BUILD}/tests/unit/units \
+		${D}${PTEST_PATH}/tests/unit/
+
 	install -d ${D}${PTEST_PATH}/tests/server
 	for name in $(makefile-getvar ${B}/tests/server/Makefile noinst_PROGRAMS); do
 		${B}/libtool --mode=install install ${B}/tests/server/$name ${D}${PTEST_PATH}/tests/server
-- 
2.35.6
