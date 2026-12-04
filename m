Received: from a27-192.smtp-out.us-west-2.amazonses.com (a27-192.smtp-out.us-west-2.amazonses.com [54.240.27.192])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3054.1796407237213644131
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:00:52 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=SuYuHFd6;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=v956zC97;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.192, mailfrom: 010101a242375468-a86e07f6-6e51-4152-9abe-a51a43473869-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796407252;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=9bhpg/UYQVG5RF4cYyhWSO0mleNYhY9SrR3KyR0WOBw=;
	b=SuYuHFd6jBGA5IZEhd/NBdKKJfcr7RN06BYOf/CVL5Wg4tOfQGYSjCeyRgEgd/FT
	YLt0xdsJhTIQ79zU7/HB++6OWStycswmsxWO5+S/fNta2gF92hQn2yGSITQrgQgZtlx
	oL1YenONlysb4bYZtgObf/PoZoPCU5VjEX3CyFcY=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796407252;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=9bhpg/UYQVG5RF4cYyhWSO0mleNYhY9SrR3KyR0WOBw=;
	b=v956zC97n9bNSY8y76/EX9G7igkb1lH8BillqmUPeYEe/V4I1GcekHpQqSOYOLSE
	fwZ3LKCOVud5zYuo42Bf6pOLn1njCFjOfaQb3vbrZe0xMj6XInu4aaf1CUtTSwfvohe
	P2T19wKQ4qBeICzJcXI4cyDfrbHBkxvfxxhFtVnE=
Content-Type: multipart/mixed; boundary="===============1305034418778594909=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Ross Burton <ross.burton@arm.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] fontconfig: upgrading to 2.18.4 SUCCEEDED
Message-ID: <010101a242375468-a86e07f6-6e51-4152-9abe-a51a43473869-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 18:00:52 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.192
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 18:00:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252072

--===============1305034418778594909==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64

SGVsbG8sCgp0aGlzIGVtYWlsIGlzIGEgbm90aWZpY2F0aW9uIGZyb20gdGhlIEF1dG8gVXBncmFk
ZSBIZWxwZXIKdGhhdCB0aGUgYXV0b21hdGljIGF0dGVtcHQgdG8gdXBncmFkZSB0aGUgcmVjaXBl
KHMpICpmb250Y29uZmlnKiB0byAqMi4xOC40KiBoYXMgU3VjY2VlZGVkLgoKTmV4dCBzdGVwczoK
ICAgIC0gYXBwbHkgdGhlIHBhdGNoOiBnaXQgYW0gMDAwMS1mb250Y29uZmlnLXVwZ3JhZGUtMi4x
OC4zLTIuMTguNC5wYXRjaAogICAgLSBjaGVjayB0aGUgY2hhbmdlcyB0byB1cHN0cmVhbSBwYXRj
aGVzIGFuZCBzdW1tYXJpemUgdGhlbSBpbiB0aGUgY29tbWl0IG1lc3NhZ2UsCiAgICAtIGNvbXBp
bGUgYW4gaW1hZ2UgdGhhdCBjb250YWlucyB0aGUgcGFja2FnZQogICAgLSBwZXJmb3JtIHNvbWUg
YmFzaWMgc2FuaXR5IHRlc3RzCiAgICAtIGFtZW5kIHRoZSBwYXRjaCBhbmQgc2lnbiBpdCBvZmY6
IGdpdCBjb21taXQgLXMgLS1yZXNldC1hdXRob3IgLS1hbWVuZAogICAgLSBzZW5kIGl0IHRvIHRo
ZSBhcHByb3ByaWF0ZSBtYWlsaW5nIGxpc3QKCkFsdGVybmF0aXZlbHksIGlmIHlvdSBiZWxpZXZl
IHRoZSByZWNpcGUgc2hvdWxkIG5vdCBiZSB1cGdyYWRlZCBhdCB0aGlzIHRpbWUsCnlvdSBjYW4g
ZmlsbCBSRUNJUEVfTk9fVVBEQVRFX1JFQVNPTiBpbiByZXNwZWN0aXZlIHJlY2lwZSBmaWxlIHNv
IHRoYXQKYXV0b21hdGljIHVwZ3JhZGVzIHdvdWxkIG5vIGxvbmdlciBiZSBhdHRlbXB0ZWQuCgpQ
bGVhc2UgcmV2aWV3IHRoZSBhdHRhY2hlZCBmaWxlcyBmb3IgZnVydGhlciBpbmZvcm1hdGlvbiBh
bmQgYnVpbGQvdXBkYXRlIGZhaWx1cmVzLgpBbnkgcHJvYmxlbSBwbGVhc2UgZmlsZSBhIGJ1ZyBh
dCBodHRwczovL2J1Z3ppbGxhLnlvY3RvcHJvamVjdC5vcmcvZW50ZXJfYnVnLmNnaT9wcm9kdWN0
PUF1dG9tYXRlZCUyMFVwZGF0ZSUyMEhhbmRsZXIKClJlZ2FyZHMsClRoZSBVcGdyYWRlIEhlbHBl
cgoKLS0gPjggLS0KRnJvbSA0NDRlMDkwZWY4ZTg1ZDhhZDg3ZTA0ZDM5MDNiY2I5M2M1YzIyZTI2
IE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3Rv
cHJvamVjdC5vcmc+CkRhdGU6IEZyaSwgNCBEZWMgMjAyNiAxNTo0OTo1MyArMDAwMApTdWJqZWN0
OiBbUEFUQ0hdIGZvbnRjb25maWc6IHVwZ3JhZGUgMi4xOC4zIC0+IDIuMTguNApNSU1FLVZlcnNp
b246IDEuMApDb250ZW50LVR5cGU6IHRleHQvcGxhaW47IGNoYXJzZXQ9VVRGLTgKQ29udGVudC1U
cmFuc2Zlci1FbmNvZGluZzogOGJpdAoKVmVyc2lvbiAyLjE4LjQKICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgMjAyNi0xMS0xOAoyLjE4LjQKCkFraXJhIFRBR09IICg1KToKICAgICAgR3Vh
cmQgYWdhaW5zdCBtaXhpbmcgcGxhaW4gc3RyaW5ncyBhbmQgdHJpcGxlcyBpbiBhbiBGY1N0clNl
dAogICAgICBGaXggdW5pbml0aWFsaXplZCByZWFkIGZyb20gR05VIHN0ZGVycm9yX3IgdmFyaWFu
dAogICAgICBIYXJkZW4gYWxsb2NhdGlvbi1mYWlsdXJlIGhhbmRsaW5nIGZsYWdnZWQgYnkgYW4g
T3BlblNjYW5IdWIgYXVkaXQKICAgICAgRml4IGNyYXNoIG9uIG9kZC1hZGRyZWVzc2VkIHBhdHRl
cm4gc3RyaW5ncwogICAgICBGaXggb3V0LW9mLWJvdW5kcyBhY2Nlc3MgaW4gRmNDaGFyU2V0TWVy
Z2Ugd2hlbiBtZXJnaW5nIHBhZ2UgMHhmZmZmCgpEb21pbmlrIFLDtnR0c2NoZXMgKDMpOgogICAg
ICBGaXggYXJiaXRyYXJ5IGZyZWUgaW4gY2FjaGUgdmFsaWRhdGlvbgogICAgICBBZGQgcmVncmVz
c2lvbiB0ZXN0cyBmb3IgY2FjaGUgdmFsdWUgdHlwZSB2YWxpZGF0aW9uCiAgICAgIFZhbGlkYXRl
IGNhY2hlIHZhbHVlIHR5cGVzIGFnYWluc3QgdGhlaXIgb2JqZWN0CgpKZXJlbXkgSHVkZGxlc3Rv
biBTZXF1b2lhICgyKToKICAgICAgRG8gbm90IGRlcmVmZXJlbmNlIGEgTlVMTCBnbG9iIHN0cmlu
ZwogICAgICBEbyBub3Qgc3RyaXAgYSBjdXJyZW50IGRpcmVjdG9yeSBwcmVmaXggb2ZmIGFuIGFi
c29sdXRlIGdsb2IKClRob21hcyBBbmRlcnNvbiAoMSk6CiAgICAgIFZhbGlkYXRlIHVuc2VyaWFs
aXphYmxlIHR5cGVzIGFuZCB2YWx1ZSBib3VuZHMgaW4gRmNDYWNoZU9mZnNldHNWYWxpZAoKVG9t
IEFuZGVyc29uICgyKToKICAgICAgRml4IHJhY2UgZHVyaW5nIEZjQ29uZmlnIGluaXRpYWxpemF0
aW9uCiAgICAgIERvbid0IHVzZSB0aGUgZmFtaWx5IHRhYmxlIGZvciBub24tc3RyaW5nIHRlc3Qg
dmFsdWVzCi0tLQogLi4uL2ZvbnRjb25maWcvZm9udGNvbmZpZy9yZXZlcnQtc3RhdGljLXBrZ2Nv
bmZpZy5wYXRjaCAgICAgICAgIHwgMiArLQogLi4uL2ZvbnRjb25maWcve2ZvbnRjb25maWdfMi4x
OC4zLmJiID0+IGZvbnRjb25maWdfMi4xOC40LmJifSAgIHwgMiArLQogMiBmaWxlcyBjaGFuZ2Vk
LCAyIGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCiByZW5hbWUgbWV0YS9yZWNpcGVzLWdy
YXBoaWNzL2ZvbnRjb25maWcve2ZvbnRjb25maWdfMi4xOC4zLmJiID0+IGZvbnRjb25maWdfMi4x
OC40LmJifSAoOTYlKQoKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1ncmFwaGljcy9mb250Y29u
ZmlnL2ZvbnRjb25maWcvcmV2ZXJ0LXN0YXRpYy1wa2djb25maWcucGF0Y2ggYi9tZXRhL3JlY2lw
ZXMtZ3JhcGhpY3MvZm9udGNvbmZpZy9mb250Y29uZmlnL3JldmVydC1zdGF0aWMtcGtnY29uZmln
LnBhdGNoCmluZGV4IDQzMzdkYTcyNGYuLjQ3NjliNjgwMzMgMTAwNjQ0Ci0tLSBhL21ldGEvcmVj
aXBlcy1ncmFwaGljcy9mb250Y29uZmlnL2ZvbnRjb25maWcvcmV2ZXJ0LXN0YXRpYy1wa2djb25m
aWcucGF0Y2gKKysrIGIvbWV0YS9yZWNpcGVzLWdyYXBoaWNzL2ZvbnRjb25maWcvZm9udGNvbmZp
Zy9yZXZlcnQtc3RhdGljLXBrZ2NvbmZpZy5wYXRjaApAQCAtMSw0ICsxLDQgQEAKLUZyb20gMWRl
Nzc1MTgwMjE5YTU3Yzg1YTBjZGNjNjJmYzY0ODJlZjhlNTgxZSBNb24gU2VwIDE3IDAwOjAwOjAw
IDIwMDEKK0Zyb20gNTliZGJiZjkyY2U2OGM0ZDZlZGQ0ZTA3Mzc1ZTdmNGUwM2RhN2UxMyBNb24g
U2VwIDE3IDAwOjAwOjAwIDIwMDEKIEZyb206IEtoZW0gUmFqIDxyYWoua2hlbUBnbWFpbC5jb20+
CiBEYXRlOiBUaHUsIDIzIEFwciAyMDE1IDIwOjM1OjMyIC0wNzAwCiBTdWJqZWN0OiBbUEFUQ0hd
IGZvbnRjb25maWc6IEZpeCBwa2djb25maWcgZmlsZSBnZW5lcmF0aW9uIHRvIG5vdCBoYXZlCmRp
ZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZ3JhcGhpY3MvZm9udGNvbmZpZy9mb250Y29uZmlnXzIu
MTguMy5iYiBiL21ldGEvcmVjaXBlcy1ncmFwaGljcy9mb250Y29uZmlnL2ZvbnRjb25maWdfMi4x
OC40LmJiCnNpbWlsYXJpdHkgaW5kZXggOTYlCnJlbmFtZSBmcm9tIG1ldGEvcmVjaXBlcy1ncmFw
aGljcy9mb250Y29uZmlnL2ZvbnRjb25maWdfMi4xOC4zLmJiCnJlbmFtZSB0byBtZXRhL3JlY2lw
ZXMtZ3JhcGhpY3MvZm9udGNvbmZpZy9mb250Y29uZmlnXzIuMTguNC5iYgppbmRleCAxNjAzN2Fl
YWEzLi45NjBlZGJlY2M4IDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtZ3JhcGhpY3MvZm9udGNv
bmZpZy9mb250Y29uZmlnXzIuMTguMy5iYgorKysgYi9tZXRhL3JlY2lwZXMtZ3JhcGhpY3MvZm9u
dGNvbmZpZy9mb250Y29uZmlnXzIuMTguNC5iYgpAQCAtMjMsNyArMjMsNyBAQCBERVBFTkRTID0g
ImV4cGF0IGZyZWV0eXBlIHpsaWIgZ3BlcmYtbmF0aXZlIHV0aWwtbGludXgiCiBTUkNfVVJJID0g
Imh0dHBzOi8vZ2l0bGFiLmZyZWVkZXNrdG9wLm9yZy9hcGkvdjQvcHJvamVjdHMvODkwL3BhY2th
Z2VzL2dlbmVyaWMvZm9udGNvbmZpZy8ke1BWfS9mb250Y29uZmlnLSR7UFZ9LnRhci54eiBcCiAg
ICAgICAgICAgIGZpbGU6Ly9yZXZlcnQtc3RhdGljLXBrZ2NvbmZpZy5wYXRjaCBcCiAgICAgICAg
ICAgICIKLVNSQ19VUklbc2hhMjU2c3VtXSA9ICI0ZjdiNTU0YTM4Y2RmNzhjMDMzZjY2NmM4ODcx
ZjM3NDllMTRhMDk0ZjY1YTA3ZjYzMGM5MWVkMGI0M2QzNWUzIgorU1JDX1VSSVtzaGEyNTZzdW1d
ID0gIjk1MDEzNjM3ZWZmNWY4MWQ0ODcxZGQxNmNkMDk4YzI3MzI2NGMxNmQwZjlmMGIyN2NjNDNi
ODFiMjc5NGJlZTMiCiAKIFVQU1RSRUFNX0NIRUNLX1VSSSA9ICJodHRwczovL2dpdGxhYi5mcmVl
ZGVza3RvcC5vcmcvZm9udGNvbmZpZy9mb250Y29uZmlnLy0vdGFncyIKIFVQU1RSRUFNX0NIRUNL
X1JFR0VYID0gInJlbGVhc2VzLyg/UDxwdmVyPi4rKSIKLS0gCjIuNDcuMQoK

--===============1305034418778594909==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="fontconfig-changelog.txt"

VmVyc2lvbiAyLjE4LjQKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgMjAyNi0xMS0xOAoy
LjE4LjQKCkFraXJhIFRBR09IICg1KToKICAgICAgR3VhcmQgYWdhaW5zdCBtaXhpbmcgcGxhaW4g
c3RyaW5ncyBhbmQgdHJpcGxlcyBpbiBhbiBGY1N0clNldAogICAgICBGaXggdW5pbml0aWFsaXpl
ZCByZWFkIGZyb20gR05VIHN0ZGVycm9yX3IgdmFyaWFudAogICAgICBIYXJkZW4gYWxsb2NhdGlv
bi1mYWlsdXJlIGhhbmRsaW5nIGZsYWdnZWQgYnkgYW4gT3BlblNjYW5IdWIgYXVkaXQKICAgICAg
Rml4IGNyYXNoIG9uIG9kZC1hZGRyZWVzc2VkIHBhdHRlcm4gc3RyaW5ncwogICAgICBGaXggb3V0
LW9mLWJvdW5kcyBhY2Nlc3MgaW4gRmNDaGFyU2V0TWVyZ2Ugd2hlbiBtZXJnaW5nIHBhZ2UgMHhm
ZmZmCgpEb21pbmlrIFLDtnR0c2NoZXMgKDMpOgogICAgICBGaXggYXJiaXRyYXJ5IGZyZWUgaW4g
Y2FjaGUgdmFsaWRhdGlvbgogICAgICBBZGQgcmVncmVzc2lvbiB0ZXN0cyBmb3IgY2FjaGUgdmFs
dWUgdHlwZSB2YWxpZGF0aW9uCiAgICAgIFZhbGlkYXRlIGNhY2hlIHZhbHVlIHR5cGVzIGFnYWlu
c3QgdGhlaXIgb2JqZWN0CgpKZXJlbXkgSHVkZGxlc3RvbiBTZXF1b2lhICgyKToKICAgICAgRG8g
bm90IGRlcmVmZXJlbmNlIGEgTlVMTCBnbG9iIHN0cmluZwogICAgICBEbyBub3Qgc3RyaXAgYSBj
dXJyZW50IGRpcmVjdG9yeSBwcmVmaXggb2ZmIGFuIGFic29sdXRlIGdsb2IKClRob21hcyBBbmRl
cnNvbiAoMSk6CiAgICAgIFZhbGlkYXRlIHVuc2VyaWFsaXphYmxlIHR5cGVzIGFuZCB2YWx1ZSBi
b3VuZHMgaW4gRmNDYWNoZU9mZnNldHNWYWxpZAoKVG9tIEFuZGVyc29uICgyKToKICAgICAgRml4
IHJhY2UgZHVyaW5nIEZjQ29uZmlnIGluaXRpYWxpemF0aW9uCiAgICAgIERvbid0IHVzZSB0aGUg
ZmFtaWx5IHRhYmxlIGZvciBub24tc3RyaW5nIHRlc3QgdmFsdWVzCg==

--===============1305034418778594909==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-fontconfig-upgrade-2.18.3-2.18.4.patch"

RnJvbSA0NDRlMDkwZWY4ZTg1ZDhhZDg3ZTA0ZDM5MDNiY2I5M2M1YzIyZTI2IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgNCBEZWMgMjAyNiAxNTo0OTo1MyArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIGZv
bnRjb25maWc6IHVwZ3JhZGUgMi4xOC4zIC0+IDIuMTguNApNSU1FLVZlcnNpb246IDEuMApDb250
ZW50LVR5cGU6IHRleHQvcGxhaW47IGNoYXJzZXQ9VVRGLTgKQ29udGVudC1UcmFuc2Zlci1FbmNv
ZGluZzogOGJpdAoKVmVyc2lvbiAyLjE4LjQKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
MjAyNi0xMS0xOAoyLjE4LjQKCkFraXJhIFRBR09IICg1KToKICAgICAgR3VhcmQgYWdhaW5zdCBt
aXhpbmcgcGxhaW4gc3RyaW5ncyBhbmQgdHJpcGxlcyBpbiBhbiBGY1N0clNldAogICAgICBGaXgg
dW5pbml0aWFsaXplZCByZWFkIGZyb20gR05VIHN0ZGVycm9yX3IgdmFyaWFudAogICAgICBIYXJk
ZW4gYWxsb2NhdGlvbi1mYWlsdXJlIGhhbmRsaW5nIGZsYWdnZWQgYnkgYW4gT3BlblNjYW5IdWIg
YXVkaXQKICAgICAgRml4IGNyYXNoIG9uIG9kZC1hZGRyZWVzc2VkIHBhdHRlcm4gc3RyaW5ncwog
ICAgICBGaXggb3V0LW9mLWJvdW5kcyBhY2Nlc3MgaW4gRmNDaGFyU2V0TWVyZ2Ugd2hlbiBtZXJn
aW5nIHBhZ2UgMHhmZmZmCgpEb21pbmlrIFLDtnR0c2NoZXMgKDMpOgogICAgICBGaXggYXJiaXRy
YXJ5IGZyZWUgaW4gY2FjaGUgdmFsaWRhdGlvbgogICAgICBBZGQgcmVncmVzc2lvbiB0ZXN0cyBm
b3IgY2FjaGUgdmFsdWUgdHlwZSB2YWxpZGF0aW9uCiAgICAgIFZhbGlkYXRlIGNhY2hlIHZhbHVl
IHR5cGVzIGFnYWluc3QgdGhlaXIgb2JqZWN0CgpKZXJlbXkgSHVkZGxlc3RvbiBTZXF1b2lhICgy
KToKICAgICAgRG8gbm90IGRlcmVmZXJlbmNlIGEgTlVMTCBnbG9iIHN0cmluZwogICAgICBEbyBu
b3Qgc3RyaXAgYSBjdXJyZW50IGRpcmVjdG9yeSBwcmVmaXggb2ZmIGFuIGFic29sdXRlIGdsb2IK
ClRob21hcyBBbmRlcnNvbiAoMSk6CiAgICAgIFZhbGlkYXRlIHVuc2VyaWFsaXphYmxlIHR5cGVz
IGFuZCB2YWx1ZSBib3VuZHMgaW4gRmNDYWNoZU9mZnNldHNWYWxpZAoKVG9tIEFuZGVyc29uICgy
KToKICAgICAgRml4IHJhY2UgZHVyaW5nIEZjQ29uZmlnIGluaXRpYWxpemF0aW9uCiAgICAgIERv
bid0IHVzZSB0aGUgZmFtaWx5IHRhYmxlIGZvciBub24tc3RyaW5nIHRlc3QgdmFsdWVzCi0tLQog
Li4uL2ZvbnRjb25maWcvZm9udGNvbmZpZy9yZXZlcnQtc3RhdGljLXBrZ2NvbmZpZy5wYXRjaCAg
ICAgICAgIHwgMiArLQogLi4uL2ZvbnRjb25maWcve2ZvbnRjb25maWdfMi4xOC4zLmJiID0+IGZv
bnRjb25maWdfMi4xOC40LmJifSAgIHwgMiArLQogMiBmaWxlcyBjaGFuZ2VkLCAyIGluc2VydGlv
bnMoKyksIDIgZGVsZXRpb25zKC0pCiByZW5hbWUgbWV0YS9yZWNpcGVzLWdyYXBoaWNzL2ZvbnRj
b25maWcve2ZvbnRjb25maWdfMi4xOC4zLmJiID0+IGZvbnRjb25maWdfMi4xOC40LmJifSAoOTYl
KQoKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1ncmFwaGljcy9mb250Y29uZmlnL2ZvbnRjb25m
aWcvcmV2ZXJ0LXN0YXRpYy1wa2djb25maWcucGF0Y2ggYi9tZXRhL3JlY2lwZXMtZ3JhcGhpY3Mv
Zm9udGNvbmZpZy9mb250Y29uZmlnL3JldmVydC1zdGF0aWMtcGtnY29uZmlnLnBhdGNoCmluZGV4
IDQzMzdkYTcyNGYuLjQ3NjliNjgwMzMgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1ncmFwaGlj
cy9mb250Y29uZmlnL2ZvbnRjb25maWcvcmV2ZXJ0LXN0YXRpYy1wa2djb25maWcucGF0Y2gKKysr
IGIvbWV0YS9yZWNpcGVzLWdyYXBoaWNzL2ZvbnRjb25maWcvZm9udGNvbmZpZy9yZXZlcnQtc3Rh
dGljLXBrZ2NvbmZpZy5wYXRjaApAQCAtMSw0ICsxLDQgQEAKLUZyb20gMWRlNzc1MTgwMjE5YTU3
Yzg1YTBjZGNjNjJmYzY0ODJlZjhlNTgxZSBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKK0Zyb20g
NTliZGJiZjkyY2U2OGM0ZDZlZGQ0ZTA3Mzc1ZTdmNGUwM2RhN2UxMyBNb24gU2VwIDE3IDAwOjAw
OjAwIDIwMDEKIEZyb206IEtoZW0gUmFqIDxyYWoua2hlbUBnbWFpbC5jb20+CiBEYXRlOiBUaHUs
IDIzIEFwciAyMDE1IDIwOjM1OjMyIC0wNzAwCiBTdWJqZWN0OiBbUEFUQ0hdIGZvbnRjb25maWc6
IEZpeCBwa2djb25maWcgZmlsZSBnZW5lcmF0aW9uIHRvIG5vdCBoYXZlCmRpZmYgLS1naXQgYS9t
ZXRhL3JlY2lwZXMtZ3JhcGhpY3MvZm9udGNvbmZpZy9mb250Y29uZmlnXzIuMTguMy5iYiBiL21l
dGEvcmVjaXBlcy1ncmFwaGljcy9mb250Y29uZmlnL2ZvbnRjb25maWdfMi4xOC40LmJiCnNpbWls
YXJpdHkgaW5kZXggOTYlCnJlbmFtZSBmcm9tIG1ldGEvcmVjaXBlcy1ncmFwaGljcy9mb250Y29u
ZmlnL2ZvbnRjb25maWdfMi4xOC4zLmJiCnJlbmFtZSB0byBtZXRhL3JlY2lwZXMtZ3JhcGhpY3Mv
Zm9udGNvbmZpZy9mb250Y29uZmlnXzIuMTguNC5iYgppbmRleCAxNjAzN2FlYWEzLi45NjBlZGJl
Y2M4IDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtZ3JhcGhpY3MvZm9udGNvbmZpZy9mb250Y29u
ZmlnXzIuMTguMy5iYgorKysgYi9tZXRhL3JlY2lwZXMtZ3JhcGhpY3MvZm9udGNvbmZpZy9mb250
Y29uZmlnXzIuMTguNC5iYgpAQCAtMjMsNyArMjMsNyBAQCBERVBFTkRTID0gImV4cGF0IGZyZWV0
eXBlIHpsaWIgZ3BlcmYtbmF0aXZlIHV0aWwtbGludXgiCiBTUkNfVVJJID0gImh0dHBzOi8vZ2l0
bGFiLmZyZWVkZXNrdG9wLm9yZy9hcGkvdjQvcHJvamVjdHMvODkwL3BhY2thZ2VzL2dlbmVyaWMv
Zm9udGNvbmZpZy8ke1BWfS9mb250Y29uZmlnLSR7UFZ9LnRhci54eiBcCiAgICAgICAgICAgIGZp
bGU6Ly9yZXZlcnQtc3RhdGljLXBrZ2NvbmZpZy5wYXRjaCBcCiAgICAgICAgICAgICIKLVNSQ19V
Uklbc2hhMjU2c3VtXSA9ICI0ZjdiNTU0YTM4Y2RmNzhjMDMzZjY2NmM4ODcxZjM3NDllMTRhMDk0
ZjY1YTA3ZjYzMGM5MWVkMGI0M2QzNWUzIgorU1JDX1VSSVtzaGEyNTZzdW1dID0gIjk1MDEzNjM3
ZWZmNWY4MWQ0ODcxZGQxNmNkMDk4YzI3MzI2NGMxNmQwZjlmMGIyN2NjNDNiODFiMjc5NGJlZTMi
CiAKIFVQU1RSRUFNX0NIRUNLX1VSSSA9ICJodHRwczovL2dpdGxhYi5mcmVlZGVza3RvcC5vcmcv
Zm9udGNvbmZpZy9mb250Y29uZmlnLy0vdGFncyIKIFVQU1RSRUFNX0NIRUNLX1JFR0VYID0gInJl
bGVhc2VzLyg/UDxwdmVyPi4rKSIKLS0gCjIuNDcuMQoK

--===============1305034418778594909==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/fontconfig/fontconfig-dbg: PKGV changed from 2.18.3 [default] to 2.18.4 [default]
packages/x86-64-v3-poky-linux/fontconfig/fontconfig-dbg: PKGSIZE changed from 3022048 to 3029024 (+0%)
packages/x86-64-v3-poky-linux/fontconfig/fontconfig-dbg: PV changed from "2.18.3" to "2.18.4"
packages/x86-64-v3-poky-linux/fontconfig/fontconfig-dev: PKGV changed from 2.18.3 [default] to 2.18.4 [default]
packages/x86-64-v3-poky-linux/fontconfig/fontconfig-dev: PV changed from "2.18.3" to "2.18.4"
packages/x86-64-v3-poky-linux/fontconfig/fontconfig-doc: PKGV changed from 2.18.3 [default] to 2.18.4 [default]
packages/x86-64-v3-poky-linux/fontconfig/fontconfig-doc: PV changed from "2.18.3" to "2.18.4"
packages/x86-64-v3-poky-linux/fontconfig/fontconfig-locale-ka: PKGV changed from 2.18.3 [default] to 2.18.4 [default]
packages/x86-64-v3-poky-linux/fontconfig/fontconfig-locale-ka: PV changed from "2.18.3" to "2.18.4"
packages/x86-64-v3-poky-linux/fontconfig/fontconfig-locale-zh-cn: PKGV changed from 2.18.3 [default] to 2.18.4 [default]
packages/x86-64-v3-poky-linux/fontconfig/fontconfig-locale-zh-cn: PV changed from "2.18.3" to "2.18.4"
packages/x86-64-v3-poky-linux/fontconfig/fontconfig-src: FILELIST: directory renamed /usr/src/debug/fontconfig/2.18.3/fc-list -> /usr/src/debug/fontconfig/2.18.4/fc-list, directory renamed /usr/src/debug/fontconfig/2.18.3/fc-match -> /usr/src/debug/fontconfig/2.18.4/fc-match, directory renamed /usr/src/debug/fontconfig/2.18.3/src -> /usr/src/debug/fontconfig/2.18.4/src, directory renamed /usr/src/debug/fontconfig/2.18.3/fc-lang -> /usr/src/debug/fontconfig/2.18.4/fc-lang, directory renamed /usr/src/debug/fontconfig/2.18.3/fc-case -> /usr/src/debug/fontconfig/2.18.4/fc-case, directory renamed /usr/src/debug/fontconfig/2.18.3/fc-cache -> /usr/src/debug/fontconfig/2.18.4/fc-cache, directory renamed /usr/src/debug/fontconfig/2.18.3/fc-validate -> /usr/src/debug/fontconfig/2.18.4/fc-validate, directory renamed /usr/src/debug/fontconfig/2.18.3/fc-genericfamily -> /usr/src/debug/fontconfig/2.18.4/fc-genericfamily, directory renamed /usr/src/debug/fontconfig/2.18.3/fc-pattern -> /usr/src/deb
 ug/fontconfig/2.18.4/fc-pattern, directory renamed /usr/src/debug/fontconfig/2.18.3/fc-query -> /usr/src/debug/fontconfig/2.18.4/fc-query, directory renamed /usr/src/debug/fontconfig/2.18.3/fc-cat -> /usr/src/debug/fontconfig/2.18.4/fc-cat, directory renamed /usr/src/debug/fontconfig/2.18.3/fc-scan -> /usr/src/debug/fontconfig/2.18.4/fc-scan, directory renamed /usr/src/debug/fontconfig/2.18.3 -> /usr/src/debug/fontconfig/2.18.4, directory renamed /usr/src/debug/fontconfig/2.18.3/fc-genconf -> /usr/src/debug/fontconfig/2.18.4/fc-genconf, directory renamed /usr/src/debug/fontconfig/2.18.3/fontconfig -> /usr/src/debug/fontconfig/2.18.4/fontconfig, directory renamed /usr/src/debug/fontconfig/2.18.3/fc-conflist -> /usr/src/debug/fontconfig/2.18.4/fc-conflist, directory renamed /usr/src/debug/fontconfig/2.18.3/fc-const -> /usr/src/debug/fontconfig/2.18.4/fc-const
packages/x86-64-v3-poky-linux/fontconfig/fontconfig-src: PKGV changed from 2.18.3 [default] to 2.18.4 [default]
packages/x86-64-v3-poky-linux/fontconfig/fontconfig-src: PKGSIZE changed from 1129859 to 1136556 (+1%)
packages/x86-64-v3-poky-linux/fontconfig/fontconfig-src: PV changed from "2.18.3" to "2.18.4"
packages/x86-64-v3-poky-linux/fontconfig/fontconfig-staticdev: PKGV changed from 2.18.3 [default] to 2.18.4 [default]
packages/x86-64-v3-poky-linux/fontconfig/fontconfig-staticdev: PV changed from "2.18.3" to "2.18.4"
packages/x86-64-v3-poky-linux/fontconfig/fontconfig-utils: PKGV changed from 2.18.3 [default] to 2.18.4 [default]
packages/x86-64-v3-poky-linux/fontconfig/fontconfig-utils: PV changed from "2.18.3" to "2.18.4"
packages/x86-64-v3-poky-linux/fontconfig/fontconfig: PKGV changed from 2.18.3 [default] to 2.18.4 [default]
packages/x86-64-v3-poky-linux/fontconfig/fontconfig: PKGSIZE changed from 662895 to 666991 (+1%)
packages/x86-64-v3-poky-linux/fontconfig/fontconfig: PV changed from "2.18.3" to "2.18.4"
packages/x86-64-v3-poky-linux/fontconfig: SRC_URI changed from "https://gitlab.freedesktop.org/api/v4/projects/890/packages/generic/fontconfig/2.18.3/fontconfig-2.18.3.tar.xz file://revert-static-pkgconfig.patch" to "https://gitlab.freedesktop.org/api/v4/projects/890/packages/generic/fontconfig/2.18.4/fontconfig-2.18.4.tar.xz file://revert-static-pkgconfig.patch"
packages/x86-64-v3-poky-linux/fontconfig: PKGV changed from 2.18.3 [default] to 2.18.4 [default]
packages/x86-64-v3-poky-linux/fontconfig: PV changed from "2.18.3" to "2.18.4"

--===============1305034418778594909==--
