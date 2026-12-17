Received: from a27-29.smtp-out.us-west-2.amazonses.com (a27-29.smtp-out.us-west-2.amazonses.com [54.240.27.29])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14636.1797487099723642984
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 21:58:19 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=fPtjW4GE;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=lGYUeL3N;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.29, mailfrom: 010101a282947cfd-8b2187af-beab-4a79-af89-c72bf9211614-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1797487099;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=Xrl9niaudOdiwX4f9VYDUieW3T8KFLZ7/tlQEd4/nnQ=;
	b=fPtjW4GE9/azY2LCTjcwUIwnz/aTddRaiFmEprvMJINiseGq/X28pkCFeX0BHAyz
	hZqevB4/QIfvu4Hetlf4iyAczwpxCoAkyBVPBns5WFmj3rBSBtzo/tPG1KjFxplE8Sf
	eLtNOxuTGQnUd8R3n8h7Cif99MtsvpM46wxfMYTM=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1797487099;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=Xrl9niaudOdiwX4f9VYDUieW3T8KFLZ7/tlQEd4/nnQ=;
	b=lGYUeL3NaWf/doAEX6cZfq2tsgiJOTM4x2mxmpvJTcsvn4l2N2ehYojMI4T68gFA
	+LgeGqtMpy4tRprizc1Fcrb5tiF9zs48VhifuIq29IOmIqZFhszbNxv+09p0hHG2LD4
	P8MW0zZ14/i3qV/0+obp/xM+H6Y8ENHAcnelGxeY=
Content-Type: multipart/mixed; boundary="===============2243109331536093846=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Ross Burton <ross.burton@arm.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] libinput: upgrading to 1.33.1 SUCCEEDED
Message-ID: <010101a282947cfd-8b2187af-beab-4a79-af89-c72bf9211614-000000@us-west-2.amazonses.com>
Date: Thu, 17 Dec 2026 05:58:19 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.17-54.240.27.29
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 05:58:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253148

--===============2243109331536093846==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64

SGVsbG8sCgp0aGlzIGVtYWlsIGlzIGEgbm90aWZpY2F0aW9uIGZyb20gdGhlIEF1dG8gVXBncmFk
ZSBIZWxwZXIKdGhhdCB0aGUgYXV0b21hdGljIGF0dGVtcHQgdG8gdXBncmFkZSB0aGUgcmVjaXBl
KHMpICpsaWJpbnB1dCogdG8gKjEuMzMuMSogaGFzIFN1Y2NlZWRlZC4KCk5leHQgc3RlcHM6CiAg
ICAtIGFwcGx5IHRoZSBwYXRjaDogZ2l0IGFtIDAwMDEtbGliaW5wdXQtdXBncmFkZS0xLjMyLjAt
MS4zMy4xLnBhdGNoCiAgICAtIGNoZWNrIHRoZSBjaGFuZ2VzIHRvIHVwc3RyZWFtIHBhdGNoZXMg
YW5kIHN1bW1hcml6ZSB0aGVtIGluIHRoZSBjb21taXQgbWVzc2FnZSwKICAgIC0gY29tcGlsZSBh
biBpbWFnZSB0aGF0IGNvbnRhaW5zIHRoZSBwYWNrYWdlCiAgICAtIHBlcmZvcm0gc29tZSBiYXNp
YyBzYW5pdHkgdGVzdHMKICAgIC0gYW1lbmQgdGhlIHBhdGNoIGFuZCBzaWduIGl0IG9mZjogZ2l0
IGNvbW1pdCAtcyAtLXJlc2V0LWF1dGhvciAtLWFtZW5kCiAgICAtIHNlbmQgaXQgdG8gdGhlIGFw
cHJvcHJpYXRlIG1haWxpbmcgbGlzdAoKQWx0ZXJuYXRpdmVseSwgaWYgeW91IGJlbGlldmUgdGhl
IHJlY2lwZSBzaG91bGQgbm90IGJlIHVwZ3JhZGVkIGF0IHRoaXMgdGltZSwKeW91IGNhbiBmaWxs
IFJFQ0lQRV9OT19VUERBVEVfUkVBU09OIGluIHJlc3BlY3RpdmUgcmVjaXBlIGZpbGUgc28gdGhh
dAphdXRvbWF0aWMgdXBncmFkZXMgd291bGQgbm8gbG9uZ2VyIGJlIGF0dGVtcHRlZC4KClBsZWFz
ZSByZXZpZXcgdGhlIGF0dGFjaGVkIGZpbGVzIGZvciBmdXJ0aGVyIGluZm9ybWF0aW9uIGFuZCBi
dWlsZC91cGRhdGUgZmFpbHVyZXMuCkFueSBwcm9ibGVtIHBsZWFzZSBmaWxlIGEgYnVnIGF0IGh0
dHBzOi8vYnVnemlsbGEueW9jdG9wcm9qZWN0Lm9yZy9lbnRlcl9idWcuY2dpP3Byb2R1Y3Q9QXV0
b21hdGVkJTIwVXBkYXRlJTIwSGFuZGxlcgoKUmVnYXJkcywKVGhlIFVwZ3JhZGUgSGVscGVyCgot
LSA+OCAtLQpGcm9tIGQwNTk3YWNlMjJjMWVkMTE4ZWRiNjU4YmQyZWUzODNjNGFlOTM4MDAgTW9u
IFNlcCAxNyAwMDowMDowMCAyMDAxCkZyb206IFVwZ3JhZGUgSGVscGVyIDxhdWhAeW9jdG9wcm9q
ZWN0Lm9yZz4KRGF0ZTogVGh1LCAxNyBEZWMgMjAyNiAwNTo0Nzo0MyArMDAwMApTdWJqZWN0OiBb
UEFUQ0hdIGxpYmlucHV0OiB1cGdyYWRlIDEuMzIuMCAtPiAxLjMzLjEKTUlNRS1WZXJzaW9uOiAx
LjAKQ29udGVudC1UeXBlOiB0ZXh0L3BsYWluOyBjaGFyc2V0PVVURi04CkNvbnRlbnQtVHJhbnNm
ZXItRW5jb2Rpbmc6IDhiaXQKCmxpYmlucHV0IDEuMzMuMQp0b3VjaHBhZDogZG9uJ3QgcmUtYmVn
aW4gdGFwcGluZyBmb3IgZm9ybWVyIHBhbG1zIHRoYXQgaG92ZXIKU3VwcG9ydCBmb3IgTVMgU3Vy
ZmFjZSBMYXB0b3AgZm9yIEJ1c2luZXNzIDjigJlzIEVMQU4gdG91Y2hwYWQKdGVzdDogdXNlIG5h
bWVkIGludGVnZXIgZm9yIHRoZSBwYXJhbXMgb2YgdGhlIHJlY2VudGx5IGludHJvZHVjZWQgdGVz
dHMKdGVzdDogbWFrZSB0aGUgZXJyb3IgbWVzc2FnZSBmb3IgYmFkIGxpdGVzdCB0ZXN0IHBhcmFt
cyBiZXR0ZXIKbGliaW5wdXQgMS4zMy4wCmNpOiBCdW1wIHRoZSBGZWRvcmFzIHRvIDQ0LzQ1CmNs
YW5nLXRpZHk6IGV4cGxpY2l0bHkgZW5hYmxlIHNvbWUgd2lsZGNhcmQgY2hlY2tzCnF1aXJrczog
bWFyayBBcHBsZSBTUEkgaW50ZXJuYWwga2V5Ym9hcmQgYXMgaW50ZXJuYWwKdHJpYWdlLXBvbGlj
aWVzOiBhZGQgYSBidWdib3QgbGFiZWwgZm9yIHB1bnRpbmcgdG8gYSBwbHVnaW4KV2FrZSB1cCBv
dXIgZXBvbGxmZCBpZiB3ZSdyZSBlbnF1ZXVpbmcgYW4gZXZlbnQgb3V0c2lkZSBkaXNwYXRjaCgp
CkFsd2F5cyBOVUxMIG91ciBzb3VyY2VzIHdoZW4gcmVtb3ZpbmcgdGhlbQp0ZXN0OiBkaXNhYmxl
IHRhcHBpbmcgZm9yIGEgZHd0IHRlc3QKdG90ZW06IGlnbm9yZSBhIEFCU19NVF9UUkFDS0lOR19J
RCBmb3IgYW4gdW5pbml0aWFsaXplZCBzbG90CmxpYmlucHV0IDEuMzIuOTAxCnRyaWFnZS1wb2xp
Y2llczogYWRkIGFub3RoZXIgQUkgYnVnYm90IGhvb2sKdG91Y2hwYWQ6IGFkZCBhIGxlZnQvcmln
aHQvbm9uZSB0YXAgbWFwcGluZwp0b3VjaHBhZDogYXBwbHkgcGVuZGluZyB0YXAgbWFwcGluZ3Mg
YWZ0ZXIgcmVsZWFzZQpxdWlya3M6IHRhZyBJMkMga2V5Ym9hcmRzIGFzIGludGVybmFsCnF1aXJr
czogZGlzYWJsZSB3b2JibGUgZGV0ZWN0aW9uIG9uIHRoZSBBcHBsZSBNYWdpYyBUcmFja3BhZCAy
CnRlc3Q6IHNwbGl0IHRoZSBtdWx0aXRhcCBkcmFnIHRlc3RzIGludG8gdGhlaXIgb3duIGNvbGxl
Y3Rpb24KdG91Y2hwYWQ6IEFkZCBhIHNldHRpbmcgdG8gZGlzYWJsZSBtdWx0aSBmaW5nZXIgdGFw
IGFuZCBkcmFnCmRvYy91c2VyOiBkb2N1bWVudCBjbGljayBsb2NrCmV2ZGV2OiBpbXBsZW1lbnQg
Y2xpY2sgbG9jayBmb3IgcG9pbnRlciBkZXZpY2VzCkFkZCB0aGUgY2xpY2sgbG9jayBjb25maWd1
cmF0aW9uIEFQSQp0b3VjaHBhZDoga2VlcCBjaXJjdWxhciBzY3JvbGwgYSBzaW5nbGUtZmluZ2Vy
IGdlc3R1cmUKdG91Y2hwYWQ6IHNlbmQgYSBzY3JvbGwgc3RvcCBldmVudCB3aGVuIGEgY2lyY3Vs
YXIgc2Nyb2xsIGZpbmdlciBsaWZ0cwp0b3VjaHBhZDogZG9uJ3QgZHJvcCBhIGNpcmN1bGFyIHNj
cm9sbCB0b3VjaCB3aGlsZSB0YXAtdG8tY2xpY2sgaG9sZHMgaXQKdG91Y2hwYWQ6IG1lYXN1cmUg
dGhlIGNpcmN1bGFyIHNjcm9sbCByaW5nIGZyb20gdGhlIHJlYWNoYWJsZSBlZGdlCnRlc3Q6IGFk
ZCB0aGUgUGFuYXNvbmljIExldCdzIE5vdGUgQ0YtRlYxIGNpcmN1bGFyIHRvdWNocGFkCnF1aXJr
czogQWRkIFRoaW5rcGFkIFAxIEdlbjkgaGFwdGljIHRvdWNocGFkCmxpYmlucHV0OiBhYm9ydCBp
bnN0ZWFkIG9mIG92ZXJmbG93aW5nIGEgcmVmZXJlbmNlIGNvdW50CnRlc3Q6IHBhc3MgdGhlIGNh
bGxlcidzIGxvY2F0aW9uIHRvIGxpdGVzdF9hc3NlcnRfZW1wdHlfcXVldWUKdG91Y2hwYWQ6IEln
bm9yZSBmb3JtZXIgcGFsbXMgZHVyaW5nIHRhcHBpbmcgY29ycmVjbHkKdG91Y2hwYWQ6IHN5bmMg
dGhlIGN1cnJlbnQgc2xvdCBhZnRlciByZXN1bWluZyBkZXZpY2UKcXVpcmtzOiBhZGQgR2V0YWMg
VjEyMCBhbmQgUzUxMEFECnBsdWdpbjogcmVzZXQgdGhlIGRlYm91bmNlIHN0YXRlIHdoZW4gYSBk
ZXZpY2UgaXMgc3VzcGVuZGVkCnBsdWdpbjogbm90aWZ5IHBsdWdpbnMgd2hlbiBhIGRldmljZSBp
cyBzdXNwZW5kZWQgb3IgcmVzdW1lZApxdWlya3M6IGFkZCBwcmVzc3VyZSByYW5nZSBmb3IgdGhl
IEdQRCBQb2NrZXQgMyBzdHlsdXMKdGVzdDogYWRkIGxpdGVzdF9hc3NlcnRfY29uZmlnKCkgYXMg
d3JhcHBlciBmb3IgY29uZmlnIGNhbGxzCmZhbGxiYWNrOiByZXNldCBidXR0b24gc2Nyb2xsaW5n
IG9uIHN1c3BlbmQgYW5kIHNjcm9sbCBjb25maWcgY2hhbmdlcwpmYWxsYmFjazogcmVzZXQgbWlk
ZGxlIGJ1dHRvbiBlbXVsYXRpb24gd2hlbiByZXR1cm5pbmcgdG8gbmV1dHJhbCBzdGF0ZQpGaXgg
dG91Y2hwYWRfZHJhZ19jb25maWdfZW5hYmxlZGlzYWJsZSB0ZXN0CnRvb2xzOiBpbmNsdWRlIGhv
bGQgZ2VzdHVyZXMgaW4gbGliaW5wdXQgcmVjb3JkaW5ncwp0b29sczogdmFsaWRhdGUgcmVjb3Jk
ZWQgcGluY2ggcm90YXRpb24gYW5kIHNjYWxlIGFzIHNjYWxhcnMKcXVpcmtzOiBQYW5hc29uaWMg
Q0YtRlYxIE1vZGVsQ2lyY3VsYXJUb3VjaHBhZApmYWxsYmFjazogY2xlYXIgbGFzdF9od19rZXlf
bWFzayB3aGVuIHJldHVybmluZyB0byBuZXV0cmFsIHN0YXRlCmRvYy91c2VyOiBBZGQgYSBibHVy
YiByZWdhcmRpbmcgdGhlIEFJIHBvbGljeQp0b3VjaHBhZDogc3RhcnQgZnJvbSB0aGUgbGFzdCBw
b2ludCB3aGVuIHdvYmJsZSBkZXRlY3Rpb24gZW5hYmxlcyBoeXN0ZXJlc2lzCmZpbHRlcjogZGlz
YWxsb3cgdGlueSBjdXN0b20gYWNjZWwgc3RlcHMKcXVpcmtzOiBkaXNhYmxlIHRoZSBoeXN0ZXJl
c2lzIG9uIHRoZSBGcmFtZXdvcmsgTGFwdG9wIDEzIFBybyB0b3VjaHBhZApxdWlya3M6IGFkZCBB
dHRyVG91Y2hwYWRIeXN0ZXJlc2lzIHRvIGVuYWJsZSBvciBkaXNhYmxlIHRoZSBoeXN0ZXJlc2lz
CkZpeCB2YXJpb3VzIHR5cG9zCnRvdWNocGFkOiBkb24ndCBsZXQgd29iYmxlIGRldGVjdGlvbiBy
ZS1lbmFibGUgaHlzdGVyZXNpcyBkaXNhYmxlZCBieSBhIHBsdWdpbgpxdWlya3M6IFBhbmFzb25p
YyBDRi1TQzYgTW9kZWxDaXJjdWxhclRvdWNocGFkCnF1aXJrczogYWRkIEdldGFjIFg2MDAgdG91
Y2hwYWQKZmFsbGJhY2s6IG9ubHkgb2ZmZXIgcm90YXRpb24gb24gZGV2aWNlcyB3aXRoIHJlbGF0
aXZlIG1vdGlvbgp0cmlhZ2UtcG9saWNpZXM6IGFkZCBhIGJ1Z2JvdCBsYWJlbCBmb3IgbG93IGVm
Zm9ydCBBSSBpc3N1ZXMKdHJpYWdlLXBvbGljaWVzOiBhZGQgYSBidWdib3QgbWVzc2FnZSBmb3Ig
Zm9ybWF0dGluZyBmaXhlcwp0cmlhZ2UtcG9saWNpZXM6IE1ha2UgdGhlIGV4cGVjdC1tciBidWdi
b3QgbWVzc2FnZSBsZXNzIGFtYmlndW91cwpmaWx0ZXI6IGlnbm9yZSBhIHplcm8gZGVsdGEgaW4g
dGhlIGN1c3RvbSBmaWx0ZXIgYmVmb3JlIHRpbWluZyBpdApSZWplY3QgYSBOYU4gc3RlcCBvciBw
b2ludCBpbiB0aGUgY3VzdG9tIGFjY2VsZXJhdGlvbiBjb25maWcKZG9jL3VzZXI6IGN1c3RvbSBw
cm9maWxlIHNraXBzIGRwaSBub3JtYWxpemF0aW9uIGFuZCB0aGUgbXVsdGlwbGllcgpGaXggdHlw
bwpxdWlya3M6IEFkZCBxdWlya3MgZm9yIFJhemVyQmxhZGUxODIwMjYgYW5kIFJhemVyQmxhZGUx
NjIwMjYga2V5Ym9hcmRzCnF1aXJrczogYWRkIHRoZSBTdXJmYWNlIFBybyBGbGV4IEtleWJvYXJk
IHRvdWNocGFkIG92ZXIgQmx1ZXRvb3RoCnF1aXJrczogcmVtb3ZlIFJFTF9IV0hFRUwgZnJvbSB0
aGUgSG9sdGVrIDA0RDk6QTA5RiBrZXlib2FyZCBub2RlCnF1aXJrczogc3lzdGVtLXBhbmFzb25p
YzogYWRkIENGLVNWOCB0b3VjaHBhZApldmRldjogcmVsZWFzZSBrZXlzIGJlZm9yZSBub3RpZnlp
bmcgcGFpcmVkIGRldmljZXMgb2Ygc3VzcGVuc2lvbgpbUEFUQ0hdIENhbWVyYTogYWRkIHN1cHBv
cnQgZm9yIHRoZSBjYW1lcmEgbGVucyBjb3ZlciBzd2l0Y2gKcXVpcmtzOiB0cmFpbGluZyBuZXds
aW5lIHRvIDUwLXN5c3RlbS1zYW1zdW5nLnF1aXJrcwpxdWlya3M6IGFkZCA1MC1zeXN0ZW0tc2Ft
c3VuZy5xdWlya3MKbWVzb24uYnVpbGQ6IG9ubHkgdGFrZSB0aGUgdmVyc2lvbiBmcm9tIGxpYmlu
cHV0J3Mgb3duIGdpdCByZXBvc2l0b3J5CnRvb2xzL3JlY29yZDogcmVjb3JkIHRoZSBJRF9JTlRF
R1JBVElPTiBwcm9wZXJ0eSBpbiB0aGUgb3V0cHV0Ci0tLQogLi4uL3dheWxhbmQve2xpYmlucHV0
XzEuMzIuMC5iYiA9PiBsaWJpbnB1dF8xLjMzLjEuYmJ9ICAgICAgICAgIHwgMiArLQogMSBmaWxl
IGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pCiByZW5hbWUgbWV0YS9yZWNp
cGVzLWdyYXBoaWNzL3dheWxhbmQve2xpYmlucHV0XzEuMzIuMC5iYiA9PiBsaWJpbnB1dF8xLjMz
LjEuYmJ9ICg5NyUpCgpkaWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLWdyYXBoaWNzL3dheWxhbmQv
bGliaW5wdXRfMS4zMi4wLmJiIGIvbWV0YS9yZWNpcGVzLWdyYXBoaWNzL3dheWxhbmQvbGliaW5w
dXRfMS4zMy4xLmJiCnNpbWlsYXJpdHkgaW5kZXggOTclCnJlbmFtZSBmcm9tIG1ldGEvcmVjaXBl
cy1ncmFwaGljcy93YXlsYW5kL2xpYmlucHV0XzEuMzIuMC5iYgpyZW5hbWUgdG8gbWV0YS9yZWNp
cGVzLWdyYXBoaWNzL3dheWxhbmQvbGliaW5wdXRfMS4zMy4xLmJiCmluZGV4IGI3YzRlNjMyYjMu
LmFmMGFlNTk3YTMgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1ncmFwaGljcy93YXlsYW5kL2xp
YmlucHV0XzEuMzIuMC5iYgorKysgYi9tZXRhL3JlY2lwZXMtZ3JhcGhpY3Mvd2F5bGFuZC9saWJp
bnB1dF8xLjMzLjEuYmIKQEAgLTE1LDcgKzE1LDcgQEAgREVQRU5EUyA9ICJsaWJldmRldiB1ZGV2
IgogU1JDX1VSSSA9ICJnaXQ6Ly9naXRsYWIuZnJlZWRlc2t0b3Aub3JnL2xpYmlucHV0L2xpYmlu
cHV0LmdpdDtwcm90b2NvbD1odHRwczticmFuY2g9bWFpbjt0YWc9JHtQVn0gXAogICAgICAgICAg
ICBmaWxlOi8vcnVuLXB0ZXN0IFwKICAgICAgICAgICAgIgotU1JDUkVWID0gIjVjZjgzM2I1NzJm
NWEzMzY2Mzg4OGRhMzIxZGNlMGJhMWFiZDgyYTIiCitTUkNSRVYgPSAiNzRmMTMyNTYyNGU3NDM3
ZGY1NDg4MjFhMzc1NGI1OGM1ZTlkMjQzZCIKIAogVVBTVFJFQU1fQ0hFQ0tfR0lUVEFHUkVHRVgg
PSAiKD9QPHB2ZXI+XGQrXC5cZCtcLig/ITlcZCspXGQrKSIKIAotLSAKMi40Ny4xCgo=

--===============2243109331536093846==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/libinput: PV changed from "1.32.0" to "1.33.1"
packages/x86-64-v3-poky-linux/libinput: SRC_URI changed from "git://gitlab.freedesktop.org/libinput/libinput.git;protocol=https;branch=main;tag=1.32.0 file://run-ptest" to "git://gitlab.freedesktop.org/libinput/libinput.git;protocol=https;branch=main;tag=1.33.1 file://run-ptest"
packages/x86-64-v3-poky-linux/libinput: PKGV changed from 1.32.0 [default] to 1.33.1 [default]
packages/x86-64-v3-poky-linux/libinput/libinput-bin: PV changed from "1.32.0" to "1.33.1"
packages/x86-64-v3-poky-linux/libinput/libinput-bin: PKGSIZE changed from 67848 to 76040 (+12%)
packages/x86-64-v3-poky-linux/libinput/libinput-bin: PKGV changed from 1.32.0 [default] to 1.33.1 [default]
packages/x86-64-v3-poky-linux/libinput/libinput-dbg: PV changed from "1.32.0" to "1.33.1"
packages/x86-64-v3-poky-linux/libinput/libinput-dbg: PKGSIZE changed from 9321864 to 9807784 (+5%)
packages/x86-64-v3-poky-linux/libinput/libinput-dbg: PKGV changed from 1.32.0 [default] to 1.33.1 [default]
packages/x86-64-v3-poky-linux/libinput/libinput-dev: PV changed from "1.32.0" to "1.33.1"
packages/x86-64-v3-poky-linux/libinput/libinput-dev: PKGSIZE changed from 245377 to 264151 (+8%)
packages/x86-64-v3-poky-linux/libinput/libinput-dev: PKGV changed from 1.32.0 [default] to 1.33.1 [default]
packages/x86-64-v3-poky-linux/libinput/libinput-doc: PV changed from "1.32.0" to "1.33.1"
packages/x86-64-v3-poky-linux/libinput/libinput-doc: PKGSIZE changed from 49842 to 50573 (+1%)
packages/x86-64-v3-poky-linux/libinput/libinput-doc: PKGV changed from 1.32.0 [default] to 1.33.1 [default]
packages/x86-64-v3-poky-linux/libinput/libinput-locale: PV changed from "1.32.0" to "1.33.1"
packages/x86-64-v3-poky-linux/libinput/libinput-locale: PKGV changed from 1.32.0 [default] to 1.33.1 [default]
packages/x86-64-v3-poky-linux/libinput/libinput-ptest: PV changed from "1.32.0" to "1.33.1"
packages/x86-64-v3-poky-linux/libinput/libinput-ptest: PKGSIZE changed from 1262710 to 1364870 (+8%)
packages/x86-64-v3-poky-linux/libinput/libinput-ptest: PKGV changed from 1.32.0 [default] to 1.33.1 [default]
packages/x86-64-v3-poky-linux/libinput/libinput-src: PV changed from "1.32.0" to "1.33.1"
packages/x86-64-v3-poky-linux/libinput/libinput-src: FILELIST: directory renamed /usr/src/debug/libinput/1.32.0/include/linux/linux -> /usr/src/debug/libinput/1.33.1/include/linux/linux, directory renamed /usr/src/debug/libinput/1.32.0/udev -> /usr/src/debug/libinput/1.33.1/udev, directory renamed /usr/src/debug/libinput/1.32.0/tools -> /usr/src/debug/libinput/1.33.1/tools, directory renamed /usr/src/debug/libinput/1.32.0/include/valgrind -> /usr/src/debug/libinput/1.33.1/include/valgrind, removed "/usr/src/debug/libinput/1.32.0/test/litest-device-asus-rog-gladius.c /usr/src/debug/libinput/1.32.0/test/litest-device-wacom-intuos5-pen.c /usr/src/debug/libinput/1.32.0/test/litest-device-absinfo-override.c /usr/src/debug/libinput/1.32.0/test/litest-device-wacom-cintiq-24hdt-pad.c /usr/src/debug/libinput/1.32.0/test/litest-device-synaptics-st.c /usr/src/debug/libinput/1.32.0/src/util-range.h /usr/src/debug/libinput/1.32.0/test/litest-device-touchscreen-fuzz.c /usr/src/debug/libinput/1.32.
 0/test/litest-device-synaptics-x220.c /usr/src/debug/libinput/1.32.0/test/litest-device-synaptics-rmi4.c /usr/src/debug/libinput/1.32.0/test/litest-device-synaptics-t440.c /usr/src/debug/libinput/1.32.0/test/test-trackball.c /usr/src/debug/libinput/1.32.0/test/test-pointer.c /usr/src/debug/libinput/1.32.0/test/test-gestures.c /usr/src/debug/libinput/1.32.0/test/litest-device-qemu-usb-tablet.c /usr/src/debug/libinput/1.32.0/test/litest-device-wacom-ekr.c /usr/src/debug/libinput/1.32.0/src/filter-private.h /usr/src/debug/libinput/1.32.0/test/litest-device-ploopy-pavonis-stylus.c /usr/src/debug/libinput/1.32.0/test/litest-device-wacom-bamboo-16fg-pen.c /usr/src/debug/libinput/1.32.0/src/libinput-versionsort.h /usr/src/debug/libinput/1.32.0/test/test-touchpad-tap.c /usr/src/debug/libinput/1.32.0/src/libinput-plugin-button-debounce.c /usr/src/debug/libinput/1.32.0/test/litest-device-calibrated-touchscreen.c /usr/src/debug/libinput/1.32.0/test/litest-device-generic-usb-touchpad.c /usr/src
 /debug/libinput/1.32.0/test/litest-device-generic-singletouch.c /usr/src/debug/libinput/1.32.0/test/litest-device-wacom-bamboo-2fg-finger.c /usr/src/debug/libinput/1.32.0/src/libinput-plugin-button-debounce.h /usr/src/debug/libinput/1.32.0/test/litest-device-wacom-cintiq-pro-16-finger.c /usr/src/debug/libinput/1.32.0/test/litest-device-mouse-wheel-tilt.c /usr/src/debug/libinput/1.32.0/test/litest-device-wacom-cintiq-pro-16-pad.c /usr/src/debug/libinput/1.32.0/test/test-totem.c /usr/src/debug/libinput/1.32.0/src/libinput-log.h /usr/src/debug/libinput/1.32.0/src/util-mem.h /usr/src/debug/libinput/1.32.0/test/litest-device-elantech-touchpad.c /usr/src/debug/libinput/1.32.0/test/litest-device-ignored-mouse.c /usr/src/debug/libinput/1.32.0/test/test-trackpoint.c /usr/src/debug/libinput/1.32.0/test/test-touchpad-buttons.c /usr/src/debug/libinput/1.32.0/test/litest-device-wacom-isdv4-524c-pen.c /usr/src/debug/libinput/1.32.0/test/litest-device-atmel-hover.c /usr/src/debug/libinput/1.32.0/s
 rc/filter-custom.c /usr/src/debug/libinput/1.32.0/src/filter-tablet.c /usr/src/debug/libinput/1.32.0/test/litest-device-wacom-cintiq-24hd-pen.c /usr/src/debug/libinput/1.32.0/test/litest-device-mouse-roccat.c /usr/src/debug/libinput/1.32.0/src/evdev-mt-touchpad-circular-scroll.c /usr/src/debug/libinput/1.32.0/test/litest-device-mouse-ps2.c /usr/src/debug/libinput/1.32.0/src/evdev-mt-touchpad.c /usr/src/debug/libinput/1.32.0/test/test-touchpad.c /usr/src/debug/libinput/1.32.0/test/litest-device-alps-semi-mt.c /usr/src/debug/libinput/1.32.0/test/litest-device-alps-3fg.c /usr/src/debug/libinput/1.32.0/src/evdev-mt-touchpad.h /usr/src/debug/libinput/1.32.0/test/litest-device-mouse-low-dpi.c /usr/src/debug/libinput/1.32.0/test/litest-device-mouse.c /usr/src/debug/libinput/1.32.0/test/litest-device-ms-nano-transceiver-mouse.c /usr/src/debug/libinput/1.32.0/src/util-strings.c /usr/src/debug/libinput/1.32.0/test/litest-device-keyboard-quirked.c /usr/src/debug/libinput/1.32.0/src/evdev-table
 t-pad-leds.c /usr/src/debug/libinput/1.32.0/test/litest-main.c /usr/src/debug/libinput/1.32.0/src/util-strings.h /usr/src/debug/libinput/1.32.0/src/udev-seat.h /usr/src/debug/libinput/1.32.0/test/litest-runner.c /usr/src/debug/libinput/1.32.0/test/litest.c /usr/src/debug/libinput/1.32.0/test/litest-runner.h /usr/src/debug/libinput/1.32.0/src/path-seat.c /usr/src/debug/libinput/1.32.0/src/udev-seat.c /usr/src/debug/libinput/1.32.0/test/litest.h /usr/src/debug/libinput/1.32.0/test/litest-device-uclogic-tablet.c /usr/src/debug/libinput/1.32.0/src/evdev-tablet-pad.c /usr/src/debug/libinput/1.32.0/src/util-list.h /usr/src/debug/libinput/1.32.0/test/litest-device-dell-canvas-totem-touch.c /usr/src/debug/libinput/1.32.0/test/litest-device-ms-surface-cover.c /usr/src/debug/libinput/1.32.0/src/libinput-private-config.c /usr/src/debug/libinput/1.32.0/src/evdev-tablet-pad.h /usr/src/debug/libinput/1.32.0/src/util-list.c /usr/src/debug/libinput/1.32.0/test/litest-device-gpio-keys.c /usr/src/deb
 ug/libinput/1.32.0/src/libinput-private-config.h /usr/src/debug/libinput/1.32.0/src/evdev-mt-touchpad-thumb.c /usr/src/debug/libinput/1.32.0/src/evdev-frame.h /usr/src/debug/libinput/1.32.0/test/litest-device-sony-vaio-keys.c /usr/src/debug/libinput/1.32.0/test/litest-device-trackpoint.c /usr/src/debug/libinput/1.32.0/src/filter-flat.c /usr/src/debug/libinput/1.32.0/test/litest-device-mouse-wheel-click-angle.c /usr/src/debug/libinput/1.32.0/test/litest-device-wacom-hid4800-pen.c /usr/src/debug/libinput/1.32.0/src/libinput-plugin-tablet-double-tool.c /usr/src/debug/libinput/1.32.0/src/libinput-plugin-tablet-forced-tool.c /usr/src/debug/libinput/1.32.0/test/litest-device-touch-screen.c /usr/src/debug/libinput/1.32.0/test/litest-device-yubikey.c /usr/src/debug/libinput/1.32.0/test/litest-device-synaptics-hover.c /usr/src/debug/libinput/1.32.0/src/libinput-plugin-tablet-double-tool.h /usr/src/debug/libinput/1.32.0/src/libinput-plugin-tablet-forced-tool.h /usr/src/debug/libinput/1.32.0/s
 rc/libinput-util.h /usr/src/debug/libinput/1.32.0/test/test-touch.c /usr/src/debug/libinput/1.32.0/src/evdev.c /usr/src/debug/libinput/1.32.0/src/timer.c /usr/src/debug/libinput/1.32.0/src/builddir.h /usr/src/debug/libinput/1.32.0/src/util-backtrace.h /usr/src/debug/libinput/1.32.0/src/evdev-mt-touchpad-gestures.c /usr/src/debug/libinput/1.32.0/src/evdev.h /usr/src/debug/libinput/1.32.0/src/timer.h /usr/src/debug/libinput/1.32.0/src/libinput-plugin-mouse-wheel-lowres.c /usr/src/debug/libinput/1.32.0/src/libinput-plugin.c /usr/src/debug/libinput/1.32.0/src/util-time.h /usr/src/debug/libinput/1.32.0/test/test-device.c /usr/src/debug/libinput/1.32.0/test/test-tablet.c /usr/src/debug/libinput/1.32.0/src/libinput-plugin-mouse-wheel-lowres.h /usr/src/debug/libinput/1.32.0/src/libinput-plugin.h /usr/src/debug/libinput/1.32.0/test/litest-device-wacom-isdv4-e6-pen.c /usr/src/debug/libinput/1.32.0/test/litest-device-alps-dualpoint.c /usr/src/debug/libinput/1.32.0/test/litest-device-wacom-isdv
 4-e6-finger.c /usr/src/debug/libinput/1.32.0/src/evdev-middle-button.c /usr/src/debug/libinput/1.32.0/test/litest-device-bcm5974.c /usr/src/debug/libinput/1.32.0/test/litest-device-keyboard-razer-blade-stealth.c /usr/src/debug/libinput/1.32.0/test/litest-device-wacom-cintiq-pro-16-pen.c /usr/src/debug/libinput/1.32.0/test/test-udev.c /usr/src/debug/libinput/1.32.0/test/test-utils.c /usr/src/debug/libinput/1.32.0/test/litest-device-apple-internal-keyboard.c /usr/src/debug/libinput/1.32.0/src/util-input-event.h /usr/src/debug/libinput/1.32.0/src/quirks.h /usr/src/debug/libinput/1.32.0/test/test-misc.c /usr/src/debug/libinput/1.32.0/src/evdev-totem.c /usr/src/debug/libinput/1.32.0/test/litest-device-logitech-media-keyboard-elite.c /usr/src/debug/libinput/1.32.0/test/litest-device-xen-virtual-pointer.c /usr/src/debug/libinput/1.32.0/src/quirks.c /usr/src/debug/libinput/1.32.0/src/util-stringbuf.h /usr/src/debug/libinput/1.32.0/test/litest-device-aiptek-tablet.c /usr/src/debug/libinput/1
 .32.0/test/litest-device-wacom-cintiq-12wx-pen.c /usr/src/debug/libinput/1.32.0/test/litest-device-waltop-tablet.c /usr/src/debug/libinput/1.32.0/test/litest-device-acer-hawaii-touchpad.c /usr/src/debug/libinput/1.32.0/src/util-multivalue.h /usr/src/debug/libinput/1.32.0/src/util-ratelimit.c /usr/src/debug/libinput/1.32.0/test/test-pad.c /usr/src/debug/libinput/1.32.0/src/util-ratelimit.h /usr/src/debug/libinput/1.32.0/src/evdev-plugin.h /usr/src/debug/libinput/1.32.0/src/evdev-tablet.h /usr/src/debug/libinput/1.32.0/test/test-log.c /usr/src/debug/libinput/1.32.0/test/litest-device-tablet-rel-dial.c /usr/src/debug/libinput/1.32.0/src/evdev-plugin.c /usr/src/debug/libinput/1.32.0/src/evdev-tablet.c /usr/src/debug/libinput/1.32.0/test/litest-device-keyboard-all-codes.c /usr/src/debug/libinput/1.32.0/test/litest-device-keyboard.c /usr/src/debug/libinput/1.32.0/test/litest-device-wacom-bamboo-2fg-pad.c /usr/src/debug/libinput/1.32.0/test/litest-device-tablet-doubledial.c /usr/src/debug/
 libinput/1.32.0/test/test-path.c /usr/src/debug/libinput/1.32.0/test/litest-device-generic-pressurepad.c /usr/src/debug/libinput/1.32.0/test/litest-device-lenovo-scrollpoint.c /usr/src/debug/libinput/1.32.0/test/litest-device-tablet-mode-switch.c /usr/src/debug/libinput/1.32.0/test/litest-device-keypad-slide-switch.c /usr/src/debug/libinput/1.32.0/test/litest-device-synaptics-i2c.c /usr/src/debug/libinput/1.32.0/src/evdev-fallback.h /usr/src/debug/libinput/1.32.0/src/evdev-mt-touchpad-buttons.c /usr/src/debug/libinput/1.32.0/src/evdev-fallback.c /usr/src/debug/libinput/1.32.0/src/util-bits.h /usr/src/debug/libinput/1.32.0/test/litest-device-acer-hawaii-keyboard.c /usr/src/debug/libinput/1.32.0/test/litest-device-mouse-wheel-click-count.c /usr/src/debug/libinput/1.32.0/test/litest-device-panasonic-cf-sv1.c /usr/src/debug/libinput/1.32.0/test/litest-device-synaptics-x1-carbon-3rd.c /usr/src/debug/libinput/1.32.0/src/libinput-private.h /usr/src/debug/libinput/1.32.0/src/libinput-plugin
 -mtdev.h /usr/src/debug/libinput/1.32.0/src/util-files.h /usr/src/debug/libinput/1.32.0/src/filter-trackpoint.c /usr/src/debug/libinput/1.32.0/src/libinput.c /usr/src/debug/libinput/1.32.0/test/litest-device-touchpad-palm-threshold-zero.c /usr/src/debug/libinput/1.32.0/test/litest-device-wacom-bamboo-2fg-pen.c /usr/src/debug/libinput/1.32.0/src/util-files.c /usr/src/debug/libinput/1.32.0/src/libinput-plugin-mtdev.c /usr/src/debug/libinput/1.32.0/test/litest-device-magic-trackpad.c /usr/src/debug/libinput/1.32.0/test/litest-device-wacom-calibrated-tablet.c /usr/src/debug/libinput/1.32.0/test/litest-device-wacom-cintiq-13hdt-finger.c /usr/src/debug/libinput/1.32.0/src/libinput.h /usr/src/debug/libinput/1.32.0/test/litest-int.h /usr/src/debug/libinput/1.32.0/test/litest-device-elan-tablet.c /usr/src/debug/libinput/1.32.0/test/litest-device-mouse-wheel-hires-disabled.c /usr/src/debug/libinput/1.32.0/test/litest-device-huion-pentablet.c /usr/src/debug/libinput/1.32.0/test/litest-device-a
 nker-mouse-kbd.c /usr/src/debug/libinput/1.32.0/src/filter.h /usr/src/debug/libinput/1.32.0/test/litest-device-hp-wmi-hotkeys.c /usr/src/debug/libinput/1.32.0/test/litest-device-huion-q620m-dial.c /usr/src/debug/libinput/1.32.0/test/litest-device-thinkpad-extrabuttons.c /usr/src/debug/libinput/1.32.0/test/litest-device-wacom-intuos3-pad.c /usr/src/debug/libinput/1.32.0/test/litest-device-wacom-intuos5-pad.c /usr/src/debug/libinput/1.32.0/test/litest-device-wheel-only.c /usr/src/debug/libinput/1.32.0/test/litest-device-apple-appletouch.c /usr/src/debug/libinput/1.32.0/test/test-keyboard.c /usr/src/debug/libinput/1.32.0/test/litest-device-lid-switch.c /usr/src/debug/libinput/1.32.0/src/filter.c /usr/src/debug/libinput/1.32.0/src/libinput-plugin-tablet-proximity-timer.h /usr/src/debug/libinput/1.32.0/test/litest-device-logitech-trackball.c /usr/src/debug/libinput/1.32.0/test/litest-device-keyboard-razer-blade-stealth-videoswitch.c /usr/src/debug/libinput/1.32.0/src/libinput-plugin-tabl
 et-proximity-timer.c /usr/src/debug/libinput/1.32.0/test/litest-device-keyboard-razer-blackwidow.c /usr/src/debug/libinput/1.32.0/src/evdev-mt-touchpad-tap.c /usr/src/debug/libinput/1.32.0/test/litest-device-protocol-a-touch-screen.c /usr/src/debug/libinput/1.32.0/test/litest-device-vmware-virtual-usb-mouse.c /usr/src/debug/libinput/1.32.0/src/libinput-plugin-tablet-eraser-button.h /usr/src/debug/libinput/1.32.0/src/libinput-plugin-tablet-eraser-button.c /usr/src/debug/libinput/1.32.0/test/litest-device-wacom-intuos5-finger.c /usr/src/debug/libinput/1.32.0/src/util-matrix.h /usr/src/debug/libinput/1.32.0/src/libinput-plugin-system.h /usr/src/debug/libinput/1.32.0/test/litest-device-wacom-mobilestudio-pro-pad.c /usr/src/debug/libinput/1.32.0/src/libinput-plugin-mouse-wheel.c /usr/src/debug/libinput/1.32.0/src/libinput-feature.h /usr/src/debug/libinput/1.32.0/test/litest-device-synaptics-phantomclicks.c /usr/src/debug/libinput/1.32.0/src/util-prop-parsers.h /usr/src/debug/libinput/1.3
 2.0/src/libinput-plugin-mouse-wheel.h /usr/src/debug/libinput/1.32.0/src/util-prop-parsers.c /usr/src/debug/libinput/1.32.0/src/filter-touchpad-flat.c /usr/src/debug/libinput/1.32.0/src/filter-touchpad-x230.c /usr/src/debug/libinput/1.32.0/test/litest-device-synaptics-pressurepad.c /usr/src/debug/libinput/1.32.0/src/filter-mouse.c /usr/src/debug/libinput/1.32.0/test/litest-device-wacom-cintiq-13hdt-pad.c /usr/src/debug/libinput/1.32.0/test/litest-device-wacom-cintiq-13hdt-pen.c /usr/src/debug/libinput/1.32.0/test/litest-device-generic-usb-keyboard.c /usr/src/debug/libinput/1.32.0/test/litest-device-nexus4-touch-screen.c /usr/src/debug/libinput/1.32.0/test/litest-device-touchscreen-mt-tool.c /usr/src/debug/libinput/1.32.0/test/litest-device-touchscreen-invalid-range.c /usr/src/debug/libinput/1.32.0/src/filter-low-dpi.c /usr/src/debug/libinput/1.32.0/test/test-quirks.c /usr/src/debug/libinput/1.32.0/test/test-switch.c /usr/src/debug/libinput/1.32.0/test/litest-device-dell-canvas-totem
 .c /usr/src/debug/libinput/1.32.0/src/filter-touchpad.c /usr/src/debug/libinput/1.32.0/src/util-libinput.c /usr/src/debug/libinput/1.32.0/test/litest-device-apple-magicmouse.c /usr/src/debug/libinput/1.32.0/src/util-libinput.h /usr/src/debug/libinput/1.32.0/test/litest-device-mouse-virtual.c /usr/src/debug/libinput/1.32.0/src/filter-trackpoint-flat.c /usr/src/debug/libinput/1.32.0/src/util-udev.h /usr/src/debug/libinput/1.32.0/test/litest-device-wacom-isdv4-4200-pen.c /usr/src/debug/libinput/1.32.0/test/litest-device-cyborg-rat-5.c /usr/src/debug/libinput/1.32.0/src/evdev-mt-touchpad-edge-scroll.c /usr/src/debug/libinput/1.32.0/test/litest-device-format-string.c /usr/src/debug/libinput/1.32.0/test/litest-device-lid-switch-surface3.c", added "/usr/src/debug/libinput/1.33.1/test/litest-device-asus-rog-gladius.c /usr/src/debug/libinput/1.33.1/test/litest-device-wacom-intuos5-pen.c /usr/src/debug/libinput/1.33.1/test/litest-device-absinfo-override.c /usr/src/debug/libinput/1.33.1/test/l
 itest-device-wacom-cintiq-24hdt-pad.c /usr/src/debug/libinput/1.33.1/test/test-click-lock.c /usr/src/debug/libinput/1.33.1/test/litest-device-synaptics-st.c /usr/src/debug/libinput/1.33.1/src/util-range.h /usr/src/debug/libinput/1.33.1/test/litest-device-touchscreen-fuzz.c /usr/src/debug/libinput/1.33.1/test/litest-device-synaptics-x220.c /usr/src/debug/libinput/1.33.1/test/litest-device-synaptics-rmi4.c /usr/src/debug/libinput/1.33.1/test/litest-device-synaptics-t440.c /usr/src/debug/libinput/1.33.1/test/test-trackball.c /usr/src/debug/libinput/1.33.1/test/test-pointer.c /usr/src/debug/libinput/1.33.1/test/test-gestures.c /usr/src/debug/libinput/1.33.1/test/litest-device-qemu-usb-tablet.c /usr/src/debug/libinput/1.33.1/test/litest-device-wacom-ekr.c /usr/src/debug/libinput/1.33.1/src/filter-private.h /usr/src/debug/libinput/1.33.1/test/litest-device-ploopy-pavonis-stylus.c /usr/src/debug/libinput/1.33.1/test/litest-device-wacom-bamboo-16fg-pen.c /usr/src/debug/libinput/1.33.1/src/l
 ibinput-versionsort.h /usr/src/debug/libinput/1.33.1/test/test-touchpad-tap.c /usr/src/debug/libinput/1.33.1/src/libinput-plugin-button-debounce.c /usr/src/debug/libinput/1.33.1/test/litest-device-calibrated-touchscreen.c /usr/src/debug/libinput/1.33.1/test/litest-device-generic-usb-touchpad.c /usr/src/debug/libinput/1.33.1/test/litest-device-generic-singletouch.c /usr/src/debug/libinput/1.33.1/test/litest-device-wacom-bamboo-2fg-finger.c /usr/src/debug/libinput/1.33.1/src/libinput-plugin-button-debounce.h /usr/src/debug/libinput/1.33.1/test/litest-device-wacom-cintiq-pro-16-finger.c /usr/src/debug/libinput/1.33.1/test/litest-device-mouse-wheel-tilt.c /usr/src/debug/libinput/1.33.1/test/litest-device-wacom-cintiq-pro-16-pad.c /usr/src/debug/libinput/1.33.1/test/test-totem.c /usr/src/debug/libinput/1.33.1/src/libinput-log.h /usr/src/debug/libinput/1.33.1/src/util-mem.h /usr/src/debug/libinput/1.33.1/test/litest-device-elantech-touchpad.c /usr/src/debug/libinput/1.33.1/test/litest-dev
 ice-ignored-mouse.c /usr/src/debug/libinput/1.33.1/test/test-trackpoint.c /usr/src/debug/libinput/1.33.1/test/test-touchpad-buttons.c /usr/src/debug/libinput/1.33.1/test/litest-device-wacom-isdv4-524c-pen.c /usr/src/debug/libinput/1.33.1/test/litest-device-atmel-hover.c /usr/src/debug/libinput/1.33.1/src/filter-custom.c /usr/src/debug/libinput/1.33.1/src/filter-tablet.c /usr/src/debug/libinput/1.33.1/test/litest-device-wacom-cintiq-24hd-pen.c /usr/src/debug/libinput/1.33.1/test/litest-device-mouse-roccat.c /usr/src/debug/libinput/1.33.1/src/evdev-mt-touchpad-circular-scroll.c /usr/src/debug/libinput/1.33.1/test/litest-device-mouse-ps2.c /usr/src/debug/libinput/1.33.1/src/evdev-mt-touchpad.c /usr/src/debug/libinput/1.33.1/test/test-touchpad.c /usr/src/debug/libinput/1.33.1/test/litest-device-alps-semi-mt.c /usr/src/debug/libinput/1.33.1/test/litest-device-alps-3fg.c /usr/src/debug/libinput/1.33.1/src/evdev-mt-touchpad.h /usr/src/debug/libinput/1.33.1/test/litest-device-mouse-low-dpi.
 c /usr/src/debug/libinput/1.33.1/test/litest-device-mouse.c /usr/src/debug/libinput/1.33.1/test/litest-device-ms-nano-transceiver-mouse.c /usr/src/debug/libinput/1.33.1/src/util-strings.c /usr/src/debug/libinput/1.33.1/test/litest-device-keyboard-quirked.c /usr/src/debug/libinput/1.33.1/src/evdev-tablet-pad-leds.c /usr/src/debug/libinput/1.33.1/test/litest-main.c /usr/src/debug/libinput/1.33.1/src/util-strings.h /usr/src/debug/libinput/1.33.1/src/udev-seat.h /usr/src/debug/libinput/1.33.1/test/litest-runner.c /usr/src/debug/libinput/1.33.1/test/litest.c /usr/src/debug/libinput/1.33.1/test/litest-runner.h /usr/src/debug/libinput/1.33.1/src/path-seat.c /usr/src/debug/libinput/1.33.1/src/udev-seat.c /usr/src/debug/libinput/1.33.1/test/litest.h /usr/src/debug/libinput/1.33.1/test/litest-device-uclogic-tablet.c /usr/src/debug/libinput/1.33.1/src/evdev-tablet-pad.c /usr/src/debug/libinput/1.33.1/src/util-list.h /usr/src/debug/libinput/1.33.1/test/litest-device-dell-canvas-totem-touch.c /u
 sr/src/debug/libinput/1.33.1/test/litest-device-ms-surface-cover.c /usr/src/debug/libinput/1.33.1/src/libinput-private-config.c /usr/src/debug/libinput/1.33.1/src/evdev-tablet-pad.h /usr/src/debug/libinput/1.33.1/src/util-list.c /usr/src/debug/libinput/1.33.1/test/litest-device-gpio-keys.c /usr/src/debug/libinput/1.33.1/src/libinput-private-config.h /usr/src/debug/libinput/1.33.1/src/evdev-mt-touchpad-thumb.c /usr/src/debug/libinput/1.33.1/src/evdev-frame.h /usr/src/debug/libinput/1.33.1/test/litest-device-sony-vaio-keys.c /usr/src/debug/libinput/1.33.1/test/litest-device-trackpoint.c /usr/src/debug/libinput/1.33.1/src/filter-flat.c /usr/src/debug/libinput/1.33.1/test/litest-device-mouse-wheel-click-angle.c /usr/src/debug/libinput/1.33.1/test/litest-device-wacom-hid4800-pen.c /usr/src/debug/libinput/1.33.1/src/libinput-plugin-tablet-double-tool.c /usr/src/debug/libinput/1.33.1/src/libinput-plugin-tablet-forced-tool.c /usr/src/debug/libinput/1.33.1/test/litest-device-touch-screen.c /
 usr/src/debug/libinput/1.33.1/test/litest-device-yubikey.c /usr/src/debug/libinput/1.33.1/test/litest-device-synaptics-hover.c /usr/src/debug/libinput/1.33.1/src/libinput-plugin-tablet-double-tool.h /usr/src/debug/libinput/1.33.1/src/libinput-plugin-tablet-forced-tool.h /usr/src/debug/libinput/1.33.1/src/libinput-util.h /usr/src/debug/libinput/1.33.1/test/test-touch.c /usr/src/debug/libinput/1.33.1/src/evdev.c /usr/src/debug/libinput/1.33.1/src/timer.c /usr/src/debug/libinput/1.33.1/src/builddir.h /usr/src/debug/libinput/1.33.1/src/util-backtrace.h /usr/src/debug/libinput/1.33.1/src/evdev-mt-touchpad-gestures.c /usr/src/debug/libinput/1.33.1/src/evdev.h /usr/src/debug/libinput/1.33.1/src/timer.h /usr/src/debug/libinput/1.33.1/src/libinput-plugin-mouse-wheel-lowres.c /usr/src/debug/libinput/1.33.1/src/libinput-plugin.c /usr/src/debug/libinput/1.33.1/src/util-time.h /usr/src/debug/libinput/1.33.1/test/test-device.c /usr/src/debug/libinput/1.33.1/test/test-tablet.c /usr/src/debug/libin
 put/1.33.1/src/libinput-plugin-mouse-wheel-lowres.h /usr/src/debug/libinput/1.33.1/src/libinput-plugin.h /usr/src/debug/libinput/1.33.1/test/litest-device-wacom-isdv4-e6-pen.c /usr/src/debug/libinput/1.33.1/test/litest-device-alps-dualpoint.c /usr/src/debug/libinput/1.33.1/test/litest-device-wacom-isdv4-e6-finger.c /usr/src/debug/libinput/1.33.1/src/evdev-middle-button.c /usr/src/debug/libinput/1.33.1/test/litest-device-bcm5974.c /usr/src/debug/libinput/1.33.1/test/litest-device-keyboard-razer-blade-stealth.c /usr/src/debug/libinput/1.33.1/test/litest-device-wacom-cintiq-pro-16-pen.c /usr/src/debug/libinput/1.33.1/test/test-udev.c /usr/src/debug/libinput/1.33.1/test/test-utils.c /usr/src/debug/libinput/1.33.1/test/litest-device-apple-internal-keyboard.c /usr/src/debug/libinput/1.33.1/src/util-input-event.h /usr/src/debug/libinput/1.33.1/src/quirks.h /usr/src/debug/libinput/1.33.1/test/test-misc.c /usr/src/debug/libinput/1.33.1/src/evdev-totem.c /usr/src/debug/libinput/1.33.1/test/li
 test-device-logitech-media-keyboard-elite.c /usr/src/debug/libinput/1.33.1/test/litest-device-xen-virtual-pointer.c /usr/src/debug/libinput/1.33.1/src/quirks.c /usr/src/debug/libinput/1.33.1/src/util-stringbuf.h /usr/src/debug/libinput/1.33.1/test/litest-device-aiptek-tablet.c /usr/src/debug/libinput/1.33.1/test/litest-device-wacom-cintiq-12wx-pen.c /usr/src/debug/libinput/1.33.1/test/litest-device-waltop-tablet.c /usr/src/debug/libinput/1.33.1/test/litest-device-acer-hawaii-touchpad.c /usr/src/debug/libinput/1.33.1/src/util-multivalue.h /usr/src/debug/libinput/1.33.1/src/util-ratelimit.c /usr/src/debug/libinput/1.33.1/test/test-pad.c /usr/src/debug/libinput/1.33.1/src/util-ratelimit.h /usr/src/debug/libinput/1.33.1/src/evdev-plugin.h /usr/src/debug/libinput/1.33.1/src/evdev-tablet.h /usr/src/debug/libinput/1.33.1/test/test-log.c /usr/src/debug/libinput/1.33.1/test/litest-device-tablet-rel-dial.c /usr/src/debug/libinput/1.33.1/src/evdev-plugin.c /usr/src/debug/libinput/1.33.1/src/ev
 dev-tablet.c /usr/src/debug/libinput/1.33.1/test/litest-device-keyboard-all-codes.c /usr/src/debug/libinput/1.33.1/test/litest-device-keyboard.c /usr/src/debug/libinput/1.33.1/test/litest-device-wacom-bamboo-2fg-pad.c /usr/src/debug/libinput/1.33.1/test/litest-device-tablet-doubledial.c /usr/src/debug/libinput/1.33.1/test/test-path.c /usr/src/debug/libinput/1.33.1/test/litest-device-generic-pressurepad.c /usr/src/debug/libinput/1.33.1/test/litest-device-lenovo-scrollpoint.c /usr/src/debug/libinput/1.33.1/test/litest-device-tablet-mode-switch.c /usr/src/debug/libinput/1.33.1/test/litest-device-keypad-slide-switch.c /usr/src/debug/libinput/1.33.1/test/litest-device-synaptics-i2c.c /usr/src/debug/libinput/1.33.1/src/evdev-fallback.h /usr/src/debug/libinput/1.33.1/src/evdev-mt-touchpad-buttons.c /usr/src/debug/libinput/1.33.1/src/evdev-fallback.c /usr/src/debug/libinput/1.33.1/src/util-bits.h /usr/src/debug/libinput/1.33.1/test/litest-device-acer-hawaii-keyboard.c /usr/src/debug/libinpu
 t/1.33.1/test/litest-device-mouse-wheel-click-count.c /usr/src/debug/libinput/1.33.1/test/litest-device-panasonic-cf-fv1.c /usr/src/debug/libinput/1.33.1/test/litest-device-panasonic-cf-sv1.c /usr/src/debug/libinput/1.33.1/test/litest-device-synaptics-x1-carbon-3rd.c /usr/src/debug/libinput/1.33.1/src/libinput-private.h /usr/src/debug/libinput/1.33.1/src/libinput-plugin-mtdev.h /usr/src/debug/libinput/1.33.1/src/util-files.h /usr/src/debug/libinput/1.33.1/src/filter-trackpoint.c /usr/src/debug/libinput/1.33.1/src/libinput.c /usr/src/debug/libinput/1.33.1/test/litest-device-camera-lens-cover-switch.c /usr/src/debug/libinput/1.33.1/test/litest-device-touchpad-palm-threshold-zero.c /usr/src/debug/libinput/1.33.1/src/util-files.c /usr/src/debug/libinput/1.33.1/src/libinput-plugin-mtdev.c /usr/src/debug/libinput/1.33.1/test/litest-device-magic-trackpad.c /usr/src/debug/libinput/1.33.1/test/litest-device-wacom-bamboo-2fg-pen.c /usr/src/debug/libinput/1.33.1/test/litest-device-wacom-calibr
 ated-tablet.c /usr/src/debug/libinput/1.33.1/test/litest-device-wacom-cintiq-13hdt-finger.c /usr/src/debug/libinput/1.33.1/src/libinput.h /usr/src/debug/libinput/1.33.1/test/litest-int.h /usr/src/debug/libinput/1.33.1/test/litest-device-elan-tablet.c /usr/src/debug/libinput/1.33.1/test/litest-device-mouse-wheel-hires-disabled.c /usr/src/debug/libinput/1.33.1/test/litest-device-huion-pentablet.c /usr/src/debug/libinput/1.33.1/test/litest-device-anker-mouse-kbd.c /usr/src/debug/libinput/1.33.1/src/filter.h /usr/src/debug/libinput/1.33.1/test/litest-device-hp-wmi-hotkeys.c /usr/src/debug/libinput/1.33.1/test/litest-device-huion-q620m-dial.c /usr/src/debug/libinput/1.33.1/test/litest-device-thinkpad-extrabuttons.c /usr/src/debug/libinput/1.33.1/test/litest-device-wacom-intuos3-pad.c /usr/src/debug/libinput/1.33.1/test/litest-device-wacom-intuos5-pad.c /usr/src/debug/libinput/1.33.1/test/litest-device-wheel-only.c /usr/src/debug/libinput/1.33.1/test/litest-device-apple-appletouch.c /usr/
 src/debug/libinput/1.33.1/test/test-keyboard.c /usr/src/debug/libinput/1.33.1/test/litest-device-lid-switch.c /usr/src/debug/libinput/1.33.1/src/filter.c /usr/src/debug/libinput/1.33.1/src/libinput-plugin-tablet-proximity-timer.h /usr/src/debug/libinput/1.33.1/test/litest-device-logitech-trackball.c /usr/src/debug/libinput/1.33.1/test/litest-device-keyboard-razer-blade-stealth-videoswitch.c /usr/src/debug/libinput/1.33.1/src/libinput-plugin-tablet-proximity-timer.c /usr/src/debug/libinput/1.33.1/test/litest-device-keyboard-razer-blackwidow.c /usr/src/debug/libinput/1.33.1/src/evdev-mt-touchpad-tap.c /usr/src/debug/libinput/1.33.1/test/litest-device-protocol-a-touch-screen.c /usr/src/debug/libinput/1.33.1/test/litest-device-vmware-virtual-usb-mouse.c /usr/src/debug/libinput/1.33.1/src/libinput-plugin-tablet-eraser-button.h /usr/src/debug/libinput/1.33.1/src/libinput-plugin-tablet-eraser-button.c /usr/src/debug/libinput/1.33.1/test/litest-device-wacom-intuos5-finger.c /usr/src/debug/l
 ibinput/1.33.1/src/util-matrix.h /usr/src/debug/libinput/1.33.1/src/libinput-plugin-system.h /usr/src/debug/libinput/1.33.1/test/litest-device-wacom-mobilestudio-pro-pad.c /usr/src/debug/libinput/1.33.1/test/litest-device-touchpad-hysteresis.c /usr/src/debug/libinput/1.33.1/src/libinput-plugin-mouse-wheel.c /usr/src/debug/libinput/1.33.1/src/libinput-feature.h /usr/src/debug/libinput/1.33.1/test/litest-device-synaptics-phantomclicks.c /usr/src/debug/libinput/1.33.1/src/util-prop-parsers.h /usr/src/debug/libinput/1.33.1/src/libinput-plugin-mouse-wheel.h /usr/src/debug/libinput/1.33.1/src/util-prop-parsers.c /usr/src/debug/libinput/1.33.1/src/filter-touchpad-flat.c /usr/src/debug/libinput/1.33.1/src/filter-touchpad-x230.c /usr/src/debug/libinput/1.33.1/test/litest-device-synaptics-pressurepad.c /usr/src/debug/libinput/1.33.1/src/filter-mouse.c /usr/src/debug/libinput/1.33.1/test/litest-device-wacom-cintiq-13hdt-pad.c /usr/src/debug/libinput/1.33.1/test/litest-device-wacom-cintiq-13hdt
 -pen.c /usr/src/debug/libinput/1.33.1/test/litest-device-generic-usb-keyboard.c /usr/src/debug/libinput/1.33.1/test/litest-device-nexus4-touch-screen.c /usr/src/debug/libinput/1.33.1/test/litest-device-touchscreen-mt-tool.c /usr/src/debug/libinput/1.33.1/test/litest-device-touchscreen-invalid-range.c /usr/src/debug/libinput/1.33.1/src/filter-low-dpi.c /usr/src/debug/libinput/1.33.1/test/test-quirks.c /usr/src/debug/libinput/1.33.1/test/test-switch.c /usr/src/debug/libinput/1.33.1/test/litest-device-dell-canvas-totem.c /usr/src/debug/libinput/1.33.1/src/filter-touchpad.c /usr/src/debug/libinput/1.33.1/src/util-libinput.c /usr/src/debug/libinput/1.33.1/src/evdev-click-lock.c /usr/src/debug/libinput/1.33.1/test/litest-device-apple-magicmouse.c /usr/src/debug/libinput/1.33.1/src/util-libinput.h /usr/src/debug/libinput/1.33.1/test/litest-device-mouse-virtual.c /usr/src/debug/libinput/1.33.1/src/filter-trackpoint-flat.c /usr/src/debug/libinput/1.33.1/src/util-udev.h /usr/src/debug/libinpu
 t/1.33.1/test/litest-device-wacom-isdv4-4200-pen.c /usr/src/debug/libinput/1.33.1/test/litest-device-cyborg-rat-5.c /usr/src/debug/libinput/1.33.1/src/evdev-mt-touchpad-edge-scroll.c /usr/src/debug/libinput/1.33.1/test/litest-device-format-string.c /usr/src/debug/libinput/1.33.1/test/litest-device-lid-switch-surface3.c"
packages/x86-64-v3-poky-linux/libinput/libinput-src: PKGSIZE changed from 4247342 to 4441310 (+5%)
packages/x86-64-v3-poky-linux/libinput/libinput-src: PKGV changed from 1.32.0 [default] to 1.33.1 [default]
packages/x86-64-v3-poky-linux/libinput/libinput-staticdev: PV changed from "1.32.0" to "1.33.1"
packages/x86-64-v3-poky-linux/libinput/libinput-staticdev: PKGV changed from 1.32.0 [default] to 1.33.1 [default]
packages/x86-64-v3-poky-linux/libinput/libinput: PKGSIZE changed from 1747753 to 1802102 (+3%)
packages/x86-64-v3-poky-linux/libinput/libinput: PV changed from "1.32.0" to "1.33.1"
packages/x86-64-v3-poky-linux/libinput/libinput: FILELIST: added "/usr/share/libinput/30-vendor-holtek.quirks /usr/share/libinput/50-system-samsung.quirks /usr/share/libinput/50-system-getac.quirks"
packages/x86-64-v3-poky-linux/libinput/libinput: PKGV changed from 1.32.0 [default] to 1.33.1 [default]
Changes to packages/x86-64-v3-poky-linux/libinput (sysroot):
  /usr/share/libinput/30-vendor-holtek.quirks was added
  /usr/share/libinput/50-system-getac.quirks was added
  /usr/share/libinput/50-system-samsung.quirks was added

--===============2243109331536093846==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/libinput/libinput-bin: PKGSIZE changed from 67848 to 76040 (+12%)
packages/x86-64-v3-poky-linux/libinput/libinput: FILELIST: added "/usr/share/libinput/50-system-getac.quirks /usr/share/libinput/50-system-samsung.quirks /usr/share/libinput/30-vendor-holtek.quirks"
Changes to packages/x86-64-v3-poky-linux/libinput (sysroot):
  /usr/share/libinput/30-vendor-holtek.quirks was added
  /usr/share/libinput/50-system-getac.quirks was added
  /usr/share/libinput/50-system-samsung.quirks was added

--===============2243109331536093846==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-libinput-upgrade-1.32.0-1.33.1.patch"

RnJvbSBkMDU5N2FjZTIyYzFlZDExOGVkYjY1OGJkMmVlMzgzYzRhZTkzODAwIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFRodSwgMTcgRGVjIDIwMjYgMDU6NDc6NDMgKzAwMDAKU3ViamVjdDogW1BBVENIXSBs
aWJpbnB1dDogdXBncmFkZSAxLjMyLjAgLT4gMS4zMy4xCk1JTUUtVmVyc2lvbjogMS4wCkNvbnRl
bnQtVHlwZTogdGV4dC9wbGFpbjsgY2hhcnNldD1VVEYtOApDb250ZW50LVRyYW5zZmVyLUVuY29k
aW5nOiA4Yml0CgpsaWJpbnB1dCAxLjMzLjEKdG91Y2hwYWQ6IGRvbid0IHJlLWJlZ2luIHRhcHBp
bmcgZm9yIGZvcm1lciBwYWxtcyB0aGF0IGhvdmVyClN1cHBvcnQgZm9yIE1TIFN1cmZhY2UgTGFw
dG9wIGZvciBCdXNpbmVzcyA44oCZcyBFTEFOIHRvdWNocGFkCnRlc3Q6IHVzZSBuYW1lZCBpbnRl
Z2VyIGZvciB0aGUgcGFyYW1zIG9mIHRoZSByZWNlbnRseSBpbnRyb2R1Y2VkIHRlc3RzCnRlc3Q6
IG1ha2UgdGhlIGVycm9yIG1lc3NhZ2UgZm9yIGJhZCBsaXRlc3QgdGVzdCBwYXJhbXMgYmV0dGVy
CmxpYmlucHV0IDEuMzMuMApjaTogQnVtcCB0aGUgRmVkb3JhcyB0byA0NC80NQpjbGFuZy10aWR5
OiBleHBsaWNpdGx5IGVuYWJsZSBzb21lIHdpbGRjYXJkIGNoZWNrcwpxdWlya3M6IG1hcmsgQXBw
bGUgU1BJIGludGVybmFsIGtleWJvYXJkIGFzIGludGVybmFsCnRyaWFnZS1wb2xpY2llczogYWRk
IGEgYnVnYm90IGxhYmVsIGZvciBwdW50aW5nIHRvIGEgcGx1Z2luCldha2UgdXAgb3VyIGVwb2xs
ZmQgaWYgd2UncmUgZW5xdWV1aW5nIGFuIGV2ZW50IG91dHNpZGUgZGlzcGF0Y2goKQpBbHdheXMg
TlVMTCBvdXIgc291cmNlcyB3aGVuIHJlbW92aW5nIHRoZW0KdGVzdDogZGlzYWJsZSB0YXBwaW5n
IGZvciBhIGR3dCB0ZXN0CnRvdGVtOiBpZ25vcmUgYSBBQlNfTVRfVFJBQ0tJTkdfSUQgZm9yIGFu
IHVuaW5pdGlhbGl6ZWQgc2xvdApsaWJpbnB1dCAxLjMyLjkwMQp0cmlhZ2UtcG9saWNpZXM6IGFk
ZCBhbm90aGVyIEFJIGJ1Z2JvdCBob29rCnRvdWNocGFkOiBhZGQgYSBsZWZ0L3JpZ2h0L25vbmUg
dGFwIG1hcHBpbmcKdG91Y2hwYWQ6IGFwcGx5IHBlbmRpbmcgdGFwIG1hcHBpbmdzIGFmdGVyIHJl
bGVhc2UKcXVpcmtzOiB0YWcgSTJDIGtleWJvYXJkcyBhcyBpbnRlcm5hbApxdWlya3M6IGRpc2Fi
bGUgd29iYmxlIGRldGVjdGlvbiBvbiB0aGUgQXBwbGUgTWFnaWMgVHJhY2twYWQgMgp0ZXN0OiBz
cGxpdCB0aGUgbXVsdGl0YXAgZHJhZyB0ZXN0cyBpbnRvIHRoZWlyIG93biBjb2xsZWN0aW9uCnRv
dWNocGFkOiBBZGQgYSBzZXR0aW5nIHRvIGRpc2FibGUgbXVsdGkgZmluZ2VyIHRhcCBhbmQgZHJh
Zwpkb2MvdXNlcjogZG9jdW1lbnQgY2xpY2sgbG9jawpldmRldjogaW1wbGVtZW50IGNsaWNrIGxv
Y2sgZm9yIHBvaW50ZXIgZGV2aWNlcwpBZGQgdGhlIGNsaWNrIGxvY2sgY29uZmlndXJhdGlvbiBB
UEkKdG91Y2hwYWQ6IGtlZXAgY2lyY3VsYXIgc2Nyb2xsIGEgc2luZ2xlLWZpbmdlciBnZXN0dXJl
CnRvdWNocGFkOiBzZW5kIGEgc2Nyb2xsIHN0b3AgZXZlbnQgd2hlbiBhIGNpcmN1bGFyIHNjcm9s
bCBmaW5nZXIgbGlmdHMKdG91Y2hwYWQ6IGRvbid0IGRyb3AgYSBjaXJjdWxhciBzY3JvbGwgdG91
Y2ggd2hpbGUgdGFwLXRvLWNsaWNrIGhvbGRzIGl0CnRvdWNocGFkOiBtZWFzdXJlIHRoZSBjaXJj
dWxhciBzY3JvbGwgcmluZyBmcm9tIHRoZSByZWFjaGFibGUgZWRnZQp0ZXN0OiBhZGQgdGhlIFBh
bmFzb25pYyBMZXQncyBOb3RlIENGLUZWMSBjaXJjdWxhciB0b3VjaHBhZApxdWlya3M6IEFkZCBU
aGlua3BhZCBQMSBHZW45IGhhcHRpYyB0b3VjaHBhZApsaWJpbnB1dDogYWJvcnQgaW5zdGVhZCBv
ZiBvdmVyZmxvd2luZyBhIHJlZmVyZW5jZSBjb3VudAp0ZXN0OiBwYXNzIHRoZSBjYWxsZXIncyBs
b2NhdGlvbiB0byBsaXRlc3RfYXNzZXJ0X2VtcHR5X3F1ZXVlCnRvdWNocGFkOiBJZ25vcmUgZm9y
bWVyIHBhbG1zIGR1cmluZyB0YXBwaW5nIGNvcnJlY2x5CnRvdWNocGFkOiBzeW5jIHRoZSBjdXJy
ZW50IHNsb3QgYWZ0ZXIgcmVzdW1pbmcgZGV2aWNlCnF1aXJrczogYWRkIEdldGFjIFYxMjAgYW5k
IFM1MTBBRApwbHVnaW46IHJlc2V0IHRoZSBkZWJvdW5jZSBzdGF0ZSB3aGVuIGEgZGV2aWNlIGlz
IHN1c3BlbmRlZApwbHVnaW46IG5vdGlmeSBwbHVnaW5zIHdoZW4gYSBkZXZpY2UgaXMgc3VzcGVu
ZGVkIG9yIHJlc3VtZWQKcXVpcmtzOiBhZGQgcHJlc3N1cmUgcmFuZ2UgZm9yIHRoZSBHUEQgUG9j
a2V0IDMgc3R5bHVzCnRlc3Q6IGFkZCBsaXRlc3RfYXNzZXJ0X2NvbmZpZygpIGFzIHdyYXBwZXIg
Zm9yIGNvbmZpZyBjYWxscwpmYWxsYmFjazogcmVzZXQgYnV0dG9uIHNjcm9sbGluZyBvbiBzdXNw
ZW5kIGFuZCBzY3JvbGwgY29uZmlnIGNoYW5nZXMKZmFsbGJhY2s6IHJlc2V0IG1pZGRsZSBidXR0
b24gZW11bGF0aW9uIHdoZW4gcmV0dXJuaW5nIHRvIG5ldXRyYWwgc3RhdGUKRml4IHRvdWNocGFk
X2RyYWdfY29uZmlnX2VuYWJsZWRpc2FibGUgdGVzdAp0b29sczogaW5jbHVkZSBob2xkIGdlc3R1
cmVzIGluIGxpYmlucHV0IHJlY29yZGluZ3MKdG9vbHM6IHZhbGlkYXRlIHJlY29yZGVkIHBpbmNo
IHJvdGF0aW9uIGFuZCBzY2FsZSBhcyBzY2FsYXJzCnF1aXJrczogUGFuYXNvbmljIENGLUZWMSBN
b2RlbENpcmN1bGFyVG91Y2hwYWQKZmFsbGJhY2s6IGNsZWFyIGxhc3RfaHdfa2V5X21hc2sgd2hl
biByZXR1cm5pbmcgdG8gbmV1dHJhbCBzdGF0ZQpkb2MvdXNlcjogQWRkIGEgYmx1cmIgcmVnYXJk
aW5nIHRoZSBBSSBwb2xpY3kKdG91Y2hwYWQ6IHN0YXJ0IGZyb20gdGhlIGxhc3QgcG9pbnQgd2hl
biB3b2JibGUgZGV0ZWN0aW9uIGVuYWJsZXMgaHlzdGVyZXNpcwpmaWx0ZXI6IGRpc2FsbG93IHRp
bnkgY3VzdG9tIGFjY2VsIHN0ZXBzCnF1aXJrczogZGlzYWJsZSB0aGUgaHlzdGVyZXNpcyBvbiB0
aGUgRnJhbWV3b3JrIExhcHRvcCAxMyBQcm8gdG91Y2hwYWQKcXVpcmtzOiBhZGQgQXR0clRvdWNo
cGFkSHlzdGVyZXNpcyB0byBlbmFibGUgb3IgZGlzYWJsZSB0aGUgaHlzdGVyZXNpcwpGaXggdmFy
aW91cyB0eXBvcwp0b3VjaHBhZDogZG9uJ3QgbGV0IHdvYmJsZSBkZXRlY3Rpb24gcmUtZW5hYmxl
IGh5c3RlcmVzaXMgZGlzYWJsZWQgYnkgYSBwbHVnaW4KcXVpcmtzOiBQYW5hc29uaWMgQ0YtU0M2
IE1vZGVsQ2lyY3VsYXJUb3VjaHBhZApxdWlya3M6IGFkZCBHZXRhYyBYNjAwIHRvdWNocGFkCmZh
bGxiYWNrOiBvbmx5IG9mZmVyIHJvdGF0aW9uIG9uIGRldmljZXMgd2l0aCByZWxhdGl2ZSBtb3Rp
b24KdHJpYWdlLXBvbGljaWVzOiBhZGQgYSBidWdib3QgbGFiZWwgZm9yIGxvdyBlZmZvcnQgQUkg
aXNzdWVzCnRyaWFnZS1wb2xpY2llczogYWRkIGEgYnVnYm90IG1lc3NhZ2UgZm9yIGZvcm1hdHRp
bmcgZml4ZXMKdHJpYWdlLXBvbGljaWVzOiBNYWtlIHRoZSBleHBlY3QtbXIgYnVnYm90IG1lc3Nh
Z2UgbGVzcyBhbWJpZ3VvdXMKZmlsdGVyOiBpZ25vcmUgYSB6ZXJvIGRlbHRhIGluIHRoZSBjdXN0
b20gZmlsdGVyIGJlZm9yZSB0aW1pbmcgaXQKUmVqZWN0IGEgTmFOIHN0ZXAgb3IgcG9pbnQgaW4g
dGhlIGN1c3RvbSBhY2NlbGVyYXRpb24gY29uZmlnCmRvYy91c2VyOiBjdXN0b20gcHJvZmlsZSBz
a2lwcyBkcGkgbm9ybWFsaXphdGlvbiBhbmQgdGhlIG11bHRpcGxpZXIKRml4IHR5cG8KcXVpcmtz
OiBBZGQgcXVpcmtzIGZvciBSYXplckJsYWRlMTgyMDI2IGFuZCBSYXplckJsYWRlMTYyMDI2IGtl
eWJvYXJkcwpxdWlya3M6IGFkZCB0aGUgU3VyZmFjZSBQcm8gRmxleCBLZXlib2FyZCB0b3VjaHBh
ZCBvdmVyIEJsdWV0b290aApxdWlya3M6IHJlbW92ZSBSRUxfSFdIRUVMIGZyb20gdGhlIEhvbHRl
ayAwNEQ5OkEwOUYga2V5Ym9hcmQgbm9kZQpxdWlya3M6IHN5c3RlbS1wYW5hc29uaWM6IGFkZCBD
Ri1TVjggdG91Y2hwYWQKZXZkZXY6IHJlbGVhc2Uga2V5cyBiZWZvcmUgbm90aWZ5aW5nIHBhaXJl
ZCBkZXZpY2VzIG9mIHN1c3BlbnNpb24KW1BBVENIXSBDYW1lcmE6IGFkZCBzdXBwb3J0IGZvciB0
aGUgY2FtZXJhIGxlbnMgY292ZXIgc3dpdGNoCnF1aXJrczogdHJhaWxpbmcgbmV3bGluZSB0byA1
MC1zeXN0ZW0tc2Ftc3VuZy5xdWlya3MKcXVpcmtzOiBhZGQgNTAtc3lzdGVtLXNhbXN1bmcucXVp
cmtzCm1lc29uLmJ1aWxkOiBvbmx5IHRha2UgdGhlIHZlcnNpb24gZnJvbSBsaWJpbnB1dCdzIG93
biBnaXQgcmVwb3NpdG9yeQp0b29scy9yZWNvcmQ6IHJlY29yZCB0aGUgSURfSU5URUdSQVRJT04g
cHJvcGVydHkgaW4gdGhlIG91dHB1dAotLS0KIC4uLi93YXlsYW5kL3tsaWJpbnB1dF8xLjMyLjAu
YmIgPT4gbGliaW5wdXRfMS4zMy4xLmJifSAgICAgICAgICB8IDIgKy0KIDEgZmlsZSBjaGFuZ2Vk
LCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQogcmVuYW1lIG1ldGEvcmVjaXBlcy1ncmFw
aGljcy93YXlsYW5kL3tsaWJpbnB1dF8xLjMyLjAuYmIgPT4gbGliaW5wdXRfMS4zMy4xLmJifSAo
OTclKQoKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1ncmFwaGljcy93YXlsYW5kL2xpYmlucHV0
XzEuMzIuMC5iYiBiL21ldGEvcmVjaXBlcy1ncmFwaGljcy93YXlsYW5kL2xpYmlucHV0XzEuMzMu
MS5iYgpzaW1pbGFyaXR5IGluZGV4IDk3JQpyZW5hbWUgZnJvbSBtZXRhL3JlY2lwZXMtZ3JhcGhp
Y3Mvd2F5bGFuZC9saWJpbnB1dF8xLjMyLjAuYmIKcmVuYW1lIHRvIG1ldGEvcmVjaXBlcy1ncmFw
aGljcy93YXlsYW5kL2xpYmlucHV0XzEuMzMuMS5iYgppbmRleCBiN2M0ZTYzMmIzLi5hZjBhZTU5
N2EzIDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtZ3JhcGhpY3Mvd2F5bGFuZC9saWJpbnB1dF8x
LjMyLjAuYmIKKysrIGIvbWV0YS9yZWNpcGVzLWdyYXBoaWNzL3dheWxhbmQvbGliaW5wdXRfMS4z
My4xLmJiCkBAIC0xNSw3ICsxNSw3IEBAIERFUEVORFMgPSAibGliZXZkZXYgdWRldiIKIFNSQ19V
UkkgPSAiZ2l0Oi8vZ2l0bGFiLmZyZWVkZXNrdG9wLm9yZy9saWJpbnB1dC9saWJpbnB1dC5naXQ7
cHJvdG9jb2w9aHR0cHM7YnJhbmNoPW1haW47dGFnPSR7UFZ9IFwKICAgICAgICAgICAgZmlsZTov
L3J1bi1wdGVzdCBcCiAgICAgICAgICAgICIKLVNSQ1JFViA9ICI1Y2Y4MzNiNTcyZjVhMzM2NjM4
ODhkYTMyMWRjZTBiYTFhYmQ4MmEyIgorU1JDUkVWID0gIjc0ZjEzMjU2MjRlNzQzN2RmNTQ4ODIx
YTM3NTRiNThjNWU5ZDI0M2QiCiAKIFVQU1RSRUFNX0NIRUNLX0dJVFRBR1JFR0VYID0gIig/UDxw
dmVyPlxkK1wuXGQrXC4oPyE5XGQrKVxkKykiCiAKLS0gCjIuNDcuMQoK

--===============2243109331536093846==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="libinput-changelog.txt"

bGliaW5wdXQgMS4zMy4xCnRvdWNocGFkOiBkb24ndCByZS1iZWdpbiB0YXBwaW5nIGZvciBmb3Jt
ZXIgcGFsbXMgdGhhdCBob3ZlcgpTdXBwb3J0IGZvciBNUyBTdXJmYWNlIExhcHRvcCBmb3IgQnVz
aW5lc3MgOOKAmXMgRUxBTiB0b3VjaHBhZAp0ZXN0OiB1c2UgbmFtZWQgaW50ZWdlciBmb3IgdGhl
IHBhcmFtcyBvZiB0aGUgcmVjZW50bHkgaW50cm9kdWNlZCB0ZXN0cwp0ZXN0OiBtYWtlIHRoZSBl
cnJvciBtZXNzYWdlIGZvciBiYWQgbGl0ZXN0IHRlc3QgcGFyYW1zIGJldHRlcgpsaWJpbnB1dCAx
LjMzLjAKY2k6IEJ1bXAgdGhlIEZlZG9yYXMgdG8gNDQvNDUKY2xhbmctdGlkeTogZXhwbGljaXRs
eSBlbmFibGUgc29tZSB3aWxkY2FyZCBjaGVja3MKcXVpcmtzOiBtYXJrIEFwcGxlIFNQSSBpbnRl
cm5hbCBrZXlib2FyZCBhcyBpbnRlcm5hbAp0cmlhZ2UtcG9saWNpZXM6IGFkZCBhIGJ1Z2JvdCBs
YWJlbCBmb3IgcHVudGluZyB0byBhIHBsdWdpbgpXYWtlIHVwIG91ciBlcG9sbGZkIGlmIHdlJ3Jl
IGVucXVldWluZyBhbiBldmVudCBvdXRzaWRlIGRpc3BhdGNoKCkKQWx3YXlzIE5VTEwgb3VyIHNv
dXJjZXMgd2hlbiByZW1vdmluZyB0aGVtCnRlc3Q6IGRpc2FibGUgdGFwcGluZyBmb3IgYSBkd3Qg
dGVzdAp0b3RlbTogaWdub3JlIGEgQUJTX01UX1RSQUNLSU5HX0lEIGZvciBhbiB1bmluaXRpYWxp
emVkIHNsb3QKbGliaW5wdXQgMS4zMi45MDEKdHJpYWdlLXBvbGljaWVzOiBhZGQgYW5vdGhlciBB
SSBidWdib3QgaG9vawp0b3VjaHBhZDogYWRkIGEgbGVmdC9yaWdodC9ub25lIHRhcCBtYXBwaW5n
CnRvdWNocGFkOiBhcHBseSBwZW5kaW5nIHRhcCBtYXBwaW5ncyBhZnRlciByZWxlYXNlCnF1aXJr
czogdGFnIEkyQyBrZXlib2FyZHMgYXMgaW50ZXJuYWwKcXVpcmtzOiBkaXNhYmxlIHdvYmJsZSBk
ZXRlY3Rpb24gb24gdGhlIEFwcGxlIE1hZ2ljIFRyYWNrcGFkIDIKdGVzdDogc3BsaXQgdGhlIG11
bHRpdGFwIGRyYWcgdGVzdHMgaW50byB0aGVpciBvd24gY29sbGVjdGlvbgp0b3VjaHBhZDogQWRk
IGEgc2V0dGluZyB0byBkaXNhYmxlIG11bHRpIGZpbmdlciB0YXAgYW5kIGRyYWcKZG9jL3VzZXI6
IGRvY3VtZW50IGNsaWNrIGxvY2sKZXZkZXY6IGltcGxlbWVudCBjbGljayBsb2NrIGZvciBwb2lu
dGVyIGRldmljZXMKQWRkIHRoZSBjbGljayBsb2NrIGNvbmZpZ3VyYXRpb24gQVBJCnRvdWNocGFk
OiBrZWVwIGNpcmN1bGFyIHNjcm9sbCBhIHNpbmdsZS1maW5nZXIgZ2VzdHVyZQp0b3VjaHBhZDog
c2VuZCBhIHNjcm9sbCBzdG9wIGV2ZW50IHdoZW4gYSBjaXJjdWxhciBzY3JvbGwgZmluZ2VyIGxp
ZnRzCnRvdWNocGFkOiBkb24ndCBkcm9wIGEgY2lyY3VsYXIgc2Nyb2xsIHRvdWNoIHdoaWxlIHRh
cC10by1jbGljayBob2xkcyBpdAp0b3VjaHBhZDogbWVhc3VyZSB0aGUgY2lyY3VsYXIgc2Nyb2xs
IHJpbmcgZnJvbSB0aGUgcmVhY2hhYmxlIGVkZ2UKdGVzdDogYWRkIHRoZSBQYW5hc29uaWMgTGV0
J3MgTm90ZSBDRi1GVjEgY2lyY3VsYXIgdG91Y2hwYWQKcXVpcmtzOiBBZGQgVGhpbmtwYWQgUDEg
R2VuOSBoYXB0aWMgdG91Y2hwYWQKbGliaW5wdXQ6IGFib3J0IGluc3RlYWQgb2Ygb3ZlcmZsb3dp
bmcgYSByZWZlcmVuY2UgY291bnQKdGVzdDogcGFzcyB0aGUgY2FsbGVyJ3MgbG9jYXRpb24gdG8g
bGl0ZXN0X2Fzc2VydF9lbXB0eV9xdWV1ZQp0b3VjaHBhZDogSWdub3JlIGZvcm1lciBwYWxtcyBk
dXJpbmcgdGFwcGluZyBjb3JyZWNseQp0b3VjaHBhZDogc3luYyB0aGUgY3VycmVudCBzbG90IGFm
dGVyIHJlc3VtaW5nIGRldmljZQpxdWlya3M6IGFkZCBHZXRhYyBWMTIwIGFuZCBTNTEwQUQKcGx1
Z2luOiByZXNldCB0aGUgZGVib3VuY2Ugc3RhdGUgd2hlbiBhIGRldmljZSBpcyBzdXNwZW5kZWQK
cGx1Z2luOiBub3RpZnkgcGx1Z2lucyB3aGVuIGEgZGV2aWNlIGlzIHN1c3BlbmRlZCBvciByZXN1
bWVkCnF1aXJrczogYWRkIHByZXNzdXJlIHJhbmdlIGZvciB0aGUgR1BEIFBvY2tldCAzIHN0eWx1
cwp0ZXN0OiBhZGQgbGl0ZXN0X2Fzc2VydF9jb25maWcoKSBhcyB3cmFwcGVyIGZvciBjb25maWcg
Y2FsbHMKZmFsbGJhY2s6IHJlc2V0IGJ1dHRvbiBzY3JvbGxpbmcgb24gc3VzcGVuZCBhbmQgc2Ny
b2xsIGNvbmZpZyBjaGFuZ2VzCmZhbGxiYWNrOiByZXNldCBtaWRkbGUgYnV0dG9uIGVtdWxhdGlv
biB3aGVuIHJldHVybmluZyB0byBuZXV0cmFsIHN0YXRlCkZpeCB0b3VjaHBhZF9kcmFnX2NvbmZp
Z19lbmFibGVkaXNhYmxlIHRlc3QKdG9vbHM6IGluY2x1ZGUgaG9sZCBnZXN0dXJlcyBpbiBsaWJp
bnB1dCByZWNvcmRpbmdzCnRvb2xzOiB2YWxpZGF0ZSByZWNvcmRlZCBwaW5jaCByb3RhdGlvbiBh
bmQgc2NhbGUgYXMgc2NhbGFycwpxdWlya3M6IFBhbmFzb25pYyBDRi1GVjEgTW9kZWxDaXJjdWxh
clRvdWNocGFkCmZhbGxiYWNrOiBjbGVhciBsYXN0X2h3X2tleV9tYXNrIHdoZW4gcmV0dXJuaW5n
IHRvIG5ldXRyYWwgc3RhdGUKZG9jL3VzZXI6IEFkZCBhIGJsdXJiIHJlZ2FyZGluZyB0aGUgQUkg
cG9saWN5CnRvdWNocGFkOiBzdGFydCBmcm9tIHRoZSBsYXN0IHBvaW50IHdoZW4gd29iYmxlIGRl
dGVjdGlvbiBlbmFibGVzIGh5c3RlcmVzaXMKZmlsdGVyOiBkaXNhbGxvdyB0aW55IGN1c3RvbSBh
Y2NlbCBzdGVwcwpxdWlya3M6IGRpc2FibGUgdGhlIGh5c3RlcmVzaXMgb24gdGhlIEZyYW1ld29y
ayBMYXB0b3AgMTMgUHJvIHRvdWNocGFkCnF1aXJrczogYWRkIEF0dHJUb3VjaHBhZEh5c3RlcmVz
aXMgdG8gZW5hYmxlIG9yIGRpc2FibGUgdGhlIGh5c3RlcmVzaXMKRml4IHZhcmlvdXMgdHlwb3MK
dG91Y2hwYWQ6IGRvbid0IGxldCB3b2JibGUgZGV0ZWN0aW9uIHJlLWVuYWJsZSBoeXN0ZXJlc2lz
IGRpc2FibGVkIGJ5IGEgcGx1Z2luCnF1aXJrczogUGFuYXNvbmljIENGLVNDNiBNb2RlbENpcmN1
bGFyVG91Y2hwYWQKcXVpcmtzOiBhZGQgR2V0YWMgWDYwMCB0b3VjaHBhZApmYWxsYmFjazogb25s
eSBvZmZlciByb3RhdGlvbiBvbiBkZXZpY2VzIHdpdGggcmVsYXRpdmUgbW90aW9uCnRyaWFnZS1w
b2xpY2llczogYWRkIGEgYnVnYm90IGxhYmVsIGZvciBsb3cgZWZmb3J0IEFJIGlzc3Vlcwp0cmlh
Z2UtcG9saWNpZXM6IGFkZCBhIGJ1Z2JvdCBtZXNzYWdlIGZvciBmb3JtYXR0aW5nIGZpeGVzCnRy
aWFnZS1wb2xpY2llczogTWFrZSB0aGUgZXhwZWN0LW1yIGJ1Z2JvdCBtZXNzYWdlIGxlc3MgYW1i
aWd1b3VzCmZpbHRlcjogaWdub3JlIGEgemVybyBkZWx0YSBpbiB0aGUgY3VzdG9tIGZpbHRlciBi
ZWZvcmUgdGltaW5nIGl0ClJlamVjdCBhIE5hTiBzdGVwIG9yIHBvaW50IGluIHRoZSBjdXN0b20g
YWNjZWxlcmF0aW9uIGNvbmZpZwpkb2MvdXNlcjogY3VzdG9tIHByb2ZpbGUgc2tpcHMgZHBpIG5v
cm1hbGl6YXRpb24gYW5kIHRoZSBtdWx0aXBsaWVyCkZpeCB0eXBvCnF1aXJrczogQWRkIHF1aXJr
cyBmb3IgUmF6ZXJCbGFkZTE4MjAyNiBhbmQgUmF6ZXJCbGFkZTE2MjAyNiBrZXlib2FyZHMKcXVp
cmtzOiBhZGQgdGhlIFN1cmZhY2UgUHJvIEZsZXggS2V5Ym9hcmQgdG91Y2hwYWQgb3ZlciBCbHVl
dG9vdGgKcXVpcmtzOiByZW1vdmUgUkVMX0hXSEVFTCBmcm9tIHRoZSBIb2x0ZWsgMDREOTpBMDlG
IGtleWJvYXJkIG5vZGUKcXVpcmtzOiBzeXN0ZW0tcGFuYXNvbmljOiBhZGQgQ0YtU1Y4IHRvdWNo
cGFkCmV2ZGV2OiByZWxlYXNlIGtleXMgYmVmb3JlIG5vdGlmeWluZyBwYWlyZWQgZGV2aWNlcyBv
ZiBzdXNwZW5zaW9uCltQQVRDSF0gQ2FtZXJhOiBhZGQgc3VwcG9ydCBmb3IgdGhlIGNhbWVyYSBs
ZW5zIGNvdmVyIHN3aXRjaApxdWlya3M6IHRyYWlsaW5nIG5ld2xpbmUgdG8gNTAtc3lzdGVtLXNh
bXN1bmcucXVpcmtzCnF1aXJrczogYWRkIDUwLXN5c3RlbS1zYW1zdW5nLnF1aXJrcwptZXNvbi5i
dWlsZDogb25seSB0YWtlIHRoZSB2ZXJzaW9uIGZyb20gbGliaW5wdXQncyBvd24gZ2l0IHJlcG9z
aXRvcnkKdG9vbHMvcmVjb3JkOiByZWNvcmQgdGhlIElEX0lOVEVHUkFUSU9OIHByb3BlcnR5IGlu
IHRoZSBvdXRwdXQK

--===============2243109331536093846==--
