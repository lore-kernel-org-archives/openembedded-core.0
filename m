Received: from a27-191.smtp-out.us-west-2.amazonses.com (a27-191.smtp-out.us-west-2.amazonses.com [54.240.27.191])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3072.1796407252321392808
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:00:52 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=eJ7RgU/d;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=iwJUg1oL;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.191, mailfrom: 010101a24237535b-1f7315e6-8621-45f8-9bdd-c2d7f94a0206-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796407251;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=0j9fVcGR4SN4YFWWQY2BP20YWaTjM40BQ+z2klHDIC8=;
	b=eJ7RgU/djNf1eDdhIIVBA0iS3DadkIN9kxOIBhBoWRN/kdrfbKiYp8UP8yURJx+a
	If0LtNTl9Z+hehAamO/eyGbQFMHfdzDEZdLhGLj8Ajk7QnV4g3bIFrnnWDQdp3Qmkkg
	2qJnIzJTUioYp6JAjELlU+l7L7qD7GMJJphREqfw=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796407251;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=0j9fVcGR4SN4YFWWQY2BP20YWaTjM40BQ+z2klHDIC8=;
	b=iwJUg1oLZV64QBi5G27/WRnUcb4p7hXmwBZb/xGaR+zYBbHUhdDPSPNTR0cr+JNX
	3bfjAKsb3QXLQrVXBgyntIzWpZR4VZULkwKmUILIzQkKP17oqUrrSODo5sIBGahflmI
	i9gTlXK/t1bIX04cYOID6T9vCB6aRC44DzAMhDOs=
Content-Type: multipart/mixed; boundary="===============0959324365669560403=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Denys Dmytriyenko <denis@denix.org>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] xz: upgrading to 5.8.5 SUCCEEDED
Message-ID: <010101a24237535b-1f7315e6-8621-45f8-9bdd-c2d7f94a0206-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 18:00:51 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.191
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 18:00:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252071

--===============0959324365669560403==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *xz* to *5.8.5* has Succeeded.

Next steps:
    - apply the patch: git am 0001-xz-upgrade-5.8.4-5.8.5.patch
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
From a16a0faee3f35252d7193ac17d2dfd19c868a759 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 4 Dec 2026 15:38:04 +0000
Subject: [PATCH] xz: upgrade 5.8.4 -> 5.8.5

5.8.5 (2026-12-03)

    IMPORTANT: This includes security fixes. These and a few other fixes
    have also been committed to the old stable branches (v5.2, v5.4, and
    v5.6) in the xz Git repository. Those fixes are marked below. No new
    5.2.x, 5.4.x, or 5.6.x releases will be made.

        - Fix a data corruption bug in the LZMA2 encoder. The issue was
          found via code analysis; no one has reported actual data
          corruption. Creating a test file to trigger this bug isn't
          straightforward, and at the time of this release, no such
          files are known.

          If the bug is triggered in a debug build, an assertion will
          fail. In non-debug builds, a corrupt file is created. It
          should usually be recoverable if one knows that the corruption
          is due to this bug.

          If the dictionary size is smaller than 64 KiB (uncommon) and
          some extra conditions are met, triggering the bug can result
          in memory reads a few bytes before the beginning of an array.
          In this case, if the encoder doesn't crash, the resulting
          corrupt file won't be recoverable.

          The bug is specific to liblzma; it wasn't inherited from
          LZMA SDK, and XZ for Java has done this detail differently
          from the beginning.

          This is tracked as GHSA-vhhh-g38j-pr8q.
          The bug was reported by Vladimir Kukharenko (GenProof).
          (Also in v5.2, v5.4, and v5.6.)

        - Fix data corruption or deadlock in the x86 BCJ filter when
          the buffer passed to the filter function exceeds 4 GiB and
          contains appropriate input data. Apps, that use smaller
          buffers to process large files, aren't affected. The code
          was revised, and the new code is both simpler and faster.

          This is tracked as GHSA-6237-3fq8-r2hg.
          The bug was reported by Vladimir Kukharenko (GenProof).
          (Also in v5.2, v5.4, and v5.6.)

        - Fix reinitialization bugs in lzma_stream_encoder_mt():

          These are tracked as GHSA-jvh7-x64f-69mg.
          The bugs were reported by Mar.
          (Also in v5.2, v5.4, and v5.6.)

        - lzma_alone_decoder() and lzma_raw_decoder() with
          LZMA_FILTER_LZMA1EXT: Fix detection of an optional LZMA
          end marker. Decoding failed with LZMA_DATA_ERROR if all input
          bytes needed to decode the end marker weren't provided in the
          same lzma_code() call. That is, the failure depended how the
          input file was split into chunks by an application.
          (Also in v5.2, v5.4, and v5.6.)

        - lzma_stream_decoder_mt():

        - Fixes that affect lzma_memusage(), lzma_memlimit_get(), and
          lzma_memlimit_set() when used with specific decoders:

        - lzma_stream_decoder(), lzma_stream_decoder_mt(),
          lzma_alone_decoder(), lzma_auto_decoder(), and
          lzma_lzip_decoder(): On reinitialization, free the old cached
          decoder if its memory usage is higher than the new memory
          usage limit.

        - Set lzma_stream.total_in and .total_out to 0 even if a coder
          initialization fails. This matches the API docs, but it's
          unlikely that anything actually cares about these counters
          after an initialization error.
          (Also in v5.2, v5.4, and v5.6.)

        - lzma_easy_encoder(): If called with an unsupported preset,
          free the previous coder (if any) to avoid a memory leak.
          (Also in v5.2, v5.4, and v5.6.)

        - lzma_easy_encoder_memusage() and lzma_easy_decoder_memusage():
          On error (invalid or unsupported preset), return UINT64_MAX as
          documented instead of UINT32_MAX.
          (Also in v5.2, v5.4, and v5.6.)

        - lzma_get_progress(): Don't crash if no coder is initialized
          in the lzma_stream argument.
          (Also in v5.2, v5.4, and v5.6.)

        - lzma_index_append(): Fix a possible integer overflow if the
          function is called on a concatenated lzma_index (created using
          lzma_index_cat()). It's valid use of the API, but there is no
          known use case where an application might want to do this.
          (Also in v5.2, v5.4, and v5.6.)

        - LZMA/LZMA2 encoder: Silence Valgrind and -fsanitize=memory if
          a preset dictionary is used (a raw encoder only feature).
          A few bytes of uninitialized memory was read, but those bytes
          were eventually ignored, so the code still worked correctly.
          (Also in v5.2, v5.4, and v5.6.)

        - Improve LZMA/LZMA2 encoder speed by prefetching hash table
          entries with __builtin_prefetch(). The benefit depends on
          the computer, input file, and compression settings.

        - Linux: Make lzma_physmem() and lzma_cputhreads() look at
          cgroup v2 memory.max and cpu.max, and use the .max values
          when they are lower than the physical hardware resources.

[Changelog truncated as it exceeds 5000 characters;
the full changelog can be found in an attachment to the AUH email]
---
 meta/recipes-extended/xz/{xz_5.8.4.bb => xz_5.8.5.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-extended/xz/{xz_5.8.4.bb => xz_5.8.5.bb} (97%)

diff --git a/meta/recipes-extended/xz/xz_5.8.4.bb b/meta/recipes-extended/xz/xz_5.8.5.bb
similarity index 97%
rename from meta/recipes-extended/xz/xz_5.8.4.bb
rename to meta/recipes-extended/xz/xz_5.8.5.bb
index cfb0574f0d..ba850eff88 100644
--- a/meta/recipes-extended/xz/xz_5.8.4.bb
+++ b/meta/recipes-extended/xz/xz_5.8.5.bb
@@ -30,7 +30,7 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=d38d562f6112174de93a9677682231b2 \
 SRC_URI = "https://github.com/tukaani-project/xz/releases/download/v${PV}/xz-${PV}.tar.gz \
            file://run-ptest \
            "
-SRC_URI[sha256sum] = "0014c7886930454fe8bd4228665b51af55eeae560ea135c9c4cd33f55b2591d9"
+SRC_URI[sha256sum] = "7393bd41ebac79c9817547f27b599a55db5574978f5902453f5a9e6665fec789"
 UPSTREAM_CHECK_REGEX = "releases/tag/v(?P<pver>\d+(\.\d+)+)"
 UPSTREAM_CHECK_URI = "https://github.com/tukaani-project/xz/releases/"
 
-- 
2.47.1


--===============0959324365669560403==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="0001-xz-upgrade-5.8.4-5.8.5.patch"

RnJvbSBhMTZhMGZhZWUzZjM1MjUyZDcxOTNhYzE3ZDJkZmQxOWM4NjhhNzU5IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgNCBEZWMgMjAyNiAxNTozODowNCArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIHh6
OiB1cGdyYWRlIDUuOC40IC0+IDUuOC41Cgo1LjguNSAoMjAyNi0xMi0wMykKCiAgICBJTVBPUlRB
TlQ6IFRoaXMgaW5jbHVkZXMgc2VjdXJpdHkgZml4ZXMuIFRoZXNlIGFuZCBhIGZldyBvdGhlciBm
aXhlcwogICAgaGF2ZSBhbHNvIGJlZW4gY29tbWl0dGVkIHRvIHRoZSBvbGQgc3RhYmxlIGJyYW5j
aGVzICh2NS4yLCB2NS40LCBhbmQKICAgIHY1LjYpIGluIHRoZSB4eiBHaXQgcmVwb3NpdG9yeS4g
VGhvc2UgZml4ZXMgYXJlIG1hcmtlZCBiZWxvdy4gTm8gbmV3CiAgICA1LjIueCwgNS40LngsIG9y
IDUuNi54IHJlbGVhc2VzIHdpbGwgYmUgbWFkZS4KCiAgICAgICAgLSBGaXggYSBkYXRhIGNvcnJ1
cHRpb24gYnVnIGluIHRoZSBMWk1BMiBlbmNvZGVyLiBUaGUgaXNzdWUgd2FzCiAgICAgICAgICBm
b3VuZCB2aWEgY29kZSBhbmFseXNpczsgbm8gb25lIGhhcyByZXBvcnRlZCBhY3R1YWwgZGF0YQog
ICAgICAgICAgY29ycnVwdGlvbi4gQ3JlYXRpbmcgYSB0ZXN0IGZpbGUgdG8gdHJpZ2dlciB0aGlz
IGJ1ZyBpc24ndAogICAgICAgICAgc3RyYWlnaHRmb3J3YXJkLCBhbmQgYXQgdGhlIHRpbWUgb2Yg
dGhpcyByZWxlYXNlLCBubyBzdWNoCiAgICAgICAgICBmaWxlcyBhcmUga25vd24uCgogICAgICAg
ICAgSWYgdGhlIGJ1ZyBpcyB0cmlnZ2VyZWQgaW4gYSBkZWJ1ZyBidWlsZCwgYW4gYXNzZXJ0aW9u
IHdpbGwKICAgICAgICAgIGZhaWwuIEluIG5vbi1kZWJ1ZyBidWlsZHMsIGEgY29ycnVwdCBmaWxl
IGlzIGNyZWF0ZWQuIEl0CiAgICAgICAgICBzaG91bGQgdXN1YWxseSBiZSByZWNvdmVyYWJsZSBp
ZiBvbmUga25vd3MgdGhhdCB0aGUgY29ycnVwdGlvbgogICAgICAgICAgaXMgZHVlIHRvIHRoaXMg
YnVnLgoKICAgICAgICAgIElmIHRoZSBkaWN0aW9uYXJ5IHNpemUgaXMgc21hbGxlciB0aGFuIDY0
IEtpQiAodW5jb21tb24pIGFuZAogICAgICAgICAgc29tZSBleHRyYSBjb25kaXRpb25zIGFyZSBt
ZXQsIHRyaWdnZXJpbmcgdGhlIGJ1ZyBjYW4gcmVzdWx0CiAgICAgICAgICBpbiBtZW1vcnkgcmVh
ZHMgYSBmZXcgYnl0ZXMgYmVmb3JlIHRoZSBiZWdpbm5pbmcgb2YgYW4gYXJyYXkuCiAgICAgICAg
ICBJbiB0aGlzIGNhc2UsIGlmIHRoZSBlbmNvZGVyIGRvZXNuJ3QgY3Jhc2gsIHRoZSByZXN1bHRp
bmcKICAgICAgICAgIGNvcnJ1cHQgZmlsZSB3b24ndCBiZSByZWNvdmVyYWJsZS4KCiAgICAgICAg
ICBUaGUgYnVnIGlzIHNwZWNpZmljIHRvIGxpYmx6bWE7IGl0IHdhc24ndCBpbmhlcml0ZWQgZnJv
bQogICAgICAgICAgTFpNQSBTREssIGFuZCBYWiBmb3IgSmF2YSBoYXMgZG9uZSB0aGlzIGRldGFp
bCBkaWZmZXJlbnRseQogICAgICAgICAgZnJvbSB0aGUgYmVnaW5uaW5nLgoKICAgICAgICAgIFRo
aXMgaXMgdHJhY2tlZCBhcyBHSFNBLXZoaGgtZzM4ai1wcjhxLgogICAgICAgICAgVGhlIGJ1ZyB3
YXMgcmVwb3J0ZWQgYnkgVmxhZGltaXIgS3VraGFyZW5rbyAoR2VuUHJvb2YpLgogICAgICAgICAg
KEFsc28gaW4gdjUuMiwgdjUuNCwgYW5kIHY1LjYuKQoKICAgICAgICAtIEZpeCBkYXRhIGNvcnJ1
cHRpb24gb3IgZGVhZGxvY2sgaW4gdGhlIHg4NiBCQ0ogZmlsdGVyIHdoZW4KICAgICAgICAgIHRo
ZSBidWZmZXIgcGFzc2VkIHRvIHRoZSBmaWx0ZXIgZnVuY3Rpb24gZXhjZWVkcyA0IEdpQiBhbmQK
ICAgICAgICAgIGNvbnRhaW5zIGFwcHJvcHJpYXRlIGlucHV0IGRhdGEuIEFwcHMsIHRoYXQgdXNl
IHNtYWxsZXIKICAgICAgICAgIGJ1ZmZlcnMgdG8gcHJvY2VzcyBsYXJnZSBmaWxlcywgYXJlbid0
IGFmZmVjdGVkLiBUaGUgY29kZQogICAgICAgICAgd2FzIHJldmlzZWQsIGFuZCB0aGUgbmV3IGNv
ZGUgaXMgYm90aCBzaW1wbGVyIGFuZCBmYXN0ZXIuCgogICAgICAgICAgVGhpcyBpcyB0cmFja2Vk
IGFzIEdIU0EtNjIzNy0zZnE4LXIyaGcuCiAgICAgICAgICBUaGUgYnVnIHdhcyByZXBvcnRlZCBi
eSBWbGFkaW1pciBLdWtoYXJlbmtvIChHZW5Qcm9vZikuCiAgICAgICAgICAoQWxzbyBpbiB2NS4y
LCB2NS40LCBhbmQgdjUuNi4pCgogICAgICAgIC0gRml4IHJlaW5pdGlhbGl6YXRpb24gYnVncyBp
biBsem1hX3N0cmVhbV9lbmNvZGVyX210KCk6CgogICAgICAgICAgVGhlc2UgYXJlIHRyYWNrZWQg
YXMgR0hTQS1qdmg3LXg2NGYtNjltZy4KICAgICAgICAgIFRoZSBidWdzIHdlcmUgcmVwb3J0ZWQg
YnkgTWFyLgogICAgICAgICAgKEFsc28gaW4gdjUuMiwgdjUuNCwgYW5kIHY1LjYuKQoKICAgICAg
ICAtIGx6bWFfYWxvbmVfZGVjb2RlcigpIGFuZCBsem1hX3Jhd19kZWNvZGVyKCkgd2l0aAogICAg
ICAgICAgTFpNQV9GSUxURVJfTFpNQTFFWFQ6IEZpeCBkZXRlY3Rpb24gb2YgYW4gb3B0aW9uYWwg
TFpNQQogICAgICAgICAgZW5kIG1hcmtlci4gRGVjb2RpbmcgZmFpbGVkIHdpdGggTFpNQV9EQVRB
X0VSUk9SIGlmIGFsbCBpbnB1dAogICAgICAgICAgYnl0ZXMgbmVlZGVkIHRvIGRlY29kZSB0aGUg
ZW5kIG1hcmtlciB3ZXJlbid0IHByb3ZpZGVkIGluIHRoZQogICAgICAgICAgc2FtZSBsem1hX2Nv
ZGUoKSBjYWxsLiBUaGF0IGlzLCB0aGUgZmFpbHVyZSBkZXBlbmRlZCBob3cgdGhlCiAgICAgICAg
ICBpbnB1dCBmaWxlIHdhcyBzcGxpdCBpbnRvIGNodW5rcyBieSBhbiBhcHBsaWNhdGlvbi4KICAg
ICAgICAgIChBbHNvIGluIHY1LjIsIHY1LjQsIGFuZCB2NS42LikKCiAgICAgICAgLSBsem1hX3N0
cmVhbV9kZWNvZGVyX210KCk6CgogICAgICAgIC0gRml4ZXMgdGhhdCBhZmZlY3QgbHptYV9tZW11
c2FnZSgpLCBsem1hX21lbWxpbWl0X2dldCgpLCBhbmQKICAgICAgICAgIGx6bWFfbWVtbGltaXRf
c2V0KCkgd2hlbiB1c2VkIHdpdGggc3BlY2lmaWMgZGVjb2RlcnM6CgogICAgICAgIC0gbHptYV9z
dHJlYW1fZGVjb2RlcigpLCBsem1hX3N0cmVhbV9kZWNvZGVyX210KCksCiAgICAgICAgICBsem1h
X2Fsb25lX2RlY29kZXIoKSwgbHptYV9hdXRvX2RlY29kZXIoKSwgYW5kCiAgICAgICAgICBsem1h
X2x6aXBfZGVjb2RlcigpOiBPbiByZWluaXRpYWxpemF0aW9uLCBmcmVlIHRoZSBvbGQgY2FjaGVk
CiAgICAgICAgICBkZWNvZGVyIGlmIGl0cyBtZW1vcnkgdXNhZ2UgaXMgaGlnaGVyIHRoYW4gdGhl
IG5ldyBtZW1vcnkKICAgICAgICAgIHVzYWdlIGxpbWl0LgoKICAgICAgICAtIFNldCBsem1hX3N0
cmVhbS50b3RhbF9pbiBhbmQgLnRvdGFsX291dCB0byAwIGV2ZW4gaWYgYSBjb2RlcgogICAgICAg
ICAgaW5pdGlhbGl6YXRpb24gZmFpbHMuIFRoaXMgbWF0Y2hlcyB0aGUgQVBJIGRvY3MsIGJ1dCBp
dCdzCiAgICAgICAgICB1bmxpa2VseSB0aGF0IGFueXRoaW5nIGFjdHVhbGx5IGNhcmVzIGFib3V0
IHRoZXNlIGNvdW50ZXJzCiAgICAgICAgICBhZnRlciBhbiBpbml0aWFsaXphdGlvbiBlcnJvci4K
ICAgICAgICAgIChBbHNvIGluIHY1LjIsIHY1LjQsIGFuZCB2NS42LikKCiAgICAgICAgLSBsem1h
X2Vhc3lfZW5jb2RlcigpOiBJZiBjYWxsZWQgd2l0aCBhbiB1bnN1cHBvcnRlZCBwcmVzZXQsCiAg
ICAgICAgICBmcmVlIHRoZSBwcmV2aW91cyBjb2RlciAoaWYgYW55KSB0byBhdm9pZCBhIG1lbW9y
eSBsZWFrLgogICAgICAgICAgKEFsc28gaW4gdjUuMiwgdjUuNCwgYW5kIHY1LjYuKQoKICAgICAg
ICAtIGx6bWFfZWFzeV9lbmNvZGVyX21lbXVzYWdlKCkgYW5kIGx6bWFfZWFzeV9kZWNvZGVyX21l
bXVzYWdlKCk6CiAgICAgICAgICBPbiBlcnJvciAoaW52YWxpZCBvciB1bnN1cHBvcnRlZCBwcmVz
ZXQpLCByZXR1cm4gVUlOVDY0X01BWCBhcwogICAgICAgICAgZG9jdW1lbnRlZCBpbnN0ZWFkIG9m
IFVJTlQzMl9NQVguCiAgICAgICAgICAoQWxzbyBpbiB2NS4yLCB2NS40LCBhbmQgdjUuNi4pCgog
ICAgICAgIC0gbHptYV9nZXRfcHJvZ3Jlc3MoKTogRG9uJ3QgY3Jhc2ggaWYgbm8gY29kZXIgaXMg
aW5pdGlhbGl6ZWQKICAgICAgICAgIGluIHRoZSBsem1hX3N0cmVhbSBhcmd1bWVudC4KICAgICAg
ICAgIChBbHNvIGluIHY1LjIsIHY1LjQsIGFuZCB2NS42LikKCiAgICAgICAgLSBsem1hX2luZGV4
X2FwcGVuZCgpOiBGaXggYSBwb3NzaWJsZSBpbnRlZ2VyIG92ZXJmbG93IGlmIHRoZQogICAgICAg
ICAgZnVuY3Rpb24gaXMgY2FsbGVkIG9uIGEgY29uY2F0ZW5hdGVkIGx6bWFfaW5kZXggKGNyZWF0
ZWQgdXNpbmcKICAgICAgICAgIGx6bWFfaW5kZXhfY2F0KCkpLiBJdCdzIHZhbGlkIHVzZSBvZiB0
aGUgQVBJLCBidXQgdGhlcmUgaXMgbm8KICAgICAgICAgIGtub3duIHVzZSBjYXNlIHdoZXJlIGFu
IGFwcGxpY2F0aW9uIG1pZ2h0IHdhbnQgdG8gZG8gdGhpcy4KICAgICAgICAgIChBbHNvIGluIHY1
LjIsIHY1LjQsIGFuZCB2NS42LikKCiAgICAgICAgLSBMWk1BL0xaTUEyIGVuY29kZXI6IFNpbGVu
Y2UgVmFsZ3JpbmQgYW5kIC1mc2FuaXRpemU9bWVtb3J5IGlmCiAgICAgICAgICBhIHByZXNldCBk
aWN0aW9uYXJ5IGlzIHVzZWQgKGEgcmF3IGVuY29kZXIgb25seSBmZWF0dXJlKS4KICAgICAgICAg
IEEgZmV3IGJ5dGVzIG9mIHVuaW5pdGlhbGl6ZWQgbWVtb3J5IHdhcyByZWFkLCBidXQgdGhvc2Ug
Ynl0ZXMKICAgICAgICAgIHdlcmUgZXZlbnR1YWxseSBpZ25vcmVkLCBzbyB0aGUgY29kZSBzdGls
bCB3b3JrZWQgY29ycmVjdGx5LgogICAgICAgICAgKEFsc28gaW4gdjUuMiwgdjUuNCwgYW5kIHY1
LjYuKQoKICAgICAgICAtIEltcHJvdmUgTFpNQS9MWk1BMiBlbmNvZGVyIHNwZWVkIGJ5IHByZWZl
dGNoaW5nIGhhc2ggdGFibGUKICAgICAgICAgIGVudHJpZXMgd2l0aCBfX2J1aWx0aW5fcHJlZmV0
Y2goKS4gVGhlIGJlbmVmaXQgZGVwZW5kcyBvbgogICAgICAgICAgdGhlIGNvbXB1dGVyLCBpbnB1
dCBmaWxlLCBhbmQgY29tcHJlc3Npb24gc2V0dGluZ3MuCgogICAgICAgIC0gTGludXg6IE1ha2Ug
bHptYV9waHlzbWVtKCkgYW5kIGx6bWFfY3B1dGhyZWFkcygpIGxvb2sgYXQKICAgICAgICAgIGNn
cm91cCB2MiBtZW1vcnkubWF4IGFuZCBjcHUubWF4LCBhbmQgdXNlIHRoZSAubWF4IHZhbHVlcwog
ICAgICAgICAgd2hlbiB0aGV5IGFyZSBsb3dlciB0aGFuIHRoZSBwaHlzaWNhbCBoYXJkd2FyZSBy
ZXNvdXJjZXMuCgpbQ2hhbmdlbG9nIHRydW5jYXRlZCBhcyBpdCBleGNlZWRzIDUwMDAgY2hhcmFj
dGVyczsKdGhlIGZ1bGwgY2hhbmdlbG9nIGNhbiBiZSBmb3VuZCBpbiBhbiBhdHRhY2htZW50IHRv
IHRoZSBBVUggZW1haWxdCi0tLQogbWV0YS9yZWNpcGVzLWV4dGVuZGVkL3h6L3t4el81LjguNC5i
YiA9PiB4el81LjguNS5iYn0gfCAyICstCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyks
IDEgZGVsZXRpb24oLSkKIHJlbmFtZSBtZXRhL3JlY2lwZXMtZXh0ZW5kZWQveHove3h6XzUuOC40
LmJiID0+IHh6XzUuOC41LmJifSAoOTclKQoKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1leHRl
bmRlZC94ei94el81LjguNC5iYiBiL21ldGEvcmVjaXBlcy1leHRlbmRlZC94ei94el81LjguNS5i
YgpzaW1pbGFyaXR5IGluZGV4IDk3JQpyZW5hbWUgZnJvbSBtZXRhL3JlY2lwZXMtZXh0ZW5kZWQv
eHoveHpfNS44LjQuYmIKcmVuYW1lIHRvIG1ldGEvcmVjaXBlcy1leHRlbmRlZC94ei94el81Ljgu
NS5iYgppbmRleCBjZmIwNTc0ZjBkLi5iYTg1MGVmZjg4IDEwMDY0NAotLS0gYS9tZXRhL3JlY2lw
ZXMtZXh0ZW5kZWQveHoveHpfNS44LjQuYmIKKysrIGIvbWV0YS9yZWNpcGVzLWV4dGVuZGVkL3h6
L3h6XzUuOC41LmJiCkBAIC0zMCw3ICszMCw3IEBAIExJQ19GSUxFU19DSEtTVU0gPSAiZmlsZTov
L0NPUFlJTkc7bWQ1PWQzOGQ1NjJmNjExMjE3NGRlOTNhOTY3NzY4MjIzMWIyIFwKIFNSQ19VUkkg
PSAiaHR0cHM6Ly9naXRodWIuY29tL3R1a2FhbmktcHJvamVjdC94ei9yZWxlYXNlcy9kb3dubG9h
ZC92JHtQVn0veHotJHtQVn0udGFyLmd6IFwKICAgICAgICAgICAgZmlsZTovL3J1bi1wdGVzdCBc
CiAgICAgICAgICAgICIKLVNSQ19VUklbc2hhMjU2c3VtXSA9ICIwMDE0Yzc4ODY5MzA0NTRmZThi
ZDQyMjg2NjViNTFhZjU1ZWVhZTU2MGVhMTM1YzljNGNkMzNmNTViMjU5MWQ5IgorU1JDX1VSSVtz
aGEyNTZzdW1dID0gIjczOTNiZDQxZWJhYzc5Yzk4MTc1NDdmMjdiNTk5YTU1ZGI1NTc0OTc4ZjU5
MDI0NTNmNWE5ZTY2NjVmZWM3ODkiCiBVUFNUUkVBTV9DSEVDS19SRUdFWCA9ICJyZWxlYXNlcy90
YWcvdig/UDxwdmVyPlxkKyhcLlxkKykrKSIKIFVQU1RSRUFNX0NIRUNLX1VSSSA9ICJodHRwczov
L2dpdGh1Yi5jb20vdHVrYWFuaS1wcm9qZWN0L3h6L3JlbGVhc2VzLyIKIAotLSAKMi40Ny4xCgo=

--===============0959324365669560403==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="xz-changelog.txt"

5.8.5 (2026-12-03)

    IMPORTANT: This includes security fixes. These and a few other fixes
    have also been committed to the old stable branches (v5.2, v5.4, and
    v5.6) in the xz Git repository. Those fixes are marked below. No new
    5.2.x, 5.4.x, or 5.6.x releases will be made.

        - Fix a data corruption bug in the LZMA2 encoder. The issue was
          found via code analysis; no one has reported actual data
          corruption. Creating a test file to trigger this bug isn't
          straightforward, and at the time of this release, no such
          files are known.

          If the bug is triggered in a debug build, an assertion will
          fail. In non-debug builds, a corrupt file is created. It
          should usually be recoverable if one knows that the corruption
          is due to this bug.

          If the dictionary size is smaller than 64 KiB (uncommon) and
          some extra conditions are met, triggering the bug can result
          in memory reads a few bytes before the beginning of an array.
          In this case, if the encoder doesn't crash, the resulting
          corrupt file won't be recoverable.

          The bug is specific to liblzma; it wasn't inherited from
          LZMA SDK, and XZ for Java has done this detail differently
          from the beginning.

          This is tracked as GHSA-vhhh-g38j-pr8q.
          The bug was reported by Vladimir Kukharenko (GenProof).
          (Also in v5.2, v5.4, and v5.6.)

        - Fix data corruption or deadlock in the x86 BCJ filter when
          the buffer passed to the filter function exceeds 4 GiB and
          contains appropriate input data. Apps, that use smaller
          buffers to process large files, aren't affected. The code
          was revised, and the new code is both simpler and faster.

          This is tracked as GHSA-6237-3fq8-r2hg.
          The bug was reported by Vladimir Kukharenko (GenProof).
          (Also in v5.2, v5.4, and v5.6.)

        - Fix reinitialization bugs in lzma_stream_encoder_mt():

          These are tracked as GHSA-jvh7-x64f-69mg.
          The bugs were reported by Mar.
          (Also in v5.2, v5.4, and v5.6.)

        - lzma_alone_decoder() and lzma_raw_decoder() with
          LZMA_FILTER_LZMA1EXT: Fix detection of an optional LZMA
          end marker. Decoding failed with LZMA_DATA_ERROR if all input
          bytes needed to decode the end marker weren't provided in the
          same lzma_code() call. That is, the failure depended how the
          input file was split into chunks by an application.
          (Also in v5.2, v5.4, and v5.6.)

        - lzma_stream_decoder_mt():

        - Fixes that affect lzma_memusage(), lzma_memlimit_get(), and
          lzma_memlimit_set() when used with specific decoders:

        - lzma_stream_decoder(), lzma_stream_decoder_mt(),
          lzma_alone_decoder(), lzma_auto_decoder(), and
          lzma_lzip_decoder(): On reinitialization, free the old cached
          decoder if its memory usage is higher than the new memory
          usage limit.

        - Set lzma_stream.total_in and .total_out to 0 even if a coder
          initialization fails. This matches the API docs, but it's
          unlikely that anything actually cares about these counters
          after an initialization error.
          (Also in v5.2, v5.4, and v5.6.)

        - lzma_easy_encoder(): If called with an unsupported preset,
          free the previous coder (if any) to avoid a memory leak.
          (Also in v5.2, v5.4, and v5.6.)

        - lzma_easy_encoder_memusage() and lzma_easy_decoder_memusage():
          On error (invalid or unsupported preset), return UINT64_MAX as
          documented instead of UINT32_MAX.
          (Also in v5.2, v5.4, and v5.6.)

        - lzma_get_progress(): Don't crash if no coder is initialized
          in the lzma_stream argument.
          (Also in v5.2, v5.4, and v5.6.)

        - lzma_index_append(): Fix a possible integer overflow if the
          function is called on a concatenated lzma_index (created using
          lzma_index_cat()). It's valid use of the API, but there is no
          known use case where an application might want to do this.
          (Also in v5.2, v5.4, and v5.6.)

        - LZMA/LZMA2 encoder: Silence Valgrind and -fsanitize=memory if
          a preset dictionary is used (a raw encoder only feature).
          A few bytes of uninitialized memory was read, but those bytes
          were eventually ignored, so the code still worked correctly.
          (Also in v5.2, v5.4, and v5.6.)

        - Improve LZMA/LZMA2 encoder speed by prefetching hash table
          entries with __builtin_prefetch(). The benefit depends on
          the computer, input file, and compression settings.

        - Linux: Make lzma_physmem() and lzma_cputhreads() look at
          cgroup v2 memory.max and cpu.max, and use the .max values
          when they are lower than the physical hardware resources.
          This makes it much less likely that OOM killer will send
          SIGKILL to xz (or any other app that uses these functions to
          estimate available resources) when running in a container that
          uses these cgroup v2 limits.

          NOTE: In some distros, one might need to update SELinux
          policies for applications that call lzma_physmem() or
          lzma_cputhreads() because now these functions try to read
          files from the /sys/fs/cgroup tree.

        - Fix test_files.sh failure with --disable-xz.
        - Add new test files:

        - Add Chinese (simplified), Chinese (traditional), and Latvian
          man page translations.

        - Add Chinese (simplified) and Latvian message translations.
        - Update Spanish message translations.

          This is tracked as GHSA-5qpq-xqfv-j9pg; a CVE number was
          requested via GitHub on 2026-08-21 but was never assigned.

--===============0959324365669560403==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="bitbake-output-qemuarm_musl.txt"

NOTE: Reconnecting to bitbake server...
Loading cache...done.
Loaded 0 entries from dependency cache.
Parsing recipes...done.
Parsing of 964 .bb files complete (0 cached, 964 parsed). 2021 targets, 65 skipped, 0 masked, 0 errors.
NOTE: Resolving any missing task queue dependencies

Build Configuration:
BB_VERSION           = "2.20.0"
BUILD_SYS            = "x86_64-linux"
NATIVELSBSTRING      = "universal"
TARGET_SYS           = "arm-poky-linux-musleabi"
MACHINE              = "qemuarm"
SDKMACHINE           = "x86_64"
DISTRO               = "poky"
DISTRO_VERSION       = "6.1.99+snapshot-c1533f8e9d7146b209a278d7a905f5097a048585"
TUNE_FEATURES        = "arm vfp cortexa15 neon thumb callconvention-hard"
meta                 = "tmp-auh-upgrades:c1533f8e9d7146b209a278d7a905f5097a048585"
meta-yocto-bsp       
meta-poky            = "master:b7d7bec28cbfd0de0ab3563480d2b625d21db65b"
workspace            = "<unknown>:<unknown>"

Initialising tasks...NOTE: The /proc/pressure files can't be read. Continuing build without monitoring pressure
Sstate summary: Wanted 302 Local 298 Mirrors 0 Missed 4 Current 315 (98% match, 99% complete)
done.
NOTE: Executing Tasks
NOTE: Running setscene task 320 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_package_write_rpm_setscene)
NOTE: Running setscene task 323 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_package_write_deb_setscene)
NOTE: Running setscene task 328 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.5.bb:do_populate_lic_setscene)
NOTE: Running setscene task 329 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_package_write_ipk_setscene)
NOTE: Running setscene task 331 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_package_write_rpm_setscene)
NOTE: Running setscene task 333 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/file/file_5.48.bb:do_package_qa_setscene)
NOTE: Running setscene task 336 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_package_qa_setscene)
NOTE: Running setscene task 339 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/file/file_5.48.bb:do_package_write_rpm_setscene)
NOTE: Running setscene task 342 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_package_write_deb_setscene)
NOTE: Running setscene task 343 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/file/file_5.48.bb:do_package_write_deb_setscene)
NOTE: Running setscene task 344 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.5.bb:do_package_write_rpm_setscene)
NOTE: Running setscene task 348 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.5.bb:do_package_write_deb_setscene)
NOTE: Running setscene task 359 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_package_qa_setscene)
NOTE: Running setscene task 361 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_package_write_ipk_setscene)
NOTE: Running setscene task 365 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.5.bb:do_package_qa_setscene)
NOTE: Running setscene task 366 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.5.bb:do_create_package_spdx_setscene)
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_write_rpm_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_write_deb_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_qa_setscene: Started
NOTE: recipe file-5.48-r0: task do_package_qa_setscene: Started
NOTE: recipe xz-5.8.5-r0: task do_populate_lic_setscene: Started
NOTE: recipe bash-5.3-r0: task do_package_write_ipk_setscene: Started
NOTE: recipe file-5.48-r0: task do_package_write_rpm_setscene: Started
NOTE: recipe bash-5.3-r0: task do_package_write_rpm_setscene: Started
NOTE: recipe file-5.48-r0: task do_package_write_deb_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_write_ipk_setscene: Started
NOTE: recipe bash-5.3-r0: task do_package_write_deb_setscene: Started
NOTE: recipe xz-5.8.5-r0: task do_package_write_deb_setscene: Started
NOTE: recipe xz-5.8.5-r0: task do_package_write_rpm_setscene: Started
NOTE: recipe bash-5.3-r0: task do_package_qa_setscene: Started
NOTE: recipe xz-5.8.5-r0: task do_package_qa_setscene: Started
NOTE: recipe xz-5.8.5-r0: task do_create_package_spdx_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_write_rpm_setscene: Succeeded
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_qa_setscene: Succeeded
NOTE: recipe file-5.48-r0: task do_package_qa_setscene: Succeeded
NOTE: Running setscene task 368 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/file/file_5.48.bb:do_package_write_ipk_setscene)
NOTE: Running setscene task 369 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.5.bb:do_package_write_ipk_setscene)
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_write_deb_setscene: Succeeded
NOTE: recipe xz-5.8.5-r0: task do_populate_lic_setscene: Succeeded
NOTE: recipe bash-5.3-r0: task do_package_qa_setscene: Succeeded
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_write_ipk_setscene: Succeeded
NOTE: recipe file-5.48-r0: task do_package_write_deb_setscene: Succeeded
NOTE: recipe xz-5.8.5-r0: task do_package_qa_setscene: Succeeded
NOTE: Running setscene task 378 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/psmisc/psmisc_23.7.bb:do_packagedata_setscene)
NOTE: recipe file-5.48-r0: task do_package_write_rpm_setscene: Succeeded
NOTE: recipe bash-5.3-r0: task do_package_write_rpm_setscene: Succeeded
NOTE: recipe xz-5.8.5-r0: task do_package_write_deb_setscene: Succeeded
NOTE: recipe xz-5.8.5-r0: task do_package_write_rpm_setscene: Succeeded
NOTE: recipe bash-5.3-r0: task do_package_write_ipk_setscene: Succeeded
NOTE: recipe xz-5.8.5-r0: task do_create_package_spdx_setscene: Succeeded
NOTE: Running setscene task 379 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/file/file_5.48.bb:do_create_spdx_setscene)
NOTE: Running setscene task 380 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_create_spdx_setscene)
NOTE: Running setscene task 381 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_create_spdx_setscene)
NOTE: recipe file-5.48-r0: task do_package_write_ipk_setscene: Started
NOTE: recipe xz-5.8.5-r0: task do_package_write_ipk_setscene: Started
NOTE: recipe psmisc-23.7-r0: task do_packagedata_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_create_spdx_setscene: Started
NOTE: recipe file-5.48-r0: task do_create_spdx_setscene: Started
NOTE: recipe bash-5.3-r0: task do_create_spdx_setscene: Started
NOTE: recipe file-5.48-r0: task do_package_write_ipk_setscene: Succeeded
NOTE: recipe xz-5.8.5-r0: task do_package_write_ipk_setscene: Succeeded
NOTE: recipe ptest-runner-2.5.1-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe file-5.48-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 382 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_create_spdx_setscene)
NOTE: Running setscene task 383 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 386 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow-sysroot_4.6.bb:do_create_spdx_setscene)
NOTE: Running setscene task 387 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 388 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/file/file_5.48.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 389 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/lzip/lzlib_1.16.bb:do_create_spdx_setscene)
NOTE: Running setscene task 390 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/file/file_5.48.bb:do_packagedata_setscene)
NOTE: Running setscene task 391 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_create_spdx_setscene)
NOTE: Running setscene task 392 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_create_spdx_setscene)
NOTE: Running setscene task 393 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.5.bb:do_create_spdx_setscene)
NOTE: recipe bash-5.3-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 396 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_create_spdx_setscene)
NOTE: Running setscene task 397 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_create_recipe_spdx_setscene)
NOTE: recipe shadow-sysroot-4.6-r0: task do_create_spdx_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe lzlib-1.16-r0: task do_create_spdx_setscene: Started
NOTE: recipe shadow-4.20.4-r0: task do_create_spdx_setscene: Started
NOTE: recipe zstd-1.6.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe file-5.48-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe zlib-1.4-r0: task do_create_spdx_setscene: Started
NOTE: recipe psmisc-23.7-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe file-5.48-r0: task do_packagedata_setscene: Started
NOTE: recipe bzip2-1.0.8-r0: task do_create_spdx_setscene: Started
NOTE: recipe xz-5.8.5-r0: task do_create_spdx_setscene: Started
NOTE: recipe ncurses-6.6-r0: task do_create_spdx_setscene: Started
NOTE: recipe bash-5.3-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe shadow-sysroot-4.6-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 401 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_create_spdx_setscene)
NOTE: recipe bash-5.3-r0: task do_package_write_deb_setscene: Succeeded
NOTE: recipe ptest-runner-2.5.1-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 402 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_packagedata_setscene)
NOTE: Running setscene task 403 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/perl/perl_5.44.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 404 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_packagedata_setscene)
NOTE: Running setscene task 405 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_packagedata_setscene)
NOTE: recipe lzlib-1.16-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 406 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/sed/sed_4.10.bb:do_packagedata_setscene)
NOTE: Running setscene task 407 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_packagedata_setscene)
NOTE: recipe zstd-1.6.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe file-5.48-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe shadow-4.20.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe zlib-1.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 408 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/coreutils/coreutils_9.12.bb:do_packagedata_setscene)
NOTE: Running setscene task 409 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 410 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 411 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/lzip/lzlib_1.16.bb:do_create_recipe_spdx_setscene)
NOTE: recipe bzip2-1.0.8-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 412 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_create_recipe_spdx_setscene)
NOTE: recipe bash-5.3-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe xz-5.8.5-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe file-5.48-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe ncurses-6.6-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 413 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 414 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.3.bb:do_create_spdx_setscene)
NOTE: Running setscene task 415 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.5.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 417 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow-sysroot_4.6.bb:do_create_recipe_spdx_setscene)
NOTE: recipe make-4.4.1-r0: task do_packagedata_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_packagedata_setscene: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_create_spdx_setscene: Started
NOTE: recipe perl-5.44.0-r0: task do_packagedata_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe sed-4.10-r0: task do_packagedata_setscene: Started
NOTE: recipe bash-5.3-r0: task do_packagedata_setscene: Started
NOTE: recipe lzlib-1.16-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe zstd-1.6.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe util-linux-2.42.4-r0: task do_packagedata_setscene: Started
NOTE: recipe shadow-sysroot-4.6-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe coreutils-9.12-r0: task do_packagedata_setscene: Started
NOTE: recipe zlib-1.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe bzip2-1.0.8-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe xz-5.8.5-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libpam-1.7.3-r0: task do_create_spdx_setscene: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe lzlib-1.16-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 418 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 419 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 420 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/zstd/zstd_1.6.0.bb:do_packagedata_setscene)
NOTE: recipe zstd-1.6.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe shadow-sysroot-4.6-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 421 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 422 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.5.bb:do_populate_sysroot_setscene)
NOTE: recipe ptest-runner-2.5.1-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe zlib-1.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 427 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_packagedata_setscene)
NOTE: recipe bzip2-1.0.8-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 428 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.5.bb:do_packagedata_setscene)
NOTE: Running setscene task 430 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/lzip/lzlib_1.16.bb:do_packagedata_setscene)
NOTE: recipe xz-5.8.5-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 433 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_packagedata_setscene)
NOTE: recipe libpam-1.7.3-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 434 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_create_recipe_spdx_setscene)
NOTE: recipe make-4.4.1-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 436 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/file/file_5.48.bb:do_recipe_qa_setscene)
NOTE: recipe ncurses-6.6-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe zstd-1.6.0-r0: task do_packagedata_setscene: Started
NOTE: recipe acl-2.4.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe shadow-4.20.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe xz-5.8.5-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_packagedata_setscene: Started
NOTE: recipe lzlib-1.16-r0: task do_packagedata_setscene: Started
NOTE: recipe xz-5.8.5-r0: task do_packagedata_setscene: Started
NOTE: recipe sed-4.10-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe bash-5.3-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe shadow-4.20.4-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 439 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 444 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_recipe_qa_setscene)
NOTE: recipe base-passwd-3.6.8-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe coreutils-9.12-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe ncurses-6.6-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 452 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gmp/gmp_6.3.0.bb:do_packagedata_setscene)
NOTE: recipe acl-2.4.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe file-5.48-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 454 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 456 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_create_spdx_setscene)
NOTE: recipe shadow-4.20.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 459 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe zstd-1.6.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 460 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_packagedata_setscene)
NOTE: recipe lzlib-1.16-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe base-passwd-3.6.8-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 461 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.3.bb:do_create_recipe_spdx_setscene)
NOTE: recipe base-files-3.0.14-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe xz-5.8.5-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe file-5.48-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe gmp-6.3.0-r0: task do_packagedata_setscene: Started
NOTE: recipe bash-5.3-r0: task do_recipe_qa_setscene: Started
NOTE: recipe attr-2.6.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe acl-2.4.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe ptest-runner-2.5.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 472 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_recipe_qa_setscene)
NOTE: recipe libcap-2.78-r0: task do_packagedata_setscene: Started
NOTE: recipe xz-5.8.5-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 475 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.5.bb:do_recipe_qa_setscene)
NOTE: recipe libpam-1.7.3-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe shadow-4.20.4-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 478 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_packagedata_setscene)
NOTE: recipe bash-5.3-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe acl-2.4.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe attr-2.6.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 481 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_create_spdx_setscene)
NOTE: recipe gmp-6.3.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 482 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 483 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe base-files-3.0.14-r0: task do_recipe_qa_setscene: Started
NOTE: recipe xz-5.8.5-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libpam-1.7.3-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libcap-2.78-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe acl-2.4.0-r0: task do_packagedata_setscene: Started
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_spdx_setscene: Started
NOTE: Running task 889 of 1538 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_fetch)
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe util-linux-2.42.4-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 495 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.3.bb:do_packagedata_setscene)
NOTE: Running setscene task 496 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_packagedata_setscene)
NOTE: Running setscene task 499 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.54.1.bb:do_packagedata_setscene)
NOTE: Running setscene task 500 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_packagedata_setscene)
NOTE: Running setscene task 501 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_0.9.6.bb:do_packagedata_setscene)
NOTE: recipe xz-5.8.5-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe attr-2.6.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_fetch: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 504 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_create_spdx_setscene)
NOTE: recipe base-files-3.0.14-r0: task do_fetch: Succeeded
NOTE: Running task 906 of 1538 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_unpack)
NOTE: Running task 907 of 1538 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_prepare_recipe_sysroot)
NOTE: recipe attr-2.6.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe sqlite3-3_3.54.1-r0: task do_packagedata_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 505 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 506 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libcap-ng-0.9.6-r0: task do_packagedata_setscene: Started
NOTE: recipe ncurses-6.6-r0: task do_packagedata_setscene: Started
NOTE: recipe libpam-1.7.3-r0: task do_packagedata_setscene: Started
NOTE: recipe acl-2.4.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 509 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_packagedata_setscene)
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_unpack: Started
NOTE: recipe base-files-3.0.14-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe sqlite3-3_3.54.1-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_unpack: Succeeded
NOTE: recipe libcap-ng-0.9.6-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe attr-2.6.0-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 520 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_packagedata_setscene)
NOTE: Running task 927 of 1538 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_patch)
NOTE: recipe ncurses-6.6-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 526 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 527 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_create_spdx_setscene)
NOTE: recipe bash-completion-2.18.0-r0: task do_packagedata_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_patch: Started
NOTE: recipe attr-2.6.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_patch: Succeeded
NOTE: Running task 940 of 1538 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_configure)
NOTE: recipe libgcc-16.2.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe bash-completion-2.18.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_configure: Started
NOTE: recipe libgcc-16.2.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 534 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_create_spdx_setscene)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 535 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe base-files-3.0.14-r0: task do_configure: Succeeded
NOTE: Running task 946 of 1538 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_compile)
NOTE: recipe musl-1.2.6+git-r0: task do_create_spdx_setscene: Started
NOTE: recipe libgcc-16.2.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_compile: Started
NOTE: recipe musl-1.2.6+git-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libgcc-16.2.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 536 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_create_spdx_setscene)
NOTE: Running setscene task 537 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc-initial_16.2.bb:do_create_spdx_setscene)
NOTE: Running setscene task 538 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_create_spdx_setscene)
NOTE: Running setscene task 539 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_create_spdx_setscene)
NOTE: Running setscene task 540 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_create_recipe_spdx_setscene)
NOTE: recipe base-files-3.0.14-r0: task do_compile: Succeeded
WARNING: Logfile for failed setscene task is /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/cortexa15t2hf-neon-poky-linux-musleabi/libpam/1.7.3/temp/log.do_packagedata_setscene.4126874
WARNING: Setscene task (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.3.bb:do_packagedata_setscene) failed with exit code '1' - real task will be run instead
NOTE: Running setscene task 541 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.3.bb:do_package_setscene)
NOTE: recipe bsd-headers-1.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_spdx_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe musl-1.2.6+git-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running task 947 of 1538 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_install)
NOTE: Running setscene task 542 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc-initial_16.2.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 543 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 544 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 545 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe bsd-headers-1.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_install: Started
NOTE: recipe libpam-1.7.3-r0: task do_package_setscene: Started
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_install: Succeeded
NOTE: Running task 973 of 1538 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_populate_sysroot)
NOTE: recipe base-files-3.0.14-r0: task do_populate_sysroot: Started
NOTE: recipe perl-5.44.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 547 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_packagedata_setscene)
NOTE: Running setscene task 548 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_packagedata_setscene)
NOTE: Running setscene task 553 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_packagedata_setscene)
NOTE: recipe zlib-1.4-r0: task do_packagedata_setscene: Started
NOTE: recipe gdbm-1.26-r0: task do_packagedata_setscene: Started
NOTE: recipe bzip2-1.0.8-r0: task do_packagedata_setscene: Started
NOTE: recipe zlib-1.4-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe bzip2-1.0.8-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 561 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 562 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_packagedata_setscene)
NOTE: recipe gdbm-1.26-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_packagedata_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_populate_sysroot: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_populate_sysroot unihash changed to 8a33eb8a769d1a4df5978434c2233a97eacebab02c58947da65b8656af48f7e7
NOTE: recipe opkg-utils-0.7.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 571 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_recipe_qa_setscene)
NOTE: recipe opkg-utils-0.7.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libpam-1.7.3-r0: task do_package_setscene: Succeeded
NOTE: Running setscene task 573 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_packagedata_setscene)
NOTE: Running setscene task 576 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 580 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.3.bb:do_recipe_qa_setscene)
NOTE: Running task 1143 of 1538 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_package)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_packagedata_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libpam-1.7.3-r0: task do_recipe_qa_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_package: Started
NOTE: recipe libpam-1.7.3-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe gcc-runtime-16.2.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 586 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_packagedata_setscene)
NOTE: recipe libgcc-16.2.0-r0: task do_packagedata_setscene: Started
NOTE: recipe libgcc-16.2.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 588 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_packagedata_setscene)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 589 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 590 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_recipe_qa_setscene)
NOTE: recipe musl-1.2.6+git-r0: task do_packagedata_setscene: Started
NOTE: recipe libgcc-16.2.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe musl-1.2.6+git-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 593 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_packagedata_setscene)
NOTE: Running setscene task 594 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_packagedata_setscene)
NOTE: Running setscene task 595 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_packagedata_setscene)
NOTE: recipe libgcc-16.2.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 596 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 597 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_populate_sysroot_setscene)
NOTE: recipe libssp-nonshared-1.0-r0: task do_packagedata_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_packagedata_setscene: Started
NOTE: recipe bsd-headers-1.0-r0: task do_packagedata_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libgcc-16.2.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe linux-libc-headers-7.2-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libgcc-16.2.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe musl-1.2.6+git-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 602 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 604 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 606 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 611 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_populate_sysroot_setscene)
NOTE: recipe libssp-nonshared-1.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe bsd-headers-1.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_recipe_qa_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libssp-nonshared-1.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 613 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 615 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_recipe_qa_setscene)
NOTE: recipe libssp-nonshared-1.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe bsd-headers-1.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 617 of 617 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_recipe_qa_setscene)
NOTE: recipe libssp-nonshared-1.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe linux-libc-headers-7.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 1378 of 1538 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.3.bb:do_packagedata)
NOTE: recipe libpam-1.7.3-r0: task do_packagedata: Started
NOTE: recipe base-files-3.0.14-r0: task do_package: Succeeded
NOTE: Running task 1510 of 1538 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_packagedata)
NOTE: recipe libpam-1.7.3-r0: task do_packagedata: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_packagedata: Started
NOTE: recipe base-files-3.0.14-r0: task do_packagedata: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_packagedata unihash changed to 570c114e7136e01d53b00c60faf443779ca7fcdb2c2fbd405ddaba11406ca145
NOTE: Setscene tasks completed
NOTE: Running task 1523 of 1538 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_create_spdx)
NOTE: recipe base-files-3.0.14-r0: task do_create_spdx: Started
NOTE: recipe base-files-3.0.14-r0: task do_create_spdx: Succeeded
NOTE: Running noexec task 1538 of 1538 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/xz/xz_5.8.5.bb:do_build)
NOTE: Tasks Summary: Attempted 1538 tasks of which 1525 didn't need to be rerun and all succeeded.
NOTE: Writing buildhistory
NOTE: Writing buildhistory took: 1 seconds

Summary: There were 133 ERROR messages, returning a non-zero exit code.
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-src went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-dbg went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package pam-plugin-xauth went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package pam-plugin-wheel went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package pam-plugin-warn went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package pam-plugin-usertype went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package pam-plugin-unix went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package pam-plugin-umask went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package pam-plugin-timestamp went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package pam-plugin-time went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package pam-plugin-succeed-if went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package pam-plugin-stress went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package pam-plugin-shells went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package pam-plugin-setquota went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package pam-plugin-securetty went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package pam-plugin-rootok went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package pam-plugin-pwhistory went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package pam-plugin-permit went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package pam-plugin-nologin went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package pam-plugin-namespace went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package pam-plugin-motd went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package pam-plugin-mkhomedir went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package pam-plugin-mail went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package pam-plugin-loginuid went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package pam-plugin-localuser went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package pam-plugin-listfile went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package pam-plugin-limits went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package pam-plugin-keyinit went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package pam-plugin-issue went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package pam-plugin-group went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package pam-plugin-ftp went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package pam-plugin-filter went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package pam-plugin-faillock went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package pam-plugin-faildelay went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package pam-plugin-exec went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package pam-plugin-env went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package pam-plugin-echo went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package pam-plugin-deny went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package pam-plugin-debug went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package pam-plugin-canonicalize-user went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package pam-plugin-access went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-ptest went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-staticdev went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-dev went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-doc went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-af went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-am went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-ar went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-as went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-az went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-be went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-bg went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-bn went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-bn-in went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-bs went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-ca went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-cs went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-cy went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-da went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-de went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-de-ch went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-el went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-eo went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-es went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-et went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-eu went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-fa went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-fi went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-fr went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-ga went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-gl went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-gu went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-he went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-hi went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-hr went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-hu went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-ia went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-id went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-is went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-it went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-ja went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-ka went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-kab went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-kk went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-km went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-kn went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-ko went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-kw-gb went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-ky went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-lt went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-lv went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-mk went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-ml went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-mn went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-mr went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-ms went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-my went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-nb went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-ne went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-nl went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-nn went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-or went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-pa went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-pl went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-pt went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-pt-br went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-ro went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-ru went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-si went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-sk went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-sl went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-sq went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-sr went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-sr+latin went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-sv went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-ta went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-te went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-tg went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-th went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-tr went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-uk went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-ur went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-vi went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-yo went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-zh-cn went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-zh-hk went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-zh-tw went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-locale-zu went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-runtime went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package libpam-xtests went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: QA Issue: Package version for package pam-filter-upperlower went backwards which would break package feeds (from 0:1.7.4-r0 to 0:1.7.3-r0) [version-going-backwards]
ERROR: libpam-1.7.3-r0 do_packagedata_setscene: Fatal QA errors were found, failing task.

--===============0959324365669560403==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/xz: PACKAGES: added "xz-locale-lv"
packages/x86-64-v3-poky-linux/xz: PKGV changed from 5.8.4 [default] to 5.8.5 [default]
packages/x86-64-v3-poky-linux/xz: SRC_URI changed from "https://github.com/tukaani-project/xz/releases/download/v5.8.4/xz-5.8.4.tar.gz file://run-ptest" to "https://github.com/tukaani-project/xz/releases/download/v5.8.5/xz-5.8.5.tar.gz file://run-ptest"
packages/x86-64-v3-poky-linux/xz: PV changed from "5.8.4" to "5.8.5"
packages/x86-64-v3-poky-linux/xz/liblzma: PKGV changed from 5.8.4 [default] to 5.8.5 [default]
packages/x86-64-v3-poky-linux/xz/liblzma: PV changed from "5.8.4" to "5.8.5"
packages/x86-64-v3-poky-linux/xz/liblzma: FILELIST: removed "/usr/lib/liblzma.so.5.8.4", added "/usr/lib/liblzma.so.5.8.5"
Changes to packages/x86-64-v3-poky-linux/xz (sysroot):
  /usr/lib/liblzma.so.5 changed symlink target from liblzma.so.5.8.4 to liblzma.so.5.8.5
  /usr/lib/liblzma.so changed symlink target from liblzma.so.5.8.4 to liblzma.so.5.8.5
  /usr/lib/liblzma.so.5.8.4 moved to /usr/lib/liblzma.so.5.8.5
packages/x86-64-v3-poky-linux/xz/xz-dbg: PKGV changed from 5.8.4 [default] to 5.8.5 [default]
packages/x86-64-v3-poky-linux/xz/xz-dbg: PKGSIZE changed from 2473640 to 2587056 (+5%)
packages/x86-64-v3-poky-linux/xz/xz-dbg: PV changed from "5.8.4" to "5.8.5"
packages/x86-64-v3-poky-linux/xz/xz-dbg: FILELIST: removed "/usr/lib/.debug/liblzma.so.5.8.4", added "/usr/lib/xz/ptest/tests/.debug/test_stream_encoder_mt /usr/lib/xz/ptest/tests/.debug/test_raw /usr/lib/.debug/liblzma.so.5.8.5 /usr/lib/xz/ptest/tests/.debug/decode_byte_by_byte"
packages/x86-64-v3-poky-linux/xz/xz-dev: PKGV changed from 5.8.4 [default] to 5.8.5 [default]
packages/x86-64-v3-poky-linux/xz/xz-dev: PKGSIZE changed from 229971 to 231503 (+1%)
packages/x86-64-v3-poky-linux/xz/xz-dev: PV changed from "5.8.4" to "5.8.5"
packages/x86-64-v3-poky-linux/xz/xz-doc: PKGV changed from 5.8.4 [default] to 5.8.5 [default]
packages/x86-64-v3-poky-linux/xz/xz-doc: PKGSIZE changed from 1524024 to 1802413 (+18%)
packages/x86-64-v3-poky-linux/xz/xz-doc: PV changed from "5.8.4" to "5.8.5"
packages/x86-64-v3-poky-linux/xz/xz-doc: FILELIST: added "/usr/share/man/lv/man1/lzgrep.1 /usr/share/man/lv/man1/xzgrep.1 /usr/share/man/zh_TW/man1/xzegrep.1 /usr/share/man/zh_CN/man1/xzegrep.1 /usr/share/man/zh_CN/man1/xzfgrep.1 /usr/share/man/zh_TW/man1/xzmore.1 /usr/share/man/zh_CN/man1/unlzma.1 /usr/share/man/zh_CN/man1/xzdiff.1 /usr/share/man/zh_CN/man1/xzgrep.1 /usr/share/man/zh_CN/man1/xzless.1 /usr/share/man/zh_CN/man1/xzmore.1 /usr/share/man/zh_TW/man1/lzdiff.1 /usr/share/man/zh_CN/man1/lzdiff.1 /usr/share/man/zh_TW/man1/unxz.1 /usr/share/man/zh_CN/man1/lzgrep.1 /usr/share/man/lv/man1/lzdiff.1 /usr/share/man/lv/man1/xzdiff.1 /usr/share/man/zh_CN/man1/xzcat.1 /usr/share/man/zh_TW/man1/xzcat.1 /usr/share/man/zh_TW/man1/lzegrep.1 /usr/share/man/lv/man1/lzmore.1 /usr/share/man/lv/man1/xzmore.1 /usr/share/man/zh_TW/man1/lzfgrep.1 /usr/share/man/zh_CN/man1/lzegrep.1 /usr/share/man/zh_CN/man1/lzfgrep.1 /usr/share/man/zh_TW/man1/xzfgrep.1 /usr/share/man/zh_CN/man1/lzmainfo.1 /usr/sh
 are/man/zh_TW/man1/lzmainfo.1 /usr/share/man/lv/man1/lzmainfo.1 /usr/share/man/zh_CN/man1/xz.1 /usr/share/man/zh_TW/man1/xz.1 /usr/share/man/zh_CN/man1/lzma.1 /usr/share/man/zh_TW/man1/xzcmp.1 /usr/share/man/zh_TW/man1/xzdec.1 /usr/share/man/lv/man1/lzfgrep.1 /usr/share/man/lv/man1/xzfgrep.1 /usr/share/man/lv/man1/lzcat.1 /usr/share/man/lv/man1/xz.1 /usr/share/man/lv/man1/xzcat.1 /usr/share/man/zh_CN/man1/lzmadec.1 /usr/share/man/zh_TW/man1/lzmadec.1 /usr/share/man/lv/man1/unlzma.1 /usr/share/man/lv/man1/lzmadec.1 /usr/share/man/lv/man1/lzegrep.1 /usr/share/man/lv/man1/xzegrep.1 /usr/share/man/lv/man1/xzdec.1 /usr/share/man/zh_CN/man1/lzless.1 /usr/share/man/zh_CN/man1/lzmore.1 /usr/share/man/zh_TW/man1/unlzma.1 /usr/share/man/lv/man1/unxz.1 /usr/share/man/zh_TW/man1/lzmore.1 /usr/share/man/zh_TW/man1/lzgrep.1 /usr/share/man/zh_TW/man1/lzless.1 /usr/share/man/zh_TW/man1/xzdiff.1 /usr/share/man/zh_TW/man1/xzgrep.1 /usr/share/man/zh_TW/man1/xzless.1 /usr/share/man/lv/man1/lzcmp.1 /usr
 /share/man/lv/man1/xzcmp.1 /usr/share/man/zh_CN/man1/xzcmp.1 /usr/share/man/zh_CN/man1/xzdec.1 /usr/share/man/zh_TW/man1/lzcat.1 /usr/share/man/zh_TW/man1/lzcmp.1 /usr/share/man/zh_CN/man1/lzcat.1 /usr/share/man/zh_CN/man1/lzcmp.1 /usr/share/man/lv/man1/lzless.1 /usr/share/man/lv/man1/lzma.1 /usr/share/man/zh_TW/man1/lzma.1 /usr/share/man/zh_CN/man1/unxz.1 /usr/share/man/lv/man1/xzless.1"
packages/x86-64-v3-poky-linux/xz/xz-locale-ca: PKGV changed from 5.8.4 [default] to 5.8.5 [default]
packages/x86-64-v3-poky-linux/xz/xz-locale-ca: PV changed from "5.8.4" to "5.8.5"
packages/x86-64-v3-poky-linux/xz/xz-locale-cs: PKGV changed from 5.8.4 [default] to 5.8.5 [default]
packages/x86-64-v3-poky-linux/xz/xz-locale-cs: PV changed from "5.8.4" to "5.8.5"
packages/x86-64-v3-poky-linux/xz/xz-locale-da: PKGV changed from 5.8.4 [default] to 5.8.5 [default]
packages/x86-64-v3-poky-linux/xz/xz-locale-da: PV changed from "5.8.4" to "5.8.5"
packages/x86-64-v3-poky-linux/xz/xz-locale-de: PKGV changed from 5.8.4 [default] to 5.8.5 [default]
packages/x86-64-v3-poky-linux/xz/xz-locale-de: PV changed from "5.8.4" to "5.8.5"
packages/x86-64-v3-poky-linux/xz/xz-locale-eo: PKGV changed from 5.8.4 [default] to 5.8.5 [default]
packages/x86-64-v3-poky-linux/xz/xz-locale-eo: PV changed from "5.8.4" to "5.8.5"
packages/x86-64-v3-poky-linux/xz/xz-locale-es: PKGV changed from 5.8.4 [default] to 5.8.5 [default]
packages/x86-64-v3-poky-linux/xz/xz-locale-es: PKGSIZE changed from 29244 to 29422 (+1%)
packages/x86-64-v3-poky-linux/xz/xz-locale-es: PV changed from "5.8.4" to "5.8.5"
packages/x86-64-v3-poky-linux/xz/xz-locale-fi: PKGV changed from 5.8.4 [default] to 5.8.5 [default]
packages/x86-64-v3-poky-linux/xz/xz-locale-fi: PV changed from "5.8.4" to "5.8.5"
packages/x86-64-v3-poky-linux/xz/xz-locale-fr: PKGV changed from 5.8.4 [default] to 5.8.5 [default]
packages/x86-64-v3-poky-linux/xz/xz-locale-fr: PV changed from "5.8.4" to "5.8.5"
packages/x86-64-v3-poky-linux/xz/xz-locale-hr: PKGV changed from 5.8.4 [default] to 5.8.5 [default]
packages/x86-64-v3-poky-linux/xz/xz-locale-hr: PV changed from "5.8.4" to "5.8.5"
packages/x86-64-v3-poky-linux/xz/xz-locale-hu: PKGV changed from 5.8.4 [default] to 5.8.5 [default]
packages/x86-64-v3-poky-linux/xz/xz-locale-hu: PV changed from "5.8.4" to "5.8.5"
packages/x86-64-v3-poky-linux/xz/xz-locale-it: PKGV changed from 5.8.4 [default] to 5.8.5 [default]
packages/x86-64-v3-poky-linux/xz/xz-locale-it: PV changed from "5.8.4" to "5.8.5"
packages/x86-64-v3-poky-linux/xz/xz-locale-ka: PKGV changed from 5.8.4 [default] to 5.8.5 [default]
packages/x86-64-v3-poky-linux/xz/xz-locale-ka: PV changed from "5.8.4" to "5.8.5"
packages/x86-64-v3-poky-linux/xz/xz-locale-ko: PKGV changed from 5.8.4 [default] to 5.8.5 [default]
packages/x86-64-v3-poky-linux/xz/xz-locale-ko: PV changed from "5.8.4" to "5.8.5"
packages/x86-64-v3-poky-linux/xz/xz-locale-nl: PKGV changed from 5.8.4 [default] to 5.8.5 [default]
packages/x86-64-v3-poky-linux/xz/xz-locale-nl: PV changed from "5.8.4" to "5.8.5"
packages/x86-64-v3-poky-linux/xz/xz-locale-pl: PKGV changed from 5.8.4 [default] to 5.8.5 [default]
packages/x86-64-v3-poky-linux/xz/xz-locale-pl: PV changed from "5.8.4" to "5.8.5"
packages/x86-64-v3-poky-linux/xz/xz-locale-pt-br: PKGV changed from 5.8.4 [default] to 5.8.5 [default]
packages/x86-64-v3-poky-linux/xz/xz-locale-pt-br: PV changed from "5.8.4" to "5.8.5"
packages/x86-64-v3-poky-linux/xz/xz-locale-pt: PKGV changed from 5.8.4 [default] to 5.8.5 [default]
packages/x86-64-v3-poky-linux/xz/xz-locale-pt: PV changed from "5.8.4" to "5.8.5"
packages/x86-64-v3-poky-linux/xz/xz-locale-ro: PKGV changed from 5.8.4 [default] to 5.8.5 [default]
packages/x86-64-v3-poky-linux/xz/xz-locale-ro: PV changed from "5.8.4" to "5.8.5"
packages/x86-64-v3-poky-linux/xz/xz-locale-sr: PKGV changed from 5.8.4 [default] to 5.8.5 [default]
packages/x86-64-v3-poky-linux/xz/xz-locale-sr: PV changed from "5.8.4" to "5.8.5"
packages/x86-64-v3-poky-linux/xz/xz-locale-sv: PKGV changed from 5.8.4 [default] to 5.8.5 [default]
packages/x86-64-v3-poky-linux/xz/xz-locale-sv: PV changed from "5.8.4" to "5.8.5"
packages/x86-64-v3-poky-linux/xz/xz-locale-tr: PKGV changed from 5.8.4 [default] to 5.8.5 [default]
packages/x86-64-v3-poky-linux/xz/xz-locale-tr: PV changed from "5.8.4" to "5.8.5"
packages/x86-64-v3-poky-linux/xz/xz-locale-uk: PKGV changed from 5.8.4 [default] to 5.8.5 [default]
packages/x86-64-v3-poky-linux/xz/xz-locale-uk: PV changed from "5.8.4" to "5.8.5"
packages/x86-64-v3-poky-linux/xz/xz-locale-vi: PKGV changed from 5.8.4 [default] to 5.8.5 [default]
packages/x86-64-v3-poky-linux/xz/xz-locale-vi: PV changed from "5.8.4" to "5.8.5"
packages/x86-64-v3-poky-linux/xz/xz-locale-zh-cn: PKGV changed from 5.8.4 [default] to 5.8.5 [default]
packages/x86-64-v3-poky-linux/xz/xz-locale-zh-cn: PKGSIZE changed from 14488 to 26916 (+86%)
packages/x86-64-v3-poky-linux/xz/xz-locale-zh-cn: PV changed from "5.8.4" to "5.8.5"
packages/x86-64-v3-poky-linux/xz/xz-locale-zh-tw: PKGV changed from 5.8.4 [default] to 5.8.5 [default]
packages/x86-64-v3-poky-linux/xz/xz-locale-zh-tw: PV changed from "5.8.4" to "5.8.5"
packages/x86-64-v3-poky-linux/xz/xz-ptest: PKGV changed from 5.8.4 [default] to 5.8.5 [default]
packages/x86-64-v3-poky-linux/xz/xz-ptest: PKGSIZE changed from 533487 to 589995 (+11%)
packages/x86-64-v3-poky-linux/xz/xz-ptest: PV changed from "5.8.4" to "5.8.5"
packages/x86-64-v3-poky-linux/xz/xz-ptest: FILELIST: added "/usr/lib/xz/ptest/tests/decode_byte_by_byte /usr/lib/xz/ptest/tests/test_stream_encoder_mt /usr/lib/xz/ptest/tests/test_raw /usr/lib/xz/ptest/tests/files/bad-1-powerpc-1.xz"
packages/x86-64-v3-poky-linux/xz/xz-src: PKGV changed from 5.8.4 [default] to 5.8.5 [default]
packages/x86-64-v3-poky-linux/xz/xz-src: PKGSIZE changed from 1731882 to 1767041 (+2%)
packages/x86-64-v3-poky-linux/xz/xz-src: PV changed from "5.8.4" to "5.8.5"
packages/x86-64-v3-poky-linux/xz/xz-src: FILELIST: directory renamed /usr/src/debug/xz/5.8.4/src/liblzma/check -> /usr/src/debug/xz/5.8.5/src/liblzma/check, directory renamed /usr/src/debug/xz/5.8.4/src/liblzma/rangecoder -> /usr/src/debug/xz/5.8.5/src/liblzma/rangecoder, directory renamed /usr/src/debug/xz/5.8.4/src/xz -> /usr/src/debug/xz/5.8.5/src/xz, directory renamed /usr/src/debug/xz/5.8.4/src/liblzma/delta -> /usr/src/debug/xz/5.8.5/src/liblzma/delta, directory renamed /usr/src/debug/xz/5.8.4/src/liblzma/lz -> /usr/src/debug/xz/5.8.5/src/liblzma/lz, directory renamed /usr/src/debug/xz/5.8.4/src/liblzma/simple -> /usr/src/debug/xz/5.8.5/src/liblzma/simple, directory renamed /usr/src/debug/xz/5.8.4/src/liblzma/api/lzma -> /usr/src/debug/xz/5.8.5/src/liblzma/api/lzma, directory renamed /usr/src/debug/xz/5.8.4/src/xzdec -> /usr/src/debug/xz/5.8.5/src/xzdec, directory renamed /usr/src/debug/xz/5.8.4/src/lzmainfo -> /usr/src/debug/xz/5.8.5/src/lzmainfo, directory renamed /usr/src/de
 bug/xz/5.8.4/src/liblzma/common -> /usr/src/debug/xz/5.8.5/src/liblzma/common, directory renamed /usr/src/debug/xz/5.8.4/src/liblzma/lzma -> /usr/src/debug/xz/5.8.5/src/liblzma/lzma, removed "/usr/src/debug/xz/5.8.4/src/common/tuklib_physmem.c /usr/src/debug/xz/5.8.4/src/common/tuklib_progname.c /usr/src/debug/xz/5.8.4/tests/test_filter_flags.c /usr/src/debug/xz/5.8.4/src/common/tuklib_open_stdxxx.h /usr/src/debug/xz/5.8.4/src/common/tuklib_physmem.h /usr/src/debug/xz/5.8.4/src/common/tuklib_progname.h /usr/src/debug/xz/5.8.4/tests/test_block_header.c /usr/src/debug/xz/5.8.4/src/common/tuklib_mbstr.h /usr/src/debug/xz/5.8.4/tests/tuktest.h /usr/src/debug/xz/5.8.4/src/common/tuklib_integer.h /usr/src/debug/xz/5.8.4/tests/test_bcj_exact_size.c /usr/src/debug/xz/5.8.4/tests/test_index_hash.c /usr/src/debug/xz/5.8.4/tests/test_alone_decoder.c /usr/src/debug/xz/5.8.4/tests/test_hardware.c /usr/src/debug/xz/5.8.4/src/common/tuklib_mbstr_nonprint.h /usr/src/debug/xz/5.8.4/src/common/tuklib
 _mbstr_nonprint.c /usr/src/debug/xz/5.8.4/tests/test_microlzma.c /usr/src/debug/xz/5.8.4/tests/test_check.c /usr/src/debug/xz/5.8.4/tests/test_index.c /usr/src/debug/xz/5.8.4/tests/test_memlimit.c /usr/src/debug/xz/5.8.4/tests/test_stream_flags.c /usr/src/debug/xz/5.8.4/tests/test_vli.c /usr/src/debug/xz/5.8.4/src/common/mythread.h /usr/src/debug/xz/5.8.4/src/common/tuklib_exit.c /usr/src/debug/xz/5.8.4/tests/test_filter_str.c /usr/src/debug/xz/5.8.4/tests/test_lzip_decoder.c /usr/src/debug/xz/5.8.4/src/common/tuklib_mbstr_width.c /usr/src/debug/xz/5.8.4/src/common/tuklib_exit.h /usr/src/debug/xz/5.8.4/tests/test_stream_buffer_decode.c /usr/src/debug/xz/5.8.4/tests/test_stream_buffer_encode.c /usr/src/debug/xz/5.8.4/src/common/tuklib_mbstr_wrap.c /usr/src/debug/xz/5.8.4/src/common/tuklib_cpucores.c /usr/src/debug/xz/5.8.4/tests/tests.h /usr/src/debug/xz/5.8.4/src/common/tuklib_open_stdxxx.c /usr/src/debug/xz/5.8.4/src/common/tuklib_cpucores.h /usr/src/debug/xz/5.8.4/src/common/tukli
 b_mbstr_wrap.h /usr/src/debug/xz/5.8.4/tests/create_compress_files.c /usr/src/debug/xz/5.8.4/src/common/tuklib_mbstr_fw.c", added "/usr/src/debug/xz/5.8.5/src/common/tuklib_physmem.c /usr/src/debug/xz/5.8.5/tests/decode_byte_by_byte.c /usr/src/debug/xz/5.8.5/src/common/tuklib_progname.c /usr/src/debug/xz/5.8.5/tests/test_filter_flags.c /usr/src/debug/xz/5.8.5/src/common/tuklib_open_stdxxx.h /usr/src/debug/xz/5.8.5/src/common/tuklib_physmem.h /usr/src/debug/xz/5.8.5/src/common/tuklib_progname.h /usr/src/debug/xz/5.8.5/tests/test_block_header.c /usr/src/debug/xz/5.8.5/src/common/tuklib_mbstr.h /usr/src/debug/xz/5.8.5/tests/tuktest.h /usr/src/debug/xz/5.8.5/src/common/tuklib_integer.h /usr/src/debug/xz/5.8.5/tests/test_stream_encoder_mt.c /usr/src/debug/xz/5.8.5/tests/test_bcj_exact_size.c /usr/src/debug/xz/5.8.5/tests/test_raw.c /usr/src/debug/xz/5.8.5/tests/test_index_hash.c /usr/src/debug/xz/5.8.5/tests/test_alone_decoder.c /usr/src/debug/xz/5.8.5/tests/test_hardware.c /usr/src/debu
 g/xz/5.8.5/src/common/tuklib_mbstr_nonprint.h /usr/src/debug/xz/5.8.5/src/common/tuklib_mbstr_nonprint.c /usr/src/debug/xz/5.8.5/tests/test_microlzma.c /usr/src/debug/xz/5.8.5/tests/test_check.c /usr/src/debug/xz/5.8.5/tests/test_index.c /usr/src/debug/xz/5.8.5/tests/test_memlimit.c /usr/src/debug/xz/5.8.5/tests/test_stream_flags.c /usr/src/debug/xz/5.8.5/tests/test_vli.c /usr/src/debug/xz/5.8.5/src/common/mythread.h /usr/src/debug/xz/5.8.5/src/common/tuklib_exit.c /usr/src/debug/xz/5.8.5/tests/test_filter_str.c /usr/src/debug/xz/5.8.5/tests/test_lzip_decoder.c /usr/src/debug/xz/5.8.5/src/common/tuklib_mbstr_width.c /usr/src/debug/xz/5.8.5/src/common/tuklib_exit.h /usr/src/debug/xz/5.8.5/src/common/tuklib_mbstr_wrap.h /usr/src/debug/xz/5.8.5/tests/test_stream_buffer_decode.c /usr/src/debug/xz/5.8.5/tests/test_stream_buffer_encode.c /usr/src/debug/xz/5.8.5/src/common/tuklib_cgroup.c /usr/src/debug/xz/5.8.5/src/common/tuklib_mbstr_wrap.c /usr/src/debug/xz/5.8.5/src/common/tuklib_cpuco
 res.c /usr/src/debug/xz/5.8.5/tests/tests.h /usr/src/debug/xz/5.8.5/src/common/tuklib_open_stdxxx.c /usr/src/debug/xz/5.8.5/src/common/tuklib_cpucores.h /usr/src/debug/xz/5.8.5/src/common/tuklib_cgroup.h /usr/src/debug/xz/5.8.5/tests/create_compress_files.c /usr/src/debug/xz/5.8.5/src/common/tuklib_mbstr_fw.c"
packages/x86-64-v3-poky-linux/xz/xz-staticdev: PKGV changed from 5.8.4 [default] to 5.8.5 [default]
packages/x86-64-v3-poky-linux/xz/xz-staticdev: PV changed from "5.8.4" to "5.8.5"
packages/x86-64-v3-poky-linux/xz/xz: PKGV changed from 5.8.4 [default] to 5.8.5 [default]
packages/x86-64-v3-poky-linux/xz/xz: PKGSIZE changed from 175622 to 175711 (+0%)
packages/x86-64-v3-poky-linux/xz/xz: PV changed from "5.8.4" to "5.8.5"
Changes to packages/x86_64-linux/xz-native (sysroot):
  /usr/lib/liblzma.so.5 changed symlink target from liblzma.so.5.8.4 to liblzma.so.5.8.5
  /usr/lib/liblzma.so changed symlink target from liblzma.so.5.8.4 to liblzma.so.5.8.5
  /usr/lib/liblzma.so.5.8.4 moved to /usr/lib/liblzma.so.5.8.5

--===============0959324365669560403==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/xz: PACKAGES: added "xz-locale-lv"
packages/x86-64-v3-poky-linux/xz/liblzma: FILELIST: removed "/usr/lib/liblzma.so.5.8.4", added "/usr/lib/liblzma.so.5.8.5"
Changes to packages/x86-64-v3-poky-linux/xz (sysroot):
  /usr/lib/liblzma.so.5 changed symlink target from liblzma.so.5.8.4 to liblzma.so.5.8.5
  /usr/lib/liblzma.so changed symlink target from liblzma.so.5.8.4 to liblzma.so.5.8.5
  /usr/lib/liblzma.so.5.8.4 moved to /usr/lib/liblzma.so.5.8.5
packages/x86-64-v3-poky-linux/xz/xz-doc: FILELIST: added "/usr/share/man/lv/man1/xz.1 /usr/share/man/lv/man1/unxz.1 /usr/share/man/zh_CN/man1/xzless.1 /usr/share/man/zh_TW/man1/unlzma.1 /usr/share/man/zh_CN/man1/lzmore.1 /usr/share/man/zh_TW/man1/lzdiff.1 /usr/share/man/zh_TW/man1/lzgrep.1 /usr/share/man/zh_TW/man1/lzless.1 /usr/share/man/zh_TW/man1/lzmore.1 /usr/share/man/zh_CN/man1/lzgrep.1 /usr/share/man/zh_CN/man1/lzless.1 /usr/share/man/zh_CN/man1/unlzma.1 /usr/share/man/zh_CN/man1/xzmore.1 /usr/share/man/zh_TW/man1/xzdiff.1 /usr/share/man/zh_TW/man1/xzgrep.1 /usr/share/man/zh_TW/man1/xzless.1 /usr/share/man/zh_TW/man1/xzmore.1 /usr/share/man/zh_CN/man1/xzdiff.1 /usr/share/man/zh_CN/man1/xzgrep.1 /usr/share/man/zh_CN/man1/unxz.1 /usr/share/man/zh_TW/man1/unxz.1 /usr/share/man/lv/man1/lzmadec.1 /usr/share/man/zh_CN/man1/lzmainfo.1 /usr/share/man/zh_TW/man1/lzmainfo.1 /usr/share/man/lv/man1/lzmore.1 /usr/share/man/lv/man1/xzmore.1 /usr/share/man/zh_CN/man1/lzmadec.1 /usr/share/man
 /zh_TW/man1/lzmadec.1 /usr/share/man/zh_TW/man1/lzegrep.1 /usr/share/man/zh_TW/man1/lzfgrep.1 /usr/share/man/zh_CN/man1/lzegrep.1 /usr/share/man/zh_CN/man1/lzfgrep.1 /usr/share/man/zh_CN/man1/xzegrep.1 /usr/share/man/zh_CN/man1/xzfgrep.1 /usr/share/man/zh_TW/man1/xzegrep.1 /usr/share/man/zh_TW/man1/xzfgrep.1 /usr/share/man/lv/man1/lzfgrep.1 /usr/share/man/lv/man1/xzfgrep.1 /usr/share/man/lv/man1/unlzma.1 /usr/share/man/lv/man1/lzmainfo.1 /usr/share/man/lv/man1/lzdiff.1 /usr/share/man/lv/man1/xzdiff.1 /usr/share/man/lv/man1/xzdec.1 /usr/share/man/lv/man1/xzless.1 /usr/share/man/lv/man1/lzless.1 /usr/share/man/lv/man1/lzcmp.1 /usr/share/man/lv/man1/xzcmp.1 /usr/share/man/lv/man1/xzcat.1 /usr/share/man/zh_CN/man1/lzma.1 /usr/share/man/zh_TW/man1/lzma.1 /usr/share/man/lv/man1/lzgrep.1 /usr/share/man/lv/man1/xzgrep.1 /usr/share/man/lv/man1/lzma.1 /usr/share/man/zh_CN/man1/lzcat.1 /usr/share/man/zh_CN/man1/lzcmp.1 /usr/share/man/zh_CN/man1/xzcat.1 /usr/share/man/zh_CN/man1/xzcmp.1 /usr/sh
 are/man/zh_CN/man1/xzdec.1 /usr/share/man/zh_TW/man1/lzcat.1 /usr/share/man/zh_TW/man1/lzcmp.1 /usr/share/man/zh_TW/man1/xzcat.1 /usr/share/man/zh_TW/man1/xzcmp.1 /usr/share/man/zh_TW/man1/xzdec.1 /usr/share/man/zh_CN/man1/lzdiff.1 /usr/share/man/lv/man1/lzegrep.1 /usr/share/man/zh_CN/man1/xz.1 /usr/share/man/zh_TW/man1/xz.1 /usr/share/man/lv/man1/lzcat.1 /usr/share/man/lv/man1/xzegrep.1"
packages/x86-64-v3-poky-linux/xz/xz-doc: PKGSIZE changed from 1524024 to 1802413 (+18%)
packages/x86-64-v3-poky-linux/xz/xz-locale-zh-cn: PKGSIZE changed from 14488 to 26916 (+86%)
packages/x86-64-v3-poky-linux/xz/xz-ptest: FILELIST: added "/usr/lib/xz/ptest/tests/files/bad-1-powerpc-1.xz /usr/lib/xz/ptest/tests/test_stream_encoder_mt /usr/lib/xz/ptest/tests/test_raw /usr/lib/xz/ptest/tests/decode_byte_by_byte"
packages/x86-64-v3-poky-linux/xz/xz-ptest: PKGSIZE changed from 533487 to 589995 (+11%)
Changes to packages/x86_64-linux/xz-native (sysroot):
  /usr/lib/liblzma.so.5 changed symlink target from liblzma.so.5.8.4 to liblzma.so.5.8.5
  /usr/lib/liblzma.so changed symlink target from liblzma.so.5.8.4 to liblzma.so.5.8.5
  /usr/lib/liblzma.so.5.8.4 moved to /usr/lib/liblzma.so.5.8.5

--===============0959324365669560403==--
