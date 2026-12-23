Received: from a27-33.smtp-out.us-west-2.amazonses.com (a27-33.smtp-out.us-west-2.amazonses.com [54.240.27.33])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14233.1798044372229627855
 for <openembedded-core@lists.openembedded.org>;
 Wed, 23 Dec 2026 08:46:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=QsNuxwkG;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=iRNT3/A9;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.33, mailfrom: 010101a2a3cbd91f-c2dce71e-18a1-4a01-ba0a-46debdca4e74-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1798044375;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date;
	bh=M6X4tVfboSt7GKhAU3X8BuEwUY+STK6FjQpQV3rPnm0=;
	b=QsNuxwkG0I6YpBwTSjcVoAIiqCyPrNzvpewKqgWCQvm7tJ4JjvJk0FqXOSOGuhs1
	LYkU9MIPVI3cqaaC9RnVTAAE42bou8dpkZKNqSKtseY76zDSqbYfT9hnj5ULOcBOl3t
	9uFd/AyT9VHE9oFM6rio034KwNVAvyOhESOCx1Kg=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798044375;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date:Feedback-ID;
	bh=M6X4tVfboSt7GKhAU3X8BuEwUY+STK6FjQpQV3rPnm0=;
	b=iRNT3/A9qXBcGzunJT6p9jsfdY9Tl0Yz1JOxB/HjuSTYBwG3NeLvs6zb+X5ZhZMS
	F0HnOKhUZzz5SxopDFDdIWCSBgRTbvHh5Kmb5EZWt3WZQM9uZq9uxq3BUZ/joIWe8VP
	1Dg0VjQimTtmmnjBqAryJR6Ha6C4CL5CgFLpd/Dg=
Content-Type: multipart/mixed; boundary="===============5526247726860047271=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: openembedded-core@lists.openembedded.org
Subject: [AUH] nghttp2: upgrading to 1.72.0 SUCCEEDED
Message-ID: <010101a2a3cbd91f-c2dce71e-18a1-4a01-ba0a-46debdca4e74-000000@us-west-2.amazonses.com>
Date: Wed, 23 Dec 2026 16:46:15 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.23-54.240.27.33
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 16:46:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253631

--===============5526247726860047271==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *nghttp2* to *1.72.0* has Succeeded.

Next steps:
    - apply the patch: git am 0001-nghttp2-upgrade-1.71.0-1.72.0.patch
    - check the changes to upstream patches and summarize them in the commit message,
    - compile an image that contains the package
    - perform some basic sanity tests
    - amend the patch and sign it off: git commit -s --reset-author --amend
    - send it to the appropriate mailing list

Alternatively, if you believe the recipe should not be upgraded at this time,
you can fill RECIPE_NO_UPDATE_REASON in respective recipe file so that
automatic upgrades would no longer be attempted.

Please review the attached files for further information and build/update failures.
Any problem please file a bug at https://bugzilla.yoctoproject.org/enter_bug.cgi?product=Automated%20Update%20Handler

Regards,
The Upgrade Helper

-- >8 --
From 693b654104c1e6d1fe7d6313d0df68eac372a217 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Wed, 23 Dec 2026 16:46:05 +0000
Subject: [PATCH] nghttp2: upgrade 1.71.0 -> 1.72.0

Update manual pages
Bump package and library versions
Update AUTHORS
Bump ngtcp2
Use the latest ngtcp2 and nghttp3 features
Bump ngtcp2 and its dependencies
src: Adopt std::in_range
Mruby update
Remove unnecessary mruby prism files from archive
Add recursive to git submodule command
src: Add another guard for invalid method tokens
Bump mruby to 4.1.1
Bump llhttp to v9.5.0
Update nghttp2_pq
map: Load factor 13/16
build(deps): bump golang.org/x/net from 0.63.0 to 0.65.0
Ignore PRIORITY_UPDATE for the idle streams
Fix window credit loss
build(deps): bump golang.org/x/net from 0.63.0 to 0.65.0
GHA: Use xcode-27
Use the default priority value if u or i is invalid
Ignore host field in the request trailers
Cache HTTP field validation results
App fixes
nghttpx: Return 502 when reset before forwarding request
nghttpx: Erase all TE fields in mruby response_return
nghttpx: Do not use NO_ERROR on backend reset
nghttpx: Fix backend selection with SNI containing ':'
nghttpx: Fix request stall while waiting for request body
nghttpx: Do not reset stream read timer on h2c upgrade
nghttpx: Rate limit all terminal packets
App fixes
nghttpx: Do not extend WorkeProcess termination deadline
nghttpx: Fix case-sensitive backend-connections-per-host
nghttpx: Ignore mruby backend parameter if mruby is disabled
nghttpx: Fix QUIC Retry followed by CONNECTION_CLOSE
nghttpx: Fix h3 stream not extended
App fixes
nghttpx: Do not extend h2 backend TLS handshake timeout
nghttpx: Fail if configuration file is set and not found
nghttpx: Do not forward h1 backend status codes below 100 and unsolicited 101
nghttpx: Fix Content-Length in 2xx to CONNECT truncates tunnel data
nghttp: Check anchor attribute
nghttp: Deal with early response with expect continue dance
h2load: Fix out-of-bounds read when timing script wraps around with -D
h2load: Fix --h1 --rps stalls after reconnecting on Connection: close
nghttpx: Fix hang when send_ready_event fails
nghttpx: Start worker thread after dropping privileges
HTTP status 204 is a valid response to CONNECT method
App fixes
nghttpx: No fallback to CommonName (RFC 9525) and no tail dot stripping
nghttpx: Write access log for requests that do not complete initiate_downstream
nghttpx: Normalize path when selecting backend in proxy mode
nghttpx: Reject the upgrade which lacks upgrade token in Connection field
App fixes
nghttpx: Keep handling existing QUIC packets after conn limit reached
nghttpx: Do not drop the frontend connection on backend stream read timeout
nghttpx: Do not extend TLS handshake timeout on read
src: Lower certificate compression brotli quality
src: Escape the contents received from the remote endpoint
App fixes
nghttpx: Do not set SO_REUSEADDR to QUIC UDP socket
nghttpx: Only lookup server issued DCID for connections
nghttpx: Disallow changing method from or to HEAD in mruby
nghttpx: Rework field limits enforcement
nghttpx: Backend PSK should be applied to backend host only
nghttpx: Fix client certificate issues
nghttpx: Percent-encode the stray %
App fixes
nghttpx: Fix unbounded buffering without backend connection
nghttpx: Call do_write wrapper so that write_void is used
nghttpx: Do not feed event when no input data is available
nghttpx: Use 16KiB buffer for LiveCheck
nghttpx: Fix mruby symbol leak
nghttpx: Fix flow control accounting on mruby response
nghttpx: Limit early data read per event loop
nghttpx, nghttpd: Clear SSL_MODE_AUTO_RETRY flag
nghttpx: Do not rewrite Location on 1xx response
nghttpx: Fix SETTINGS_ENABLE_CONNECT_PROTOCOL handling
nghttpx: Drop backend connection on data before sending headers
nghttpx: Limit the worker event queue for QUIC packets
nghttpx: Send SETTINGS_MAX_HEADER_LIST_SIZE
nghttpx: Do not crumble cookie if it exceeds the header limits
nghttpx: Trim trailing white spaces when crumbling cookies
Apply the local settings on h2c upgrade 101 response
Do not send padding only DATA frame with NGHTTP2_DATA_FLAG_NO_END_STREAM
Do not count stream that is reset as active stream
Make sure that we stop reading once want_read returns 0
Schedule new incremental stream to the back of all stream
build(deps): bump github.com/quic-go/quic-go from 0.65.0 to 0.66.0
build(deps): bump golang.org/x/net from 0.62.0 to 0.63.0
allocator: use size_t for the std::align space argument
examples: Specify rand_callback
Fix pointer arithmetic issues
Fallback to weak seed if rand_callback is missing
Check limits
allocator: use size_t for the std::align space argument
Enforce the local SETTINGS_MAX_HEADER_LIST_SIZE
App fixes
nghttpx: Apply frontend-stream-read-timeout to HTTP/1 frontend
nghttpx: Decode %3A and %40 when normalizing URL path component
nghttpx: Fix wrong PROXY protocol v2 fallback
nghttpx: Honor max_requests in HTTP/3 frontend
nghttpx: Write access log for request that is closed prematurely
nghttpx: Fix memcached ticket key retry back-off
App fixes
nghttpx: Fix QUIC packet forwarding to the old workers
nghttpx: Fix HTTP/2 client preface comparison
nghttpx: Start write timer on

[Changelog truncated as it exceeds 5000 characters;
the full changelog can be found in an attachment to the AUH email]
---
 .../nghttp2/{nghttp2_1.71.0.bb => nghttp2_1.72.0.bb}            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-support/nghttp2/{nghttp2_1.71.0.bb => nghttp2_1.72.0.bb} (84%)

diff --git a/meta/recipes-support/nghttp2/nghttp2_1.71.0.bb b/meta/recipes-support/nghttp2/nghttp2_1.72.0.bb
similarity index 84%
rename from meta/recipes-support/nghttp2/nghttp2_1.71.0.bb
rename to meta/recipes-support/nghttp2/nghttp2_1.72.0.bb
index 214545ab81..8966cd2767 100644
--- a/meta/recipes-support/nghttp2/nghttp2_1.71.0.bb
+++ b/meta/recipes-support/nghttp2/nghttp2_1.72.0.bb
@@ -6,7 +6,7 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=764abdf30b2eadd37ce47dcbce0ea1ec"
 
 SRC_URI = "${GITHUB_BASE_URI}/download/v${PV}/nghttp2-${PV}.tar.xz"
 
-SRC_URI[sha256sum] = "c0f55121d88650e4b9227aec28cebaf664d2417ca60fe70be0f8d38829f52116"
+SRC_URI[sha256sum] = "19c0d906518f5bdd83d15a682380c5feada51af719ba80060d0d8b770ee7ef6e"
 
 inherit cmake manpages python3native github-releases
 
-- 
2.47.1


--===============5526247726860047271==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-nghttp2-upgrade-1.71.0-1.72.0.patch"

RnJvbSA2OTNiNjU0MTA0YzFlNmQxZmU3ZDYzMTNkMGRmNjhlYWMzNzJhMjE3IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFdlZCwgMjMgRGVjIDIwMjYgMTY6NDY6MDUgKzAwMDAKU3ViamVjdDogW1BBVENIXSBu
Z2h0dHAyOiB1cGdyYWRlIDEuNzEuMCAtPiAxLjcyLjAKClVwZGF0ZSBtYW51YWwgcGFnZXMKQnVt
cCBwYWNrYWdlIGFuZCBsaWJyYXJ5IHZlcnNpb25zClVwZGF0ZSBBVVRIT1JTCkJ1bXAgbmd0Y3Ay
ClVzZSB0aGUgbGF0ZXN0IG5ndGNwMiBhbmQgbmdodHRwMyBmZWF0dXJlcwpCdW1wIG5ndGNwMiBh
bmQgaXRzIGRlcGVuZGVuY2llcwpzcmM6IEFkb3B0IHN0ZDo6aW5fcmFuZ2UKTXJ1YnkgdXBkYXRl
ClJlbW92ZSB1bm5lY2Vzc2FyeSBtcnVieSBwcmlzbSBmaWxlcyBmcm9tIGFyY2hpdmUKQWRkIHJl
Y3Vyc2l2ZSB0byBnaXQgc3VibW9kdWxlIGNvbW1hbmQKc3JjOiBBZGQgYW5vdGhlciBndWFyZCBm
b3IgaW52YWxpZCBtZXRob2QgdG9rZW5zCkJ1bXAgbXJ1YnkgdG8gNC4xLjEKQnVtcCBsbGh0dHAg
dG8gdjkuNS4wClVwZGF0ZSBuZ2h0dHAyX3BxCm1hcDogTG9hZCBmYWN0b3IgMTMvMTYKYnVpbGQo
ZGVwcyk6IGJ1bXAgZ29sYW5nLm9yZy94L25ldCBmcm9tIDAuNjMuMCB0byAwLjY1LjAKSWdub3Jl
IFBSSU9SSVRZX1VQREFURSBmb3IgdGhlIGlkbGUgc3RyZWFtcwpGaXggd2luZG93IGNyZWRpdCBs
b3NzCmJ1aWxkKGRlcHMpOiBidW1wIGdvbGFuZy5vcmcveC9uZXQgZnJvbSAwLjYzLjAgdG8gMC42
NS4wCkdIQTogVXNlIHhjb2RlLTI3ClVzZSB0aGUgZGVmYXVsdCBwcmlvcml0eSB2YWx1ZSBpZiB1
IG9yIGkgaXMgaW52YWxpZApJZ25vcmUgaG9zdCBmaWVsZCBpbiB0aGUgcmVxdWVzdCB0cmFpbGVy
cwpDYWNoZSBIVFRQIGZpZWxkIHZhbGlkYXRpb24gcmVzdWx0cwpBcHAgZml4ZXMKbmdodHRweDog
UmV0dXJuIDUwMiB3aGVuIHJlc2V0IGJlZm9yZSBmb3J3YXJkaW5nIHJlcXVlc3QKbmdodHRweDog
RXJhc2UgYWxsIFRFIGZpZWxkcyBpbiBtcnVieSByZXNwb25zZV9yZXR1cm4KbmdodHRweDogRG8g
bm90IHVzZSBOT19FUlJPUiBvbiBiYWNrZW5kIHJlc2V0Cm5naHR0cHg6IEZpeCBiYWNrZW5kIHNl
bGVjdGlvbiB3aXRoIFNOSSBjb250YWluaW5nICc6JwpuZ2h0dHB4OiBGaXggcmVxdWVzdCBzdGFs
bCB3aGlsZSB3YWl0aW5nIGZvciByZXF1ZXN0IGJvZHkKbmdodHRweDogRG8gbm90IHJlc2V0IHN0
cmVhbSByZWFkIHRpbWVyIG9uIGgyYyB1cGdyYWRlCm5naHR0cHg6IFJhdGUgbGltaXQgYWxsIHRl
cm1pbmFsIHBhY2tldHMKQXBwIGZpeGVzCm5naHR0cHg6IERvIG5vdCBleHRlbmQgV29ya2VQcm9j
ZXNzIHRlcm1pbmF0aW9uIGRlYWRsaW5lCm5naHR0cHg6IEZpeCBjYXNlLXNlbnNpdGl2ZSBiYWNr
ZW5kLWNvbm5lY3Rpb25zLXBlci1ob3N0Cm5naHR0cHg6IElnbm9yZSBtcnVieSBiYWNrZW5kIHBh
cmFtZXRlciBpZiBtcnVieSBpcyBkaXNhYmxlZApuZ2h0dHB4OiBGaXggUVVJQyBSZXRyeSBmb2xs
b3dlZCBieSBDT05ORUNUSU9OX0NMT1NFCm5naHR0cHg6IEZpeCBoMyBzdHJlYW0gbm90IGV4dGVu
ZGVkCkFwcCBmaXhlcwpuZ2h0dHB4OiBEbyBub3QgZXh0ZW5kIGgyIGJhY2tlbmQgVExTIGhhbmRz
aGFrZSB0aW1lb3V0Cm5naHR0cHg6IEZhaWwgaWYgY29uZmlndXJhdGlvbiBmaWxlIGlzIHNldCBh
bmQgbm90IGZvdW5kCm5naHR0cHg6IERvIG5vdCBmb3J3YXJkIGgxIGJhY2tlbmQgc3RhdHVzIGNv
ZGVzIGJlbG93IDEwMCBhbmQgdW5zb2xpY2l0ZWQgMTAxCm5naHR0cHg6IEZpeCBDb250ZW50LUxl
bmd0aCBpbiAyeHggdG8gQ09OTkVDVCB0cnVuY2F0ZXMgdHVubmVsIGRhdGEKbmdodHRwOiBDaGVj
ayBhbmNob3IgYXR0cmlidXRlCm5naHR0cDogRGVhbCB3aXRoIGVhcmx5IHJlc3BvbnNlIHdpdGgg
ZXhwZWN0IGNvbnRpbnVlIGRhbmNlCmgybG9hZDogRml4IG91dC1vZi1ib3VuZHMgcmVhZCB3aGVu
IHRpbWluZyBzY3JpcHQgd3JhcHMgYXJvdW5kIHdpdGggLUQKaDJsb2FkOiBGaXggLS1oMSAtLXJw
cyBzdGFsbHMgYWZ0ZXIgcmVjb25uZWN0aW5nIG9uIENvbm5lY3Rpb246IGNsb3NlCm5naHR0cHg6
IEZpeCBoYW5nIHdoZW4gc2VuZF9yZWFkeV9ldmVudCBmYWlscwpuZ2h0dHB4OiBTdGFydCB3b3Jr
ZXIgdGhyZWFkIGFmdGVyIGRyb3BwaW5nIHByaXZpbGVnZXMKSFRUUCBzdGF0dXMgMjA0IGlzIGEg
dmFsaWQgcmVzcG9uc2UgdG8gQ09OTkVDVCBtZXRob2QKQXBwIGZpeGVzCm5naHR0cHg6IE5vIGZh
bGxiYWNrIHRvIENvbW1vbk5hbWUgKFJGQyA5NTI1KSBhbmQgbm8gdGFpbCBkb3Qgc3RyaXBwaW5n
Cm5naHR0cHg6IFdyaXRlIGFjY2VzcyBsb2cgZm9yIHJlcXVlc3RzIHRoYXQgZG8gbm90IGNvbXBs
ZXRlIGluaXRpYXRlX2Rvd25zdHJlYW0KbmdodHRweDogTm9ybWFsaXplIHBhdGggd2hlbiBzZWxl
Y3RpbmcgYmFja2VuZCBpbiBwcm94eSBtb2RlCm5naHR0cHg6IFJlamVjdCB0aGUgdXBncmFkZSB3
aGljaCBsYWNrcyB1cGdyYWRlIHRva2VuIGluIENvbm5lY3Rpb24gZmllbGQKQXBwIGZpeGVzCm5n
aHR0cHg6IEtlZXAgaGFuZGxpbmcgZXhpc3RpbmcgUVVJQyBwYWNrZXRzIGFmdGVyIGNvbm4gbGlt
aXQgcmVhY2hlZApuZ2h0dHB4OiBEbyBub3QgZHJvcCB0aGUgZnJvbnRlbmQgY29ubmVjdGlvbiBv
biBiYWNrZW5kIHN0cmVhbSByZWFkIHRpbWVvdXQKbmdodHRweDogRG8gbm90IGV4dGVuZCBUTFMg
aGFuZHNoYWtlIHRpbWVvdXQgb24gcmVhZApzcmM6IExvd2VyIGNlcnRpZmljYXRlIGNvbXByZXNz
aW9uIGJyb3RsaSBxdWFsaXR5CnNyYzogRXNjYXBlIHRoZSBjb250ZW50cyByZWNlaXZlZCBmcm9t
IHRoZSByZW1vdGUgZW5kcG9pbnQKQXBwIGZpeGVzCm5naHR0cHg6IERvIG5vdCBzZXQgU09fUkVV
U0VBRERSIHRvIFFVSUMgVURQIHNvY2tldApuZ2h0dHB4OiBPbmx5IGxvb2t1cCBzZXJ2ZXIgaXNz
dWVkIERDSUQgZm9yIGNvbm5lY3Rpb25zCm5naHR0cHg6IERpc2FsbG93IGNoYW5naW5nIG1ldGhv
ZCBmcm9tIG9yIHRvIEhFQUQgaW4gbXJ1YnkKbmdodHRweDogUmV3b3JrIGZpZWxkIGxpbWl0cyBl
bmZvcmNlbWVudApuZ2h0dHB4OiBCYWNrZW5kIFBTSyBzaG91bGQgYmUgYXBwbGllZCB0byBiYWNr
ZW5kIGhvc3Qgb25seQpuZ2h0dHB4OiBGaXggY2xpZW50IGNlcnRpZmljYXRlIGlzc3VlcwpuZ2h0
dHB4OiBQZXJjZW50LWVuY29kZSB0aGUgc3RyYXkgJQpBcHAgZml4ZXMKbmdodHRweDogRml4IHVu
Ym91bmRlZCBidWZmZXJpbmcgd2l0aG91dCBiYWNrZW5kIGNvbm5lY3Rpb24KbmdodHRweDogQ2Fs
bCBkb193cml0ZSB3cmFwcGVyIHNvIHRoYXQgd3JpdGVfdm9pZCBpcyB1c2VkCm5naHR0cHg6IERv
IG5vdCBmZWVkIGV2ZW50IHdoZW4gbm8gaW5wdXQgZGF0YSBpcyBhdmFpbGFibGUKbmdodHRweDog
VXNlIDE2S2lCIGJ1ZmZlciBmb3IgTGl2ZUNoZWNrCm5naHR0cHg6IEZpeCBtcnVieSBzeW1ib2wg
bGVhawpuZ2h0dHB4OiBGaXggZmxvdyBjb250cm9sIGFjY291bnRpbmcgb24gbXJ1YnkgcmVzcG9u
c2UKbmdodHRweDogTGltaXQgZWFybHkgZGF0YSByZWFkIHBlciBldmVudCBsb29wCm5naHR0cHgs
IG5naHR0cGQ6IENsZWFyIFNTTF9NT0RFX0FVVE9fUkVUUlkgZmxhZwpuZ2h0dHB4OiBEbyBub3Qg
cmV3cml0ZSBMb2NhdGlvbiBvbiAxeHggcmVzcG9uc2UKbmdodHRweDogRml4IFNFVFRJTkdTX0VO
QUJMRV9DT05ORUNUX1BST1RPQ09MIGhhbmRsaW5nCm5naHR0cHg6IERyb3AgYmFja2VuZCBjb25u
ZWN0aW9uIG9uIGRhdGEgYmVmb3JlIHNlbmRpbmcgaGVhZGVycwpuZ2h0dHB4OiBMaW1pdCB0aGUg
d29ya2VyIGV2ZW50IHF1ZXVlIGZvciBRVUlDIHBhY2tldHMKbmdodHRweDogU2VuZCBTRVRUSU5H
U19NQVhfSEVBREVSX0xJU1RfU0laRQpuZ2h0dHB4OiBEbyBub3QgY3J1bWJsZSBjb29raWUgaWYg
aXQgZXhjZWVkcyB0aGUgaGVhZGVyIGxpbWl0cwpuZ2h0dHB4OiBUcmltIHRyYWlsaW5nIHdoaXRl
IHNwYWNlcyB3aGVuIGNydW1ibGluZyBjb29raWVzCkFwcGx5IHRoZSBsb2NhbCBzZXR0aW5ncyBv
biBoMmMgdXBncmFkZSAxMDEgcmVzcG9uc2UKRG8gbm90IHNlbmQgcGFkZGluZyBvbmx5IERBVEEg
ZnJhbWUgd2l0aCBOR0hUVFAyX0RBVEFfRkxBR19OT19FTkRfU1RSRUFNCkRvIG5vdCBjb3VudCBz
dHJlYW0gdGhhdCBpcyByZXNldCBhcyBhY3RpdmUgc3RyZWFtCk1ha2Ugc3VyZSB0aGF0IHdlIHN0
b3AgcmVhZGluZyBvbmNlIHdhbnRfcmVhZCByZXR1cm5zIDAKU2NoZWR1bGUgbmV3IGluY3JlbWVu
dGFsIHN0cmVhbSB0byB0aGUgYmFjayBvZiBhbGwgc3RyZWFtCmJ1aWxkKGRlcHMpOiBidW1wIGdp
dGh1Yi5jb20vcXVpYy1nby9xdWljLWdvIGZyb20gMC42NS4wIHRvIDAuNjYuMApidWlsZChkZXBz
KTogYnVtcCBnb2xhbmcub3JnL3gvbmV0IGZyb20gMC42Mi4wIHRvIDAuNjMuMAphbGxvY2F0b3I6
IHVzZSBzaXplX3QgZm9yIHRoZSBzdGQ6OmFsaWduIHNwYWNlIGFyZ3VtZW50CmV4YW1wbGVzOiBT
cGVjaWZ5IHJhbmRfY2FsbGJhY2sKRml4IHBvaW50ZXIgYXJpdGhtZXRpYyBpc3N1ZXMKRmFsbGJh
Y2sgdG8gd2VhayBzZWVkIGlmIHJhbmRfY2FsbGJhY2sgaXMgbWlzc2luZwpDaGVjayBsaW1pdHMK
YWxsb2NhdG9yOiB1c2Ugc2l6ZV90IGZvciB0aGUgc3RkOjphbGlnbiBzcGFjZSBhcmd1bWVudApF
bmZvcmNlIHRoZSBsb2NhbCBTRVRUSU5HU19NQVhfSEVBREVSX0xJU1RfU0laRQpBcHAgZml4ZXMK
bmdodHRweDogQXBwbHkgZnJvbnRlbmQtc3RyZWFtLXJlYWQtdGltZW91dCB0byBIVFRQLzEgZnJv
bnRlbmQKbmdodHRweDogRGVjb2RlICUzQSBhbmQgJTQwIHdoZW4gbm9ybWFsaXppbmcgVVJMIHBh
dGggY29tcG9uZW50Cm5naHR0cHg6IEZpeCB3cm9uZyBQUk9YWSBwcm90b2NvbCB2MiBmYWxsYmFj
awpuZ2h0dHB4OiBIb25vciBtYXhfcmVxdWVzdHMgaW4gSFRUUC8zIGZyb250ZW5kCm5naHR0cHg6
IFdyaXRlIGFjY2VzcyBsb2cgZm9yIHJlcXVlc3QgdGhhdCBpcyBjbG9zZWQgcHJlbWF0dXJlbHkK
bmdodHRweDogRml4IG1lbWNhY2hlZCB0aWNrZXQga2V5IHJldHJ5IGJhY2stb2ZmCkFwcCBmaXhl
cwpuZ2h0dHB4OiBGaXggUVVJQyBwYWNrZXQgZm9yd2FyZGluZyB0byB0aGUgb2xkIHdvcmtlcnMK
bmdodHRweDogRml4IEhUVFAvMiBjbGllbnQgcHJlZmFjZSBjb21wYXJpc29uCm5naHR0cHg6IFN0
YXJ0IHdyaXRlIHRpbWVyIG9uCgpbQ2hhbmdlbG9nIHRydW5jYXRlZCBhcyBpdCBleGNlZWRzIDUw
MDAgY2hhcmFjdGVyczsKdGhlIGZ1bGwgY2hhbmdlbG9nIGNhbiBiZSBmb3VuZCBpbiBhbiBhdHRh
Y2htZW50IHRvIHRoZSBBVUggZW1haWxdCi0tLQogLi4uL25naHR0cDIve25naHR0cDJfMS43MS4w
LmJiID0+IG5naHR0cDJfMS43Mi4wLmJifSAgICAgICAgICAgIHwgMiArLQogMSBmaWxlIGNoYW5n
ZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pCiByZW5hbWUgbWV0YS9yZWNpcGVzLXN1
cHBvcnQvbmdodHRwMi97bmdodHRwMl8xLjcxLjAuYmIgPT4gbmdodHRwMl8xLjcyLjAuYmJ9ICg4
NCUpCgpkaWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLXN1cHBvcnQvbmdodHRwMi9uZ2h0dHAyXzEu
NzEuMC5iYiBiL21ldGEvcmVjaXBlcy1zdXBwb3J0L25naHR0cDIvbmdodHRwMl8xLjcyLjAuYmIK
c2ltaWxhcml0eSBpbmRleCA4NCUKcmVuYW1lIGZyb20gbWV0YS9yZWNpcGVzLXN1cHBvcnQvbmdo
dHRwMi9uZ2h0dHAyXzEuNzEuMC5iYgpyZW5hbWUgdG8gbWV0YS9yZWNpcGVzLXN1cHBvcnQvbmdo
dHRwMi9uZ2h0dHAyXzEuNzIuMC5iYgppbmRleCAyMTQ1NDVhYjgxLi44OTY2Y2QyNzY3IDEwMDY0
NAotLS0gYS9tZXRhL3JlY2lwZXMtc3VwcG9ydC9uZ2h0dHAyL25naHR0cDJfMS43MS4wLmJiCisr
KyBiL21ldGEvcmVjaXBlcy1zdXBwb3J0L25naHR0cDIvbmdodHRwMl8xLjcyLjAuYmIKQEAgLTYs
NyArNiw3IEBAIExJQ19GSUxFU19DSEtTVU0gPSAiZmlsZTovL0NPUFlJTkc7bWQ1PTc2NGFiZGYz
MGIyZWFkZDM3Y2U0N2RjYmNlMGVhMWVjIgogCiBTUkNfVVJJID0gIiR7R0lUSFVCX0JBU0VfVVJJ
fS9kb3dubG9hZC92JHtQVn0vbmdodHRwMi0ke1BWfS50YXIueHoiCiAKLVNSQ19VUklbc2hhMjU2
c3VtXSA9ICJjMGY1NTEyMWQ4ODY1MGU0YjkyMjdhZWMyOGNlYmFmNjY0ZDI0MTdjYTYwZmU3MGJl
MGY4ZDM4ODI5ZjUyMTE2IgorU1JDX1VSSVtzaGEyNTZzdW1dID0gIjE5YzBkOTA2NTE4ZjViZGQ4
M2QxNWE2ODIzODBjNWZlYWRhNTFhZjcxOWJhODAwNjBkMGQ4Yjc3MGVlN2VmNmUiCiAKIGluaGVy
aXQgY21ha2UgbWFucGFnZXMgcHl0aG9uM25hdGl2ZSBnaXRodWItcmVsZWFzZXMKIAotLSAKMi40
Ny4xCgo=

--===============5526247726860047271==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="nghttp2-changelog.txt"

Update manual pages
Bump package and library versions
Update AUTHORS
Bump ngtcp2
Use the latest ngtcp2 and nghttp3 features
Bump ngtcp2 and its dependencies
src: Adopt std::in_range
Mruby update
Remove unnecessary mruby prism files from archive
Add recursive to git submodule command
src: Add another guard for invalid method tokens
Bump mruby to 4.1.1
Bump llhttp to v9.5.0
Update nghttp2_pq
map: Load factor 13/16
build(deps): bump golang.org/x/net from 0.63.0 to 0.65.0
Ignore PRIORITY_UPDATE for the idle streams
Fix window credit loss
build(deps): bump golang.org/x/net from 0.63.0 to 0.65.0
GHA: Use xcode-27
Use the default priority value if u or i is invalid
Ignore host field in the request trailers
Cache HTTP field validation results
App fixes
nghttpx: Return 502 when reset before forwarding request
nghttpx: Erase all TE fields in mruby response_return
nghttpx: Do not use NO_ERROR on backend reset
nghttpx: Fix backend selection with SNI containing ':'
nghttpx: Fix request stall while waiting for request body
nghttpx: Do not reset stream read timer on h2c upgrade
nghttpx: Rate limit all terminal packets
App fixes
nghttpx: Do not extend WorkeProcess termination deadline
nghttpx: Fix case-sensitive backend-connections-per-host
nghttpx: Ignore mruby backend parameter if mruby is disabled
nghttpx: Fix QUIC Retry followed by CONNECTION_CLOSE
nghttpx: Fix h3 stream not extended
App fixes
nghttpx: Do not extend h2 backend TLS handshake timeout
nghttpx: Fail if configuration file is set and not found
nghttpx: Do not forward h1 backend status codes below 100 and unsolicited 101
nghttpx: Fix Content-Length in 2xx to CONNECT truncates tunnel data
nghttp: Check anchor attribute
nghttp: Deal with early response with expect continue dance
h2load: Fix out-of-bounds read when timing script wraps around with -D
h2load: Fix --h1 --rps stalls after reconnecting on Connection: close
nghttpx: Fix hang when send_ready_event fails
nghttpx: Start worker thread after dropping privileges
HTTP status 204 is a valid response to CONNECT method
App fixes
nghttpx: No fallback to CommonName (RFC 9525) and no tail dot stripping
nghttpx: Write access log for requests that do not complete initiate_downstream
nghttpx: Normalize path when selecting backend in proxy mode
nghttpx: Reject the upgrade which lacks upgrade token in Connection field
App fixes
nghttpx: Keep handling existing QUIC packets after conn limit reached
nghttpx: Do not drop the frontend connection on backend stream read timeout
nghttpx: Do not extend TLS handshake timeout on read
src: Lower certificate compression brotli quality
src: Escape the contents received from the remote endpoint
App fixes
nghttpx: Do not set SO_REUSEADDR to QUIC UDP socket
nghttpx: Only lookup server issued DCID for connections
nghttpx: Disallow changing method from or to HEAD in mruby
nghttpx: Rework field limits enforcement
nghttpx: Backend PSK should be applied to backend host only
nghttpx: Fix client certificate issues
nghttpx: Percent-encode the stray %
App fixes
nghttpx: Fix unbounded buffering without backend connection
nghttpx: Call do_write wrapper so that write_void is used
nghttpx: Do not feed event when no input data is available
nghttpx: Use 16KiB buffer for LiveCheck
nghttpx: Fix mruby symbol leak
nghttpx: Fix flow control accounting on mruby response
nghttpx: Limit early data read per event loop
nghttpx, nghttpd: Clear SSL_MODE_AUTO_RETRY flag
nghttpx: Do not rewrite Location on 1xx response
nghttpx: Fix SETTINGS_ENABLE_CONNECT_PROTOCOL handling
nghttpx: Drop backend connection on data before sending headers
nghttpx: Limit the worker event queue for QUIC packets
nghttpx: Send SETTINGS_MAX_HEADER_LIST_SIZE
nghttpx: Do not crumble cookie if it exceeds the header limits
nghttpx: Trim trailing white spaces when crumbling cookies
Apply the local settings on h2c upgrade 101 response
Do not send padding only DATA frame with NGHTTP2_DATA_FLAG_NO_END_STREAM
Do not count stream that is reset as active stream
Make sure that we stop reading once want_read returns 0
Schedule new incremental stream to the back of all stream
build(deps): bump github.com/quic-go/quic-go from 0.65.0 to 0.66.0
build(deps): bump golang.org/x/net from 0.62.0 to 0.63.0
allocator: use size_t for the std::align space argument
examples: Specify rand_callback
Fix pointer arithmetic issues
Fallback to weak seed if rand_callback is missing
Check limits
allocator: use size_t for the std::align space argument
Enforce the local SETTINGS_MAX_HEADER_LIST_SIZE
App fixes
nghttpx: Apply frontend-stream-read-timeout to HTTP/1 frontend
nghttpx: Decode %3A and %40 when normalizing URL path component
nghttpx: Fix wrong PROXY protocol v2 fallback
nghttpx: Honor max_requests in HTTP/3 frontend
nghttpx: Write access log for request that is closed prematurely
nghttpx: Fix memcached ticket key retry back-off
App fixes
nghttpx: Fix QUIC packet forwarding to the old workers
nghttpx: Fix HTTP/2 client preface comparison
nghttpx: Start write timer on signal_write
nghttpx: Fix extended CONNECT access log
nghttpx: Fix min write timer with empty data
nghttpx: Reject HTTP/1 request that contains multiple hosts
nghttpx: Disallow just "*" in host pattern
App fixes
nghttpx: Fix alt mode blocked request data
nghttpx: Fix min write rate
nghttpd: Fix fd cache deletion
nghttpd, nghttp: Count trailers to the field limits
App fixes
src: Fix transfer-encoding parser
h2load: Initialize ngtcp2_pkt_info
h2load: Fix request counter bug
bpf: Fix integer overflow
App fixes
nghttpx: Fix validation based on backend address
nghttpx: Close log files after new files are opened
nghttpx: Reject unrecognized upgrade
nghttpx: Fix graceful shutdown in single-thread mode
nghttpx: Fix truncated log termination
nghttpx: Charge extra field buffer against non-final response
App fixes
nghttpx: Dispatch through do_write to avoid loop
nghttpx: Keep matching path if hostport is invalid
nghttpx: Limit the number of backend read per event loop
nghttpx: Make h2c upgrade validation stricter
nghttpx: Check SSL is not nullptr
nghttpx: Keep bad pct encoding as is and then keep decoding the rest
build(deps): bump github.com/quic-go/quic-go from 0.64.1 to 0.65.0
nghttpx: Disallow setting content-length and transfer-encoding in mruby
nghttpx: Fix incorrect mruby env.ctx deletion
nghttpx: Do not allow changing CONNECT method in mruby
nghttpx: Check fields set by mruby script
nghttpx: No CN fallback if SAN is present
nghttpx: Reset stream ID when attaching Http2DownstreamConnection
nghttpx: Fix join_path
nghttpx: Remove wrong assertion in memcached code
nghttpx: Check path for non-http and https URI
App fixes
nghttpx: Make HttpDownstreamConnection not reusable by default
nghttpx: Drop downstream connection when mruby returns response
nghttpx: Fix affinity cookie search
nghttpx: Do not gc running DNS lookup entry
nghttpx: Fix address selection with affinity
nghttpx: Fix upgrade loop break on HTTP downstream connection
nghttpx: Stop forwarding packets to the exited workers
nghttpx: Add missing rst_stream submission
nghttpx: Fix uninitialized variables without body argument
nghttpx: Fix upload data accounting
nghttpx: Stop buffering in alt-mode
nghttpx: Use the correct address to log with DNS enabled
nghttpx: Fix backend connection failure with proxy mode
nghttpx: Drop dconn once response message completes
nghttpx: Use realloc version for authority as well
nghttpx: Reject bad authority
Remove remnants of the removed OCSP stapling
nghttpd: Deal with truncated file
nghttpd: Fix memory leak
src: Use proper type for HeaderIndex
Deliver queued RST_STREAM error code to stream close cb
Do not call on_frame_recv callback for RST_STREAM if stream has closed
Fix incoming data stall
Stop calling header cb after session termination begins
Fix header name check
Fix spurious flow control error
Fix overflow in window computation
Ignore content-length for CONNECT with :protocol
Do not call callback after PUSH_PROMISE stream is closed
Treat error from on_data_chunk other than PAUSE as a fatal error
Fix credit consumption when window size is lowered
Count invalid ALTSVC and ORIGIN frames to glitch counter
Do not increase last_stream_id in GOAWAY
Do not call data recv callback after resetting stream
Count empty DATA in closed stream to glitch counter
Count padding-only DATA as glitch
Fix wrap size
Limit the length of priority field to parse
Make client send data incrementally
Count ignored header to glitch counter
Apply glitch counter against refused HEADERS
Reset HPACK dynamic table when HEADERS or PUSH_PROMISE is cancelled
Verify content-length for non-2xx CONNECT response
Copy mem in constructor as per documentation contract
Keep rate limit enabled until it fires
Skip empty vector
Do not count HEADERS racing RST_STREAM toward glitch
Move cancelled HEADERS to ob_reg to remove it
build(deps): bump golang.org/x/net from 0.61.0 to 0.62.0
Bump package version

--===============5526247726860047271==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/nghttp2/nghttp2: FILELIST: removed "/usr/lib/libnghttp2.so.14.30.0", added "/usr/lib/libnghttp2.so.14.31.0"
Changes to packages/x86-64-v3-poky-linux/nghttp2 (sysroot):
  /usr/lib/libnghttp2.so.14 changed symlink target from libnghttp2.so.14.30.0 to libnghttp2.so.14.31.0
  /usr/lib/libnghttp2.so.14.30.0 moved to /usr/lib/libnghttp2.so.14.31.0

--===============5526247726860047271==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/nghttp2: PKGV changed from 1.71.0 [default] to 1.72.0 [default]
packages/x86-64-v3-poky-linux/nghttp2: SRC_URI changed from "https://github.com/nghttp2/nghttp2/releases//download/v1.71.0/nghttp2-1.71.0.tar.xz" to "https://github.com/nghttp2/nghttp2/releases//download/v1.72.0/nghttp2-1.72.0.tar.xz"
packages/x86-64-v3-poky-linux/nghttp2: PV changed from "1.71.0" to "1.72.0"
packages/x86-64-v3-poky-linux/nghttp2/nghttp2-dbg: PKGV changed from 1.71.0 [default] to 1.72.0 [default]
packages/x86-64-v3-poky-linux/nghttp2/nghttp2-dbg: PV changed from "1.71.0" to "1.72.0"
packages/x86-64-v3-poky-linux/nghttp2/nghttp2-dbg: FILELIST: removed "/usr/lib/.debug/libnghttp2.so.14.30.0", added "/usr/lib/.debug/libnghttp2.so.14.31.0"
packages/x86-64-v3-poky-linux/nghttp2/nghttp2-dbg: PKGSIZE changed from 644168 to 660064 (+2%)
packages/x86-64-v3-poky-linux/nghttp2/nghttp2-dev: PKGV changed from 1.71.0 [default] to 1.72.0 [default]
packages/x86-64-v3-poky-linux/nghttp2/nghttp2-dev: PV changed from "1.71.0" to "1.72.0"
packages/x86-64-v3-poky-linux/nghttp2/nghttp2-dev: PKGSIZE changed from 254636 to 256813 (+1%)
packages/x86-64-v3-poky-linux/nghttp2/nghttp2-doc: PKGV changed from 1.71.0 [default] to 1.72.0 [default]
packages/x86-64-v3-poky-linux/nghttp2/nghttp2-doc: PV changed from "1.71.0" to "1.72.0"
packages/x86-64-v3-poky-linux/nghttp2/nghttp2-doc: PKGSIZE changed from 49388 to 49400 (+0%)
packages/x86-64-v3-poky-linux/nghttp2/nghttp2-locale: PKGV changed from 1.71.0 [default] to 1.72.0 [default]
packages/x86-64-v3-poky-linux/nghttp2/nghttp2-locale: PV changed from "1.71.0" to "1.72.0"
packages/x86-64-v3-poky-linux/nghttp2/nghttp2-src: PKGV changed from 1.71.0 [default] to 1.72.0 [default]
packages/x86-64-v3-poky-linux/nghttp2/nghttp2-src: PV changed from "1.71.0" to "1.72.0"
packages/x86-64-v3-poky-linux/nghttp2/nghttp2-src: FILELIST: directory renamed /usr/src/debug/nghttp2/1.71.0/lib/includes/nghttp2 -> /usr/src/debug/nghttp2/1.72.0/lib/includes/nghttp2, directory renamed /usr/src/debug/nghttp2/1.71.0/lib -> /usr/src/debug/nghttp2/1.72.0/lib
packages/x86-64-v3-poky-linux/nghttp2/nghttp2-src: PKGSIZE changed from 1054646 to 1078234 (+2%)
packages/x86-64-v3-poky-linux/nghttp2/nghttp2-staticdev: PKGV changed from 1.71.0 [default] to 1.72.0 [default]
packages/x86-64-v3-poky-linux/nghttp2/nghttp2-staticdev: PV changed from "1.71.0" to "1.72.0"
packages/x86-64-v3-poky-linux/nghttp2/nghttp2: PKGV changed from 1.71.0 [default] to 1.72.0 [default]
packages/x86-64-v3-poky-linux/nghttp2/nghttp2: PV changed from "1.71.0" to "1.72.0"
packages/x86-64-v3-poky-linux/nghttp2/nghttp2: FILELIST: removed "/usr/lib/libnghttp2.so.14.30.0", added "/usr/lib/libnghttp2.so.14.31.0"
packages/x86-64-v3-poky-linux/nghttp2/nghttp2: PKGSIZE changed from 194653 to 202845 (+4%)
Changes to packages/x86-64-v3-poky-linux/nghttp2 (sysroot):
  /usr/lib/libnghttp2.so.14 changed symlink target from libnghttp2.so.14.30.0 to libnghttp2.so.14.31.0
  /usr/lib/libnghttp2.so.14.30.0 moved to /usr/lib/libnghttp2.so.14.31.0

--===============5526247726860047271==--
