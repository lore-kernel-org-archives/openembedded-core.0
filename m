Received: from a27-45.smtp-out.us-west-2.amazonses.com (a27-45.smtp-out.us-west-2.amazonses.com [54.240.27.45])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.31393.1796196164762922060
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 23:22:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=hPZdjsWo;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=GHJXKnKC;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.45, mailfrom: 010101a235a260d1-a8e3a176-94cd-4072-be6e-5446ca69a37c-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796196164;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date;
	bh=lVK3DB0Zl0GgKJN2qQY/owcWWdisTHYuVMMDE1AQWhg=;
	b=hPZdjsWo5uPebR2DORqiEPA0xujh6P3UvuSLBP9e5kbFXjvrpHFoMBAU483QxzgP
	DcxGVz6Tes15mxp4Z7pPRjn0FW3kWZmNMmo/Vf8Yga0ML9sJ22/+rdAAKKe0Pi1f2M+
	QJ6N9b1IhksMZtuJ3jc5BqkzVkGau8MUpIOmvN10=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796196164;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date:Feedback-ID;
	bh=lVK3DB0Zl0GgKJN2qQY/owcWWdisTHYuVMMDE1AQWhg=;
	b=GHJXKnKCIM5s5zTHWGZgJsjT1z9Pcfio5bdPGqKgEVIghS6a5fXNueW7LHF8aXra
	C/h3cFV2vjs0jQFRsv+OMkoXwAIbNJUU2tBWdgU+zzlyRCsVwk/NKWRny3Cc2I0N77j
	B5kBGade21ZVw91hgRnfCdAaV4gW0CdqEuJ8yld8=
Content-Type: multipart/mixed; boundary="===============7404195109922635234=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: openembedded-core@lists.openembedded.org
Subject: [AUH] openssl: upgrading to 4.1.1 SUCCEEDED
Message-ID: <010101a235a260d1-a8e3a176-94cd-4072-be6e-5446ca69a37c-000000@us-west-2.amazonses.com>
Date: Wed, 2 Dec 2026 07:22:43 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.02-54.240.27.45
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 07:22:54 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251794

--===============7404195109922635234==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64

SGVsbG8sCgp0aGlzIGVtYWlsIGlzIGEgbm90aWZpY2F0aW9uIGZyb20gdGhlIEF1dG8gVXBncmFk
ZSBIZWxwZXIKdGhhdCB0aGUgYXV0b21hdGljIGF0dGVtcHQgdG8gdXBncmFkZSB0aGUgcmVjaXBl
KHMpICpvcGVuc3NsKiB0byAqNC4xLjEqIGhhcyBTdWNjZWVkZWQuCgpOZXh0IHN0ZXBzOgogICAg
LSBhcHBseSB0aGUgcGF0Y2g6IGdpdCBhbSAwMDAxLW9wZW5zc2wtdXBncmFkZS00LjEuMC00LjEu
MS5wYXRjaAogICAgLSBjaGVjayB0aGUgY2hhbmdlcyB0byB1cHN0cmVhbSBwYXRjaGVzIGFuZCBz
dW1tYXJpemUgdGhlbSBpbiB0aGUgY29tbWl0IG1lc3NhZ2UsCiAgICAtIGNvbXBpbGUgYW4gaW1h
Z2UgdGhhdCBjb250YWlucyB0aGUgcGFja2FnZQogICAgLSBwZXJmb3JtIHNvbWUgYmFzaWMgc2Fu
aXR5IHRlc3RzCiAgICAtIGFtZW5kIHRoZSBwYXRjaCBhbmQgc2lnbiBpdCBvZmY6IGdpdCBjb21t
aXQgLXMgLS1yZXNldC1hdXRob3IgLS1hbWVuZAogICAgLSBzZW5kIGl0IHRvIHRoZSBhcHByb3By
aWF0ZSBtYWlsaW5nIGxpc3QKCkFsdGVybmF0aXZlbHksIGlmIHlvdSBiZWxpZXZlIHRoZSByZWNp
cGUgc2hvdWxkIG5vdCBiZSB1cGdyYWRlZCBhdCB0aGlzIHRpbWUsCnlvdSBjYW4gZmlsbCBSRUNJ
UEVfTk9fVVBEQVRFX1JFQVNPTiBpbiByZXNwZWN0aXZlIHJlY2lwZSBmaWxlIHNvIHRoYXQKYXV0
b21hdGljIHVwZ3JhZGVzIHdvdWxkIG5vIGxvbmdlciBiZSBhdHRlbXB0ZWQuCgpQbGVhc2UgcmV2
aWV3IHRoZSBhdHRhY2hlZCBmaWxlcyBmb3IgZnVydGhlciBpbmZvcm1hdGlvbiBhbmQgYnVpbGQv
dXBkYXRlIGZhaWx1cmVzLgpBbnkgcHJvYmxlbSBwbGVhc2UgZmlsZSBhIGJ1ZyBhdCBodHRwczov
L2J1Z3ppbGxhLnlvY3RvcHJvamVjdC5vcmcvZW50ZXJfYnVnLmNnaT9wcm9kdWN0PUF1dG9tYXRl
ZCUyMFVwZGF0ZSUyMEhhbmRsZXIKClJlZ2FyZHMsClRoZSBVcGdyYWRlIEhlbHBlcgoKLS0gPjgg
LS0KRnJvbSBmZTU2M2FlOWRkYzRlZGY1NmRmM2M1NjIzM2VjNTI4NDY4ZGVhNTlhIE1vbiBTZXAg
MTcgMDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5v
cmc+CkRhdGU6IFdlZCwgMiBEZWMgMjAyNiAwNTo0NToyMyArMDAwMApTdWJqZWN0OiBbUEFUQ0hd
IG9wZW5zc2w6IHVwZ3JhZGUgNC4xLjAgLT4gNC4xLjEKTUlNRS1WZXJzaW9uOiAxLjAKQ29udGVu
dC1UeXBlOiB0ZXh0L3BsYWluOyBjaGFyc2V0PVVURi04CkNvbnRlbnQtVHJhbnNmZXItRW5jb2Rp
bmc6IDhiaXQKCiMjIyBDaGFuZ2VzIGJldHdlZW4gNC4xLjAgYW5kIDQuMS4xIFsxIERlYyAyMDI2
XQogICBTZXZlcml0eTogTW9kZXJhdGUKCiAgIElzc3VlIHN1bW1hcnk6IEEgVExTIGNsaWVudCB1
c2luZyBFbmNyeXB0ZWQgQ2xpZW50IEhlbGxvIChFQ0gpIGNhbiBiZSBtYWRlCiAgIHRvIGFjY2Vw
dCBhIGNlcnRpZmljYXRlIGZvciBhIGRvbWFpbiBjaG9zZW4gYnkgYW4gYXR0YWNrZXIgYXMgdmFs
aWQKICAgZm9yIHRoZSBzZXJ2ZXIgbmFtZSB0aGUgYXBwbGljYXRpb24gcmVxdWVzdGVkLgoKICAg
SW1wYWN0IHN1bW1hcnk6IEFuIGF0dGFja2VyIHdobyBjYW4gZm9yZ2UgRE5TIHJlc3BvbnNlcyB0
byBhIGNsaWVudCBjYW4KICAgaW1wZXJzb25hdGUgYW55IHNlcnZlciB0aGUgY2xpZW50IGNvbm5l
Y3RzIHRvIHVzaW5nIEVDSC4gIFRoZSBjbGllbnQKICAgdGhlbiBzZW5kcyBpdHMgYXBwbGljYXRp
b24gZGF0YSB0byB0aGUgYXR0YWNrZXIgYW5kIGFjY2VwdHMgdGhlIGF0dGFja2VyJ3MKICAgcmVz
cG9uc2VzIGFzIGNvbWluZyBmcm9tIHRoZSByZXF1ZXN0ZWQgc2VydmVyLgoKICAgUmVwb3J0ZWQg
Ynk6IEFudGhyb3BpYydzIE9TUyBTY2FubmVyIChmaW5kaW5nIEFOVC0yMDI2LUJHNk5KTzRVKSwK
ICAgTGF1cmVudCBHYWZmaWUgKHNlY29yaXpvbi5jb20pLCBJZ29yIE1vcmdlbnN0ZXJuaSBhbmQg
S2hhbGVkIFN1bGltYW4gKEFpc2xlCiAgIFJlc2VhcmNoKSwgU2FiaXRoIFNhaGViLgoKICAgKFtD
VkUtMjAyNi0xMjA2NjVdKQogICAqU2FiaXRoIFNhaGViKgogICBTZXZlcml0eTogTW9kZXJhdGUK
CiAgIElzc3VlIHN1bW1hcnk6IEFuIGFwcGxpY2F0aW9uIHRoYXQgcGFyc2VzIGEgbWFsaWNpb3Vz
bHkgY3JhZnRlZCBERVIgQ1JMLAogICBjZXJ0aWZpY2F0ZSBvciBDU1IgZnJvbSBhIGJ1ZmZlciBs
YXJnZXIgdGhhbiA0IEdpQiBtYXkgdHJpZ2dlciBhIGhlYXAgYnVmZmVyCiAgIG92ZXJmbG93IHdo
ZW4gT3BlblNTTCByZS1lbmNvZGVzIHRoZSBpdGVtJ3MgY2FjaGVkIGVuY29kaW5nLgoKICAgSW1w
YWN0IHN1bW1hcnk6IEFuIGF0dGFja2VyIHdobyBzdXBwbGllcyBhIGNyYWZ0ZWQgQ1JMLCBjZXJ0
aWZpY2F0ZSBvciBDU1IKICAgdG8gYW4gYXBwbGljYXRpb24gdGhhdCBwYXJzZXMgdW50cnVzdGVk
IERFUiBmcm9tIGEgYnVmZmVyIGxhcmdlciB0aGFuIDQgR2lCCiAgIGNhdXNlcyBhIGhlYXAgb3V0
LW9mLWJvdW5kcyB3cml0ZSBvZiBhdHRhY2tlci1jb250cm9sbGVkIGRhdGEsIGNyYXNoaW5nCiAg
IHRoZSBwcm9jZXNzLCByZXN1bHRpbmcgaW4gRGVuaWFsIG9mIFNlcnZpY2UuCgogICBSZXBvcnRl
ZCBieTogQmhhYmFuaSBTYW5rYXIgRGFzLgogICAoW0NWRS0yMDI2LTEyMDY2N10pCiAgICpOaWtv
bGEgUGFqa292c2vDvSBhbmQgQmhhYmFuaSBTYW5rYXIgRGFzKgogICBTZXZlcml0eTogTW9kZXJh
dGUKCiAgIElzc3VlIHN1bW1hcnk6IEEgcGVlciB0aGF0IGNhbiBtYWtlIGFuIE9wZW5TU0wgVExT
IG9yIERUTFMgc2VydmVyIHByb2Nlc3MKICAgcmVwZWF0ZWQgYENsaWVudEhlbGxvYHMgb24gdGhl
IHNhbWUgY29ubmVjdGlvbiwgY2F1c2VzIHRoZSBzZXJ2ZXIgdG8gYXBwZW5kCiAgIGV2ZXJ5IG1l
c3NhZ2UgdG8gYSBwZXItY29ubmVjdGlvbiBidWZmZXIgd2l0aG91dCBhbnkgbGltaXQuICBUaGlz
IGhhcHBlbnMKICAgZXZlbiBpZiB0aGUgc2VydmVyIGRvZXMgbm90IHVzZSBFQ0ggKEVuY3J5cHRl
ZCBDbGllbnQgSGVsbG8pIHN1cHBvcnQuCgogICBJbXBhY3Qgc3VtbWFyeTogQW4gdW5hdXRoZW50
aWNhdGVkIHBlZXIgY2FuIGV4aGF1c3QgYSBzZXJ2ZXIncyBtZW1vcnkKICAgYnkgc2VuZGluZyBg
Q2xpZW50SGVsbG9gcyB0aGF0IHRoZSBzZXJ2ZXIgcmV0YWlucywgY2F1c2luZyBEZW5pYWwgb2Yg
U2VydmljZS4KICAgU2VydmVycyBpbiB0aGVpciBkZWZhdWx0IGNvbmZpZ3VyYXRpb24gYXJlIGFm
ZmVjdGVkLCBpbmNsdWRpbmcgVExTLTEuMi1vbmx5CiAgIHNlcnZlcnMuICBUaGUgYXR0YWNrZXIg
bXVzdCBzZW5kIGFzIG11Y2ggZGF0YSBhcyBpcyByZXRhaW5lZCwgYW5kIHRoZSBtZW1vcnkKICAg
aXMgcmVsZWFzZWQgd2hlbiB0aGUgY29ubmVjdGlvbiBpcyBmcmVlZC4KCiAgIFJlcG9ydGVkLWJ5
OiBBbnRocm9waWMncyBPU1MgU2Nhbm5lciAoZmluZGluZyBBTlQtMjAyNi04SVVQVjhTQiksCiAg
IEFyZWcgR2FzcGFyeWFuLgoKICAgKFtDVkUtMjAyNi0xMjM3ODBdKQogICAqTWF0dCBDYXN3ZWxs
KgogICBTZXZlcml0eTogTG93CgogICBJc3N1ZSBzdW1tYXJ5OiBBIHNlcnZlciBjb25maWd1cmVk
IHdpdGggdGhlIFN1aXRlIEIgY2VydGlmaWNhdGUgZmxhZyB0aHJvdWdoCiAgIGBTU0xfQ1RYX3Nl
dF9jZXJ0X2ZsYWdzKClgIGFuZCB3aXRoIFRMUyAxLjMgZW5hYmxlZCBtYXkgcmVhZCBwYXN0IHRo
ZSBlbmQgb2YKICAgYSBmaXhlZCBncm91cCBsaXN0IHdoZW4gaXQgcHJvY2Vzc2VzIGEgYENsaWVu
dEhlbGxvYCB3aG9zZSBgc3VwcG9ydGVkX2dyb3Vwc2AKICAgYW5kIGBrZXlfc2hhcmVgIGNvbnRh
aW4gbm8gU3VpdGUgQiBncm91cC4KCiAgIEltcGFjdCBzdW1tYXJ5OiBBIHJlbW90ZSBjbGllbnQg
Y2FuIHNlbmQgYSBgQ2xpZW50SGVsbG9gIHRoYXQgbWFrZXMKICAgdGhlIHNlcnZlciByZWFkIHBh
c3QgdGhlIGVuZCBvZiBhIHN0YXRpYyBhcnJheS4gIFRoZSB2YWx1ZXMgcmVhZCBhcmUgbmV2ZXIK
ICAgcmV0dXJuZWQgdG8gdGhlIGNsaWVudCwgc28gbm8gbWVtb3J5IGlzIGRpc2Nsb3NlZDsgIG9u
IGJ1aWxkcyB3aXRoIHNhbml0aXplcnMKICAgb3IgaGFyZGVuZWQgYWxsb2NhdG9ycyB0aGUgcmVh
ZCBtYXkgY3Jhc2ggdGhlIHByb2Nlc3MsIGNhdXNpbmcgRGVuaWFsCiAgIG9mIFNlcnZpY2UuCgog
ICBSZXBvcnRlZCBieTogTGF1cmVudCBHYWZmaWUgKHNlY29yaXpvbi5jb20pLgoKICAgKFtDVkUt
MjAyNi0zNTE5MF0pCiAgIDwhLS0gLS0+CgogICAqRGFuaWVsIEt1YmVjKgogICBTZXZlcml0eTog
TG93CgogICBJc3N1ZSBzdW1tYXJ5OiBBIFFVSUMgcGVlciB0aGF0IHNlbmRzIG1hbnkgc21hbGwg
b3V0LW9mLW9yZGVyIGBTVFJFQU1gCiAgIGZyYWdtZW50cyB3aGlsZSB3aXRoaG9sZGluZyB0aGUg
Zmlyc3QgYnl0ZSBvZiB0aGUgc3RyZWFtIG1heSBjYXVzZSBPcGVuU1NMCiAgIFFVSUMgc3RhY2sg
dG8gYnVmZmVyIGEgbGFyZ2UgbnVtYmVyIG9mIHJlYXNzZW1ibHkgbm9kZXMgb2NjdXB5aW5nIG11
Y2gKICAgbGFyZ2VyIG1lbW9yeSB0aGFuIHRoZSBhY3R1YWwgZGF0YSBzZW50LgoKICAgSW1wYWN0
IHN1bW1hcnk6IEEgcmVtb3RlIHBlZXIgY2FuIHBpbiBsYXJnZSBhbW91bnRzIG9mIG1lbW9yeSBv
biBhIHNlcnZlcgogICB0aGF0IGFjY2VwdHMgaW5jb21pbmcgUVVJQyBzdHJlYW1zLCBwb3RlbnRp
YWxseSBleGhhdXN0aW5nIG1lbW9yeSBhbmQKICAgY2F1c2luZyBEZW5pYWwgb2YgU2VydmljZS4K
CiAgIEEgcmVjZWl2ZXIgbm93IGJ1ZmZlcnMgYXQgbW9zdCAxMDI0IGRpc2pvaW50IHJhbmdlcyBv
ZiBvdXQtb2Ytb3JkZXIKICAgZGF0YSBwZXIgc3RyZWFtLiAgQSBwZWVyIHRoYXQgZXhjZWVkcyB0
aGUgbGltaXQgaXMgdHJlYXRlZCBhcyB2aW9sYXRpbmcKICAgZmxvdyBjb250cm9sIGFuZCB0aGUg
Y29ubmVjdGlvbiBpcyBjbG9zZWQgd2l0aCBgRkxPV19DT05UUk9MX0VSUk9SYC4KCiAgIFJlcG9y
dGVkIGJ5OiBEdWMgQW5oIEx1dSAoVW5pdmVyc2l0eSBvZiBNZWxib3VybmUpIGFuZCBKaXdvbyBL
aW0gKEFycGUpLgoKICAgKFtDVkUtMjAyNi04NDc4NV0pCiAgIDwhLS0gLS0+CgogICAqRHVjIEFu
aCBMdXUqCiAgIFNldmVyaXR5OiBMb3cKCiAgIElzc3VlIHN1bW1hcnk6IEEgREFORS1lbmFibGVk
IFRMUyBjbGllbnQgbWF5IGNyYXNoIGJ5IGRlcmVmZXJlbmNpbmcgYSBOVUxMCiAgIHBvaW50ZXIg
d2hlbiBwcm9jZXNzaW5nIGFuIHVudXN1YWwgY29tYmluYXRpb24gb2YgY2VydGlmaWNhdGUgYW5k
IFRMU0EKICAgcmVjb3Jkcy4KCiAgIEltcGFjdCBzdW1tYXJ5OiBUaGUgaW1wYWN0IGlzIGxpbWl0
ZWQgdG8gYSBjbGllbnQgY3Jhc2ggKHBvdGVudGlhbCBEZW5pYWwKICAgb2YgU2VydmljZSkuCgog
ICBSZXBvcnRlZCBieTogU2FuamF5IFJhd2F0IGFuZCBNb2hhbW1lZCBBbHF1cmFpbmkgKEhVTUFJ
TikuCgogICAoW0NWRS0yMDI2LTg0Nzg2XSkKICAgPCEtLSAtLT4KCiAgICpWaWt0b3IgRHVraG92
bmkqCiAgIFNldmVyaXR5OiBMb3cKCiAgIElzc3VlIHN1bW1hcnk6IGBCSU9fZGdyYW1fZGV0ZWN0
X3BlZXJfYWRkcigpYCByZXR1cm5zIHVuaW5pdGlhbGlzZWQgc3RhY2sKICAgZGF0YSBhcyBwYXJ0
IG9mIGFuIGFkZHJlc3MgZm9yIG5vbi1JUHY0IHNvY2tldHMsIHRoYXQgaXMgdGhlbiB1c2VkIGlu
IFFVSUMKICAgYXV0b21hdGljIHBlZXIgZGV0ZWN0aW9uIGNvZGUgYXMgdGhlIGRlc3RpbmF0aW9u
IGZvciBvdXRnb2luZyBwYWNrZXRzLgoKICAgSW1wYWN0IHN1bW1hcnk6IEFwcGxpY2F0aW9ucyB1
c2luZyBRVUlDJ3MgYXV0b21hdGVkIHBlZXIgZGV0ZWN0aW9uIG1lY2hhbmlzbQogICBtYXkgcmVj
ZWl2ZSBhbiBpbnZhbGlkIGFkZHJlc3MsIGxlYWRpbmcgdG8gY29ubmVjdGlvbiBsb3NzIGFuZCBk
aXNjbG9zdXJlIG9mCiAgIHVuaW5pdGlhbGl6ZWQgc3RhY2sgZGF0YSB0byBhbiBhdHRhY2tlciBv
YnNlcnZpbmcgdGhlIG91dGdvaW5nIG5ldHdvcmsKICAgdHJhZmZpYy4KCiAgIFJlcG9ydGVkIGJ5
OiBKYWVodW4gTGVlLgoKICAgKFtDVkUtMjAyNi04ODgyMl0pCiAgIDwhLS0gLS0+CgogICAqTmVp
bCBIb3JtYW4qCiAgIFNldmVyaXR5OiBMb3cKCiAgIElzc3VlIHN1bW1hcnk6IFRoZSBBRVMtR0NN
LVNJViBpbXBsZW1lbnRhdGlvbiB0cmVhdHMgYSB6ZXJvLWxlbmd0aAogICBBZGRpdGlvbmFsIEF1
dGhlbnRpY2F0ZWQgRGF0YSAoQUFEKSB1cGRhdGUgYXMgYSByZXNldCBvZiBhbGwgdGhlIEFBRAog
ICBzdXBwbGllZCBzbyBmYXIsIGluc3RlYWQgb2YgbGVhdmluZyB0aGUgQUFEIHVuY2hhbmdlZC4g
QW4gYXBwbGljYXRpb24gdGhhdAogICBzdXBwbGllcyBpdHMgQUFEIGluIHNldmVyYWwgZgoKW0No
YW5nZWxvZyB0cnVuY2F0ZWQgYXMgaXQgZXhjZWVkcyA1MDAwIGNoYXJhY3RlcnM7CnRoZSBmdWxs
IGNoYW5nZWxvZyBjYW4gYmUgZm91bmQgaW4gYW4gYXR0YWNobWVudCB0byB0aGUgQVVIIGVtYWls
XQotLS0KIC4uLi9vcGVuc3NsLzAwMDEtQ29uZmlndXJlLWRvLW5vdC10d2Vhay1taXBzLWNmbGFn
cy5wYXRjaCAgIHwgMiArLQogLi4uaWxkaW5mby1zdHJpcC1zeXNyb290LWFuZC1kZWJ1Zy1wcmVm
aXgtbWFwLWZyb20tY28ucGF0Y2ggfCA2ICsrKy0tLQogLi4uL29wZW5zc2wve29wZW5zc2xfNC4x
LjAuYmIgPT4gb3BlbnNzbF80LjEuMS5iYn0gICAgICAgICAgfCAyICstCiAzIGZpbGVzIGNoYW5n
ZWQsIDUgaW5zZXJ0aW9ucygrKSwgNSBkZWxldGlvbnMoLSkKIHJlbmFtZSBtZXRhL3JlY2lwZXMt
Y29ubmVjdGl2aXR5L29wZW5zc2wve29wZW5zc2xfNC4xLjAuYmIgPT4gb3BlbnNzbF80LjEuMS5i
Yn0gKDk5JSkKCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtY29ubmVjdGl2aXR5L29wZW5zc2wv
b3BlbnNzbC8wMDAxLUNvbmZpZ3VyZS1kby1ub3QtdHdlYWstbWlwcy1jZmxhZ3MucGF0Y2ggYi9t
ZXRhL3JlY2lwZXMtY29ubmVjdGl2aXR5L29wZW5zc2wvb3BlbnNzbC8wMDAxLUNvbmZpZ3VyZS1k
by1ub3QtdHdlYWstbWlwcy1jZmxhZ3MucGF0Y2gKaW5kZXggMjk5MTA4MmE1Zi4uYjU2NTQ3ZTk1
MSAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWNvbm5lY3Rpdml0eS9vcGVuc3NsL29wZW5zc2wv
MDAwMS1Db25maWd1cmUtZG8tbm90LXR3ZWFrLW1pcHMtY2ZsYWdzLnBhdGNoCisrKyBiL21ldGEv
cmVjaXBlcy1jb25uZWN0aXZpdHkvb3BlbnNzbC9vcGVuc3NsLzAwMDEtQ29uZmlndXJlLWRvLW5v
dC10d2Vhay1taXBzLWNmbGFncy5wYXRjaApAQCAtMSw0ICsxLDQgQEAKLUZyb20gODlkMjcwMmUw
MGIwODI2ZmRlZDgyYjA2YTk4NjZlMGZlNzM4MDU0MCBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEK
K0Zyb20gNGE5ZTViNDhlYjE1NGZmZWY2NjJjODA1MTEwYjYwYzc0NGJjNDZlZSBNb24gU2VwIDE3
IDAwOjAwOjAwIDIwMDEKIEZyb206IEFsZXhhbmRlciBLYW5hdmluIDxhbGV4QGxpbnV0cm9uaXgu
ZGU+CiBEYXRlOiBUdWUsIDMwIE1heSAyMDIzIDA5OjExOjI3IC0wNzAwCiBTdWJqZWN0OiBbUEFU
Q0hdIENvbmZpZ3VyZTogZG8gbm90IHR3ZWFrIG1pcHMgY2ZsYWdzCmRpZmYgLS1naXQgYS9tZXRh
L3JlY2lwZXMtY29ubmVjdGl2aXR5L29wZW5zc2wvb3BlbnNzbC8wMDAxLWJ1aWxkaW5mby1zdHJp
cC1zeXNyb290LWFuZC1kZWJ1Zy1wcmVmaXgtbWFwLWZyb20tY28ucGF0Y2ggYi9tZXRhL3JlY2lw
ZXMtY29ubmVjdGl2aXR5L29wZW5zc2wvb3BlbnNzbC8wMDAxLWJ1aWxkaW5mby1zdHJpcC1zeXNy
b290LWFuZC1kZWJ1Zy1wcmVmaXgtbWFwLWZyb20tY28ucGF0Y2gKaW5kZXggMDRmNDZhM2QzZS4u
ZjJhMjU5ODc0ZiAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWNvbm5lY3Rpdml0eS9vcGVuc3Ns
L29wZW5zc2wvMDAwMS1idWlsZGluZm8tc3RyaXAtc3lzcm9vdC1hbmQtZGVidWctcHJlZml4LW1h
cC1mcm9tLWNvLnBhdGNoCisrKyBiL21ldGEvcmVjaXBlcy1jb25uZWN0aXZpdHkvb3BlbnNzbC9v
cGVuc3NsLzAwMDEtYnVpbGRpbmZvLXN0cmlwLXN5c3Jvb3QtYW5kLWRlYnVnLXByZWZpeC1tYXAt
ZnJvbS1jby5wYXRjaApAQCAtMSw0ICsxLDQgQEAKLUZyb20gNGRmOTI0NjMyNTJmOGYwNjk1ZGIw
MTQzZDNhMjY1NjZhMTczNmIyYyBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKK0Zyb20gNjI1ZjU4
ZWJjMmM4MWJlZTVmZDAxMTQ2MTU2ZjJlZTQ0Y2M3NGY3MiBNb24gU2VwIDE3IDAwOjAwOjAwIDIw
MDEKIEZyb206ID0/VVRGLTg/cT9NYXJ0aW49MjBIdW5kZWI9QzM9QjhsbD89IDxtYXJ0aW5AZ2Vh
bml4LmNvbT4KIERhdGU6IFR1ZSwgNiBOb3YgMjAxOCAxNDo1MDo0NyArMDEwMAogU3ViamVjdDog
W1BBVENIXSBidWlsZGluZm86IHN0cmlwIHN5c3Jvb3QgYW5kIGRlYnVnLXByZWZpeC1tYXAgZnJv
bSBjb21waWxlcgpAQCAtMzQsMTAgKzM0LDEwIEBAIFNpZ25lZC1vZmYtYnk6IEtoZW0gUmFqIDxy
YWoua2hlbUBnbWFpbC5jb20+CiAgMiBmaWxlcyBjaGFuZ2VkLCAxNiBpbnNlcnRpb25zKCspLCAy
IGRlbGV0aW9ucygtKQogCiBkaWZmIC0tZ2l0IGEvQ29uZmlndXJhdGlvbnMvdW5peC1NYWtlZmls
ZS50bXBsIGIvQ29uZmlndXJhdGlvbnMvdW5peC1NYWtlZmlsZS50bXBsCi1pbmRleCBmOGE1YjE2
Li44MDc0MzlmIDEwMDY0NAoraW5kZXggZTEwZDQyNC4uOWQwOWViMCAxMDA2NDQKIC0tLSBhL0Nv
bmZpZ3VyYXRpb25zL3VuaXgtTWFrZWZpbGUudG1wbAogKysrIGIvQ29uZmlndXJhdGlvbnMvdW5p
eC1NYWtlZmlsZS50bXBsCi1AQCAtNTMyLDEzICs1MzIsMjcgQEAgQklOX0VYX0xJQlM9JChDTkZf
RVhfTElCUykgJChFWF9MSUJTKQorQEAgLTU2OCwxMyArNTY4LDI3IEBAIEJJTl9FWF9MSUJTPSQo
Q05GX0VYX0xJQlMpICQoRVhfTElCUykKICBDTU9DS0FfTElCUz17LSAkY29uZmlne2Ntb2NrYV9s
aWJzfSAvLyAnJyAtfQogIERFVE9VUlNfTElCUz17LSAkY29uZmlne2RldG91cnNfbGlic30gLy8g
JycgLX0KICAKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1jb25uZWN0aXZpdHkvb3BlbnNzbC9v
cGVuc3NsXzQuMS4wLmJiIGIvbWV0YS9yZWNpcGVzLWNvbm5lY3Rpdml0eS9vcGVuc3NsL29wZW5z
c2xfNC4xLjEuYmIKc2ltaWxhcml0eSBpbmRleCA5OSUKcmVuYW1lIGZyb20gbWV0YS9yZWNpcGVz
LWNvbm5lY3Rpdml0eS9vcGVuc3NsL29wZW5zc2xfNC4xLjAuYmIKcmVuYW1lIHRvIG1ldGEvcmVj
aXBlcy1jb25uZWN0aXZpdHkvb3BlbnNzbC9vcGVuc3NsXzQuMS4xLmJiCmluZGV4IGE3YTRiZWM4
NzQuLjgwMjNkZGI1NDkgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1jb25uZWN0aXZpdHkvb3Bl
bnNzbC9vcGVuc3NsXzQuMS4wLmJiCisrKyBiL21ldGEvcmVjaXBlcy1jb25uZWN0aXZpdHkvb3Bl
bnNzbC9vcGVuc3NsXzQuMS4xLmJiCkBAIC0xNyw3ICsxNyw3IEBAIFNSQ19VUkk6YXBwZW5kOmNs
YXNzLW5hdGl2ZXNkayA9ICIgXAogICAgICAgICAgICBmaWxlOi8vZW52aXJvbm1lbnQuZC1vcGVu
c3NsLnNoIFwKICAgICAgICAgICAgIgogCi1TUkNfVVJJW3NoYTI1NnN1bV0gPSAiNTBjMTdiYWY1
NGNiMDA4ZjZjZTQyZDUwZGViNGIyODA1MGExYWFkNzExNjM2Y2FiZDRiMjQxYzdlOTBjYzJmZCIK
K1NSQ19VUklbc2hhMjU2c3VtXSA9ICJjYjZhMTA4MGVkZDJmNzFmZDBjZjc4NWQ1N2RmNDc5ZmU2
Nzk5OGFhMTY2MTUxZjQwN2NiNTBlNTBkYjhmYzYyIgogCiBpbmhlcml0IGxpYl9wYWNrYWdlIG11
bHRpbGliX2hlYWRlciBwdGVzdCBwZXJsbmF0aXZlIG1hbnBhZ2VzCiAKLS0gCjIuNDcuMQoK

--===============7404195109922635234==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="bitbake-output-qemuarm_musl.txt"

NOTE: Reconnecting to bitbake server...
Loading cache...done.
Loaded 0 entries from dependency cache.
Parsing recipes...done.
Parsing of 963 .bb files complete (0 cached, 963 parsed). 2014 targets, 66 skipped, 0 masked, 0 errors.
NOTE: Resolving any missing task queue dependencies

Build Configuration:
BB_VERSION           = "2.20.0"
BUILD_SYS            = "x86_64-linux"
NATIVELSBSTRING      = "universal"
TARGET_SYS           = "arm-poky-linux-musleabi"
MACHINE              = "qemuarm"
SDKMACHINE           = "x86_64"
DISTRO               = "poky"
DISTRO_VERSION       = "6.1.99+snapshot-8f7b0deeec4adb05c7a47cdc3860c9c28f75df05"
TUNE_FEATURES        = "arm vfp cortexa15 neon thumb callconvention-hard"
meta                 = "tmp-auh-upgrades:8f7b0deeec4adb05c7a47cdc3860c9c28f75df05"
meta-yocto-bsp       
meta-poky            = "master:6ee74fbbe3a36dabb7f8f85ee10691eaf8aa3252"
workspace            = "<unknown>:<unknown>"

Initialising tasks...NOTE: The /proc/pressure files can't be read. Continuing build without monitoring pressure
Sstate summary: Wanted 316 Local 183 Mirrors 0 Missed 133 Current 306 (57% match, 78% complete)
done.
NOTE: Executing Tasks
NOTE: Running setscene task 326 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_populate_lic_setscene)
NOTE: Running setscene task 403 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 413 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 414 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 416 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/procps/procps_4.0.7.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 419 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/psmisc/psmisc_23.7.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 424 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 425 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/sed/sed_4.10.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 427 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_0.9.6.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 430 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 438 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/mpfr/mpfr_4.2.2.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 441 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow-sysroot_4.6.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 443 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/coreutils/coreutils_9.12.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 444 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 452 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 453 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_populate_sysroot_setscene)
NOTE: recipe shadow-sysroot-4.6-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe openssl-4.1.1-r0: task do_populate_lic_setscene: Started
NOTE: recipe bash-5.3-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe bash-5.3-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libcap-ng-0.9.6-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe procps-4.0.7-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe psmisc-23.7-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe sed-4.10-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe mpfr-4.2.2-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gdbm-1.26-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe coreutils-9.12-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe bzip2-1.0.8-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe util-linux-2.42.4-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 455 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/gawk/gawk_5.4.1.bb:do_recipe_qa_setscene)
NOTE: recipe openssl-4.1.1-r0: task do_populate_lic_setscene: Succeeded
NOTE: recipe procps-4.0.7-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe sed-4.10-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe bash-5.3-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 458 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe psmisc-23.7-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 459 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 461 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 464 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.54.1.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 469 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_populate_sysroot_setscene)
NOTE: recipe coreutils-9.12-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 471 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_create_recipe_spdx_setscene)
NOTE: recipe util-linux-2.42.4-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe gdbm-1.26-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 474 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/psmisc/psmisc_23.7.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 475 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/sed/sed_4.10.bb:do_recipe_qa_setscene)
NOTE: recipe shadow-sysroot-4.6-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 479 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libcap-ng-0.9.6-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe base-passwd-3.6.8-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 482 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_populate_sysroot_setscene)
NOTE: recipe mpfr-4.2.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 483 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/perl/perl_5.44.0.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe bash-5.3-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 484 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow-sysroot_4.6.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 485 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/coreutils/coreutils_9.12.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 486 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe bzip2-1.0.8-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 487 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow-sysroot_4.6.bb:do_create_recipe_spdx_setscene)
NOTE: recipe zlib-1.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe make-4.4.1-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe gawk-5.4.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe sqlite3-3_3.54.1-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe zlib-1.4-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libcap-2.78-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe bzip2-1.0.8-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe sed-4.10-r0: task do_recipe_qa_setscene: Started
NOTE: recipe psmisc-23.7-r0: task do_recipe_qa_setscene: Started
NOTE: recipe shadow-sysroot-4.6-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe shadow-sysroot-4.6-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe gdbm-1.26-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gawk-5.4.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe perl-5.44.0-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe make-4.4.1-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 488 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_populate_sysroot_setscene)
NOTE: recipe libcap-2.78-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 492 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 493 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/procps/procps_4.0.7.bb:do_recipe_qa_setscene)
NOTE: recipe zlib-1.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe coreutils-9.12-r0: task do_recipe_qa_setscene: Started
NOTE: recipe bash-5.3-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: Running setscene task 494 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_create_recipe_spdx_setscene)
NOTE: recipe sed-4.10-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 495 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gmp/gmp_6.3.0.bb:do_populate_sysroot_setscene)
NOTE: recipe psmisc-23.7-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe shadow-sysroot-4.6-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe bzip2-1.0.8-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 498 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 499 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_0.9.6.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe base-files-3.0.14-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 500 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 502 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/mpfr/mpfr_4.2.2.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe shadow-sysroot-4.6-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 503 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_create_recipe_spdx_setscene)
NOTE: recipe sqlite3-3_3.54.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe zlib-1.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe perl-5.44.0-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 506 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 508 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 509 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe coreutils-9.12-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe bash-5.3-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 512 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 516 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_recipe_qa_setscene)
NOTE: recipe ptest-runner-2.5.1-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe acl-2.4.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe procps-4.0.7-r0: task do_recipe_qa_setscene: Started
NOTE: recipe ncurses-6.6-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe gmp-6.3.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gdbm-1.26-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 518 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_recipe_qa_setscene)
NOTE: recipe libcap-ng-0.9.6-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe ncurses-6.6-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe readline-8.3-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe mpfr-4.2.2-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe bash-completion-2.18.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe make-4.4.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe procps-4.0.7-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe bzip2-1.0.8-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe acl-2.4.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 519 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow-sysroot_4.6.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 520 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.54.1.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe util-linux-2.42.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe ncurses-6.6-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 521 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/perl/perl_5.44.0.bb:do_recipe_qa_setscene)
NOTE: recipe libcap-ng-0.9.6-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe readline-8.3-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 522 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe mpfr-4.2.2-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 526 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_recipe_qa_setscene)
NOTE: recipe libcap-2.78-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 528 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe base-passwd-3.6.8-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 531 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe make-4.4.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 533 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 534 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc-initial_16.2.bb:do_create_spdx_setscene)
NOTE: recipe shadow-sysroot-4.6-r0: task do_recipe_qa_setscene: Started
NOTE: recipe bzip2-1.0.8-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe ptest-runner-2.5.1-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 535 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/mpfr/mpfr_4.2.2.bb:do_recipe_qa_setscene)
NOTE: recipe gmp-6.3.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 536 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe util-linux-2.42.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 539 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_0.9.6.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 540 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe sqlite3-3_3.54.1-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe ncurses-6.6-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libcap-2.78-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe bash-completion-2.18.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 541 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 542 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 549 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe perl-5.44.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe zlib-1.4-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe shadow-sysroot-4.6-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe gdbm-1.26-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe bash-5.3-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 550 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_recipe_qa_setscene)
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe readline-8.3-r0: task do_recipe_qa_setscene: Started
NOTE: recipe attr-2.6.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe sqlite3-3_3.54.1-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe ptest-runner-2.5.1-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: Running setscene task 552 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gmp/gmp_6.3.0.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe mpfr-4.2.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libcap-ng-0.9.6-r0: task do_recipe_qa_setscene: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe perl-5.44.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe zlib-1.4-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 553 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 554 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_populate_sysroot_setscene)
NOTE: recipe ncurses-6.6-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe bzip2-1.0.8-r0: task do_recipe_qa_setscene: Started
NOTE: recipe bash-5.3-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe shadow-4.20.4-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe gdbm-1.26-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 556 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 557 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe readline-8.3-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 558 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.3.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe ptest-runner-2.5.1-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe mpfr-4.2.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe attr-2.6.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libcap-ng-0.9.6-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 559 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.54.1.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 561 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe base-passwd-3.6.8-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 562 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 563 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 564 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 566 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_recipe_qa_setscene)
NOTE: recipe gmp-6.3.0-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe bash-completion-2.18.0-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe bzip2-1.0.8-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe ncurses-6.6-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe shadow-4.20.4-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 577 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 578 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_recipe_qa_setscene)
NOTE: recipe acl-2.4.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe zlib-1.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe sqlite3-3_3.54.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe gmp-6.3.0-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running setscene task 579 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gmp/gmp_6.3.0.bb:do_recipe_qa_setscene)
NOTE: recipe libpam-1.7.3-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_recipe_qa_setscene: Started
NOTE: recipe gdbm-1.26-r0: task do_recipe_qa_setscene: Started
NOTE: recipe bash-completion-2.18.0-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 580 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_recipe_qa_setscene)
NOTE: recipe zlib-1.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 581 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_recipe_qa_setscene)
NOTE: recipe ncurses-6.6-r0: task do_recipe_qa_setscene: Started
NOTE: recipe shadow-4.20.4-r0: task do_recipe_qa_setscene: Started
NOTE: recipe sqlite3-3_3.54.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe ptest-runner-2.5.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libpam-1.7.3-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe base-passwd-3.6.8-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe gdbm-1.26-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 582 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.3.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 583 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe gmp-6.3.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe acl-2.4.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 584 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 585 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_populate_sysroot_setscene)
NOTE: recipe bash-completion-2.18.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe ncurses-6.6-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe shadow-4.20.4-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_recipe_qa_setscene: Started
NOTE: recipe gmp-6.3.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe bash-completion-2.18.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libpam-1.7.3-r0: task do_recipe_qa_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe acl-2.4.0-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe attr-2.6.0-r0: task do_populate_sysroot_setscene: Started
NOTE: Running task 829 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_fetch)
NOTE: Running task 835 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_fetch)
NOTE: Running task 836 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_fetch)
NOTE: Running task 854 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.3.bb:do_write_config)
NOTE: Running task 871 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gmp/gmp_6.3.0.bb:do_fetch)
NOTE: Running task 877 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_fetch)
NOTE: Running task 878 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/mpfr/mpfr_4.2.2.bb:do_fetch)
NOTE: Running task 886 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_fetch)
NOTE: Running task 896 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/perl/perl_5.44.0.bb:do_fetch)
NOTE: Running task 897 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/sed/sed_4.10.bb:do_fetch)
NOTE: Running task 900 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_recipe_qa)
NOTE: Running task 902 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_fetch)
NOTE: recipe libpam-1.7.3-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe acl-2.4.0-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running task 904 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.3.bb:do_fetch)
NOTE: Running setscene task 586 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_recipe_qa_setscene)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 587 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe zlib-1.4-r0: task do_fetch: Started
NOTE: recipe gdbm-1.26-r0: task do_fetch: Started
NOTE: recipe bzip2-1.0.8-r0: task do_fetch: Started
NOTE: recipe gmp-6.3.0-r0: task do_fetch: Started
NOTE: recipe attr-2.6.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe libcap-2.78-r0: task do_fetch: Started
NOTE: Running setscene task 588 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_populate_sysroot_setscene)
NOTE: recipe zlib-1.4-r0: task do_fetch: Succeeded
NOTE: recipe mpfr-4.2.2-r0: task do_fetch: Started
NOTE: Running setscene task 589 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe ncurses-6.6-r0: task do_fetch: Started
NOTE: recipe libpam-1.7.3-r0: task do_write_config: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_fetch: Started
NOTE: recipe perl-5.44.0-r0: task do_fetch: Started
NOTE: recipe gdbm-1.26-r0: task do_fetch: Succeeded
NOTE: recipe sed-4.10-r0: task do_fetch: Started
NOTE: recipe gmp-6.3.0-r0: task do_fetch: Succeeded
NOTE: recipe libcap-2.78-r0: task do_fetch: Succeeded
NOTE: recipe openssl-4.1.1-r0: task do_recipe_qa: Started
NOTE: Running setscene task 590 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_populate_sysroot_setscene)
NOTE: Running task 905 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_unpack)
NOTE: recipe mpfr-4.2.2-r0: task do_fetch: Succeeded
NOTE: Running task 906 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_unpack)
NOTE: recipe acl-2.4.0-r0: task do_recipe_qa_setscene: Started
NOTE: Running task 907 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gmp/gmp_6.3.0.bb:do_unpack)
NOTE: recipe sed-4.10-r0: task do_fetch: Succeeded
NOTE: recipe base-passwd-3.6.8-r0: task do_fetch: Succeeded
NOTE: recipe libgcc-16.2.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libpam-1.7.3-r0: task do_fetch: Started
NOTE: recipe perl-5.44.0-r0: task do_fetch: Succeeded
NOTE: Running task 908 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_unpack)
NOTE: Running task 909 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/mpfr/mpfr_4.2.2.bb:do_unpack)
NOTE: Running task 911 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/perl/perl_5.44.0.bb:do_unpack)
NOTE: recipe libpam-1.7.3-r0: task do_write_config: Succeeded
NOTE: recipe libpam-1.7.3-r0: task do_fetch: Succeeded
NOTE: Running task 912 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.3.bb:do_unpack)
NOTE: Running task 913 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/sed/sed_4.10.bb:do_unpack)
NOTE: recipe opkg-utils-0.7.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libtool-cross-2.6.2-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe acl-2.4.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe attr-2.6.0-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: Running task 915 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_fetch)
NOTE: recipe zlib-1.4-r0: task do_unpack: Started
NOTE: recipe libgcc-16.2.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe gdbm-1.26-r0: task do_unpack: Started
NOTE: recipe gmp-6.3.0-r0: task do_unpack: Started
NOTE: Running setscene task 591 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libcap-2.78-r0: task do_unpack: Started
NOTE: recipe mpfr-4.2.2-r0: task do_unpack: Started
NOTE: recipe perl-5.44.0-r0: task do_unpack: Started
NOTE: recipe bzip2-1.0.8-r0: task do_fetch: Succeeded
NOTE: Running task 916 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_unpack)
NOTE: recipe zlib-1.4-r0: task do_unpack: Succeeded
NOTE: Running task 917 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_patch)
NOTE: recipe gdbm-1.26-r0: task do_unpack: Succeeded
NOTE: recipe sed-4.10-r0: task do_unpack: Started
NOTE: recipe attr-2.6.0-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe libpam-1.7.3-r0: task do_unpack: Started
NOTE: Running setscene task 592 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_recipe_qa_setscene)
NOTE: recipe libcap-2.78-r0: task do_unpack: Succeeded
NOTE: Running task 918 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_patch)
NOTE: Running task 919 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_patch)
NOTE: recipe acl-2.4.0-r0: task do_fetch: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 593 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe musl-1.2.6+git-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe acl-2.4.0-r0: task do_fetch: Succeeded
NOTE: Running task 920 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_unpack)
NOTE: recipe libtool-cross-2.6.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 594 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe ncurses-6.6-r0: task do_fetch: Succeeded
NOTE: recipe bzip2-1.0.8-r0: task do_unpack: Started
NOTE: recipe zlib-1.4-r0: task do_patch: Started
NOTE: Running setscene task 595 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_populate_sysroot_setscene)
NOTE: recipe mpfr-4.2.2-r0: task do_unpack: Succeeded
NOTE: recipe attr-2.6.0-r0: task do_recipe_qa_setscene: Started
NOTE: Running task 921 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/mpfr/mpfr_4.2.2.bb:do_patch)
NOTE: recipe libpam-1.7.3-r0: task do_unpack: Succeeded
NOTE: recipe gdbm-1.26-r0: task do_patch: Started
NOTE: recipe libcap-2.78-r0: task do_patch: Started
NOTE: Running task 922 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.3.bb:do_patch)
NOTE: recipe musl-1.2.6+git-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: Running setscene task 596 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libtool-cross-2.6.2-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe acl-2.4.0-r0: task do_unpack: Started
NOTE: recipe openssl-4.1.1-r0: task do_recipe_qa: Succeeded
NOTE: recipe sed-4.10-r0: task do_unpack: Succeeded
NOTE: Running setscene task 597 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_create_recipe_spdx_setscene)
NOTE: recipe attr-2.6.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 598 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 599 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc-initial_16.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe gmp-6.3.0-r0: task do_unpack: Succeeded
NOTE: recipe acl-2.4.0-r0: task do_unpack: Succeeded
NOTE: Running task 924 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_fetch)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running task 925 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_patch)
NOTE: Running setscene task 600 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_recipe_qa_setscene)
NOTE: recipe zlib-1.4-r0: task do_patch: Succeeded
NOTE: recipe mpfr-4.2.2-r0: task do_patch: Started
NOTE: recipe libtool-cross-2.6.2-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running task 927 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gmp/gmp_6.3.0.bb:do_patch)
NOTE: Running setscene task 601 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_recipe_qa_setscene)
NOTE: recipe libcap-2.78-r0: task do_patch: Succeeded
NOTE: recipe libpam-1.7.3-r0: task do_patch: Started
NOTE: Running task 928 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_unpack)
NOTE: recipe bsd-headers-1.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe gdbm-1.26-r0: task do_patch: Succeeded
NOTE: recipe attr-2.6.0-r0: task do_fetch: Started
NOTE: recipe libtool-cross-2.6.2-r0: task do_recipe_qa_setscene: Started
NOTE: Running task 929 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_fetch)
NOTE: recipe opkg-utils-0.7.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe acl-2.4.0-r0: task do_patch: Started
NOTE: Running task 932 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/sed/sed_4.10.bb:do_patch)
NOTE: recipe gmp-6.3.0-r0: task do_patch: Started
NOTE: recipe attr-2.6.0-r0: task do_fetch: Succeeded
NOTE: Running task 933 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_unpack)
NOTE: recipe mpfr-4.2.2-r0: task do_patch: Succeeded
NOTE: Running task 934 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_fetch)
NOTE: recipe ncurses-6.6-r0: task do_unpack: Started
NOTE: recipe bsd-headers-1.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running task 941 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_unpack)
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libpam-1.7.3-r0: task do_patch: Succeeded
NOTE: recipe libtool-cross-2.6.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running task 949 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_fetch)
NOTE: Running task 955 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_fetch)
NOTE: Running task 956 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_fetch)
NOTE: recipe opkg-utils-0.7.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running task 958 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_fetch)
NOTE: Running task 960 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_fetch)
NOTE: recipe openssl-4.1.1-r0: task do_fetch: Started
NOTE: recipe sed-4.10-r0: task do_patch: Started
NOTE: recipe openssl-4.1.1-r0: task do_fetch: Succeeded
NOTE: recipe acl-2.4.0-r0: task do_patch: Succeeded
NOTE: recipe attr-2.6.0-r0: task do_unpack: Started
NOTE: Running task 961 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_unpack)
NOTE: recipe bash-5.3-r0: task do_fetch: Started
NOTE: Running task 972 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.54.1.bb:do_fetch)
NOTE: recipe base-passwd-3.6.8-r0: task do_unpack: Started
NOTE: recipe base-files-3.0.14-r0: task do_fetch: Started
NOTE: recipe bash-completion-2.18.0-r0: task do_fetch: Started
NOTE: recipe libtool-cross-2.6.2-r0: task do_fetch: Started
NOTE: recipe attr-2.6.0-r0: task do_unpack: Succeeded
NOTE: recipe bash-5.3-r0: task do_fetch: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_fetch: Started
NOTE: recipe base-files-3.0.14-r0: task do_fetch: Succeeded
NOTE: Running task 973 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_patch)
NOTE: Running task 974 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_unpack)
NOTE: recipe shadow-4.20.4-r0: task do_fetch: Started
NOTE: recipe bash-completion-2.18.0-r0: task do_fetch: Succeeded
NOTE: Running task 975 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_unpack)
NOTE: Running task 976 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_unpack)
NOTE: recipe libtool-cross-2.6.2-r0: task do_fetch: Succeeded
NOTE: Running task 977 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_unpack)
NOTE: recipe base-passwd-3.6.8-r0: task do_unpack: Succeeded
NOTE: recipe shadow-4.20.4-r0: task do_fetch: Succeeded
NOTE: Running task 978 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_patch)
NOTE: Running task 979 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_unpack)
NOTE: recipe sed-4.10-r0: task do_patch: Succeeded
NOTE: recipe sqlite3-3_3.54.1-r0: task do_fetch: Started
NOTE: Running task 981 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_0.9.6.bb:do_fetch)
NOTE: recipe openssl-4.1.1-r0: task do_unpack: Started
NOTE: recipe sqlite3-3_3.54.1-r0: task do_fetch: Succeeded
NOTE: Running task 982 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_fetch)
NOTE: recipe base-files-3.0.14-r0: task do_unpack: Started
NOTE: recipe libtool-cross-2.6.2-r0: task do_unpack: Started
NOTE: recipe attr-2.6.0-r0: task do_patch: Started
NOTE: recipe bash-completion-2.18.0-r0: task do_unpack: Started
NOTE: recipe bash-5.3-r0: task do_unpack: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 602 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe base-passwd-3.6.8-r0: task do_patch: Started
NOTE: recipe base-files-3.0.14-r0: task do_unpack: Succeeded
NOTE: recipe shadow-4.20.4-r0: task do_unpack: Started
NOTE: Running setscene task 603 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_recipe_qa_setscene)
NOTE: recipe libcap-ng-0.9.6-r0: task do_fetch: Started
NOTE: recipe bzip2-1.0.8-r0: task do_unpack: Succeeded
NOTE: Running setscene task 604 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_populate_sysroot_setscene)
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_fetch: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_fetch: Succeeded
NOTE: Running task 983 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_patch)
NOTE: recipe attr-2.6.0-r0: task do_patch: Succeeded
NOTE: recipe bash-completion-2.18.0-r0: task do_unpack: Succeeded
NOTE: recipe libtool-cross-2.6.2-r0: task do_unpack: Succeeded
NOTE: recipe gcc-runtime-16.2.0-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: Running task 985 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_patch)
NOTE: Running task 986 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_patch)
NOTE: Running task 987 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_patch)
NOTE: recipe opkg-utils-0.7.0-r0: task do_fetch: Succeeded
NOTE: Running task 988 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_unpack)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libgcc-16.2.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gmp-6.3.0-r0: task do_patch: Succeeded
NOTE: recipe gcc-runtime-16.2.0-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running task 990 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_fetch)
NOTE: Running task 995 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_fetch)
NOTE: recipe libtool-cross-2.6.2-r0: task do_patch: Started
NOTE: recipe bzip2-1.0.8-r0: task do_patch: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_patch: Started
NOTE: Running noexec task 997 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_fetch)
NOTE: Running task 998 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/coreutils/coreutils_9.12.bb:do_fetch)
NOTE: recipe bash-completion-2.18.0-r0: task do_patch: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_unpack: Started
NOTE: recipe perl-5.44.0-r0: task do_unpack: Succeeded
NOTE: Running task 999 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/perl/perl_5.44.0.bb:do_patch)
NOTE: recipe readline-8.3-r0: task do_fetch: Started
NOTE: recipe libcap-ng-0.9.6-r0: task do_fetch: Succeeded
NOTE: Running task 1000 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/psmisc/psmisc_23.7.bb:do_fetch)
NOTE: recipe readline-8.3-r0: task do_fetch: Succeeded
NOTE: Running task 1001 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/gawk/gawk_5.4.1.bb:do_fetch)
NOTE: recipe libgcc-16.2.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: recipe util-linux-2.42.4-r0: task do_fetch: Started
NOTE: recipe bash-5.3-r0: task do_unpack: Succeeded
NOTE: recipe coreutils-9.12-r0: task do_fetch: Started
NOTE: Running setscene task 605 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 606 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_populate_sysroot_setscene)
NOTE: recipe bash-completion-2.18.0-r0: task do_patch: Succeeded
NOTE: recipe coreutils-9.12-r0: task do_fetch: Succeeded
NOTE: recipe util-linux-2.42.4-r0: task do_fetch: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_patch: Succeeded
NOTE: Running setscene task 607 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_recipe_qa_setscene)
NOTE: Running task 1002 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_patch)
NOTE: Running task 1016 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow-sysroot_4.6.bb:do_fetch)
NOTE: Running task 1018 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_fetch)
NOTE: recipe perl-5.44.0-r0: task do_patch: Started
NOTE: recipe psmisc-23.7-r0: task do_fetch: Started
NOTE: recipe gawk-5.4.1-r0: task do_fetch: Started
NOTE: recipe libgcc-16.2.0-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe shadow-sysroot-4.6-r0: task do_fetch: Started
NOTE: recipe gawk-5.4.1-r0: task do_fetch: Succeeded
NOTE: recipe shadow-sysroot-4.6-r0: task do_fetch: Succeeded
NOTE: recipe libgcc-16.2.0-r0: task do_recipe_qa_setscene: Started
NOTE: Running task 1020 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.54.1.bb:do_unpack)
NOTE: Running task 1021 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_0.9.6.bb:do_unpack)
NOTE: recipe ptest-runner-2.5.1-r0: task do_fetch: Started
NOTE: recipe bash-5.3-r0: task do_patch: Started
NOTE: recipe bzip2-1.0.8-r0: task do_patch: Succeeded
NOTE: Running task 1023 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_unpack)
NOTE: recipe libgcc-16.2.0-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running task 1024 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_unpack)
NOTE: recipe libgcc-16.2.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running noexec task 1026 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_fetch)
NOTE: Running task 1027 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_unpack)
NOTE: recipe sqlite3-3_3.54.1-r0: task do_unpack: Started
NOTE: recipe libcap-ng-0.9.6-r0: task do_unpack: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_unpack: Started
NOTE: recipe readline-8.3-r0: task do_unpack: Started
NOTE: recipe musl-1.2.6+git-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 608 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_populate_sysroot_setscene)
NOTE: recipe util-linux-2.42.4-r0: task do_unpack: Started
NOTE: recipe sqlite3-3_3.54.1-r0: task do_unpack: Succeeded
NOTE: recipe psmisc-23.7-r0: task do_fetch: Succeeded
NOTE: Running setscene task 609 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 610 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_populate_sysroot_setscene)
NOTE: recipe readline-8.3-r0: task do_unpack: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_fetch: Succeeded
NOTE: Running setscene task 611 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc-initial_16.2.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 612 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe ncurses-6.6-r0: task do_unpack: Succeeded
NOTE: Running task 1028 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_patch)
NOTE: recipe libssp-nonshared-1.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_patch: Succeeded
NOTE: Running task 1030 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.54.1.bb:do_patch)
NOTE: recipe linux-libc-headers-7.2-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libgcc-initial-16.2.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe libtool-cross-2.6.2-r0: task do_patch: Succeeded
NOTE: Running task 1032 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_patch)
NOTE: recipe bsd-headers-1.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 613 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe ncurses-6.6-r0: task do_patch: Started
NOTE: recipe sqlite3-3_3.54.1-r0: task do_patch: Started
NOTE: recipe bash-5.3-r0: task do_patch: Succeeded
NOTE: Running task 1034 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/coreutils/coreutils_9.12.bb:do_unpack)
NOTE: recipe musl-1.2.6+git-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: Running setscene task 614 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_recipe_qa_setscene)
NOTE: recipe libssp-nonshared-1.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 615 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe shadow-4.20.4-r0: task do_unpack: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_unpack: Succeeded
NOTE: Running task 1035 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_patch)
NOTE: Running task 1036 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_patch)
NOTE: recipe bsd-headers-1.0-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe readline-8.3-r0: task do_patch: Started
NOTE: recipe libgcc-initial-16.2.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 617 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc-initial_16.2.bb:do_recipe_qa_setscene)
NOTE: recipe libssp-nonshared-1.0-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_recipe_qa_setscene: Started
NOTE: recipe coreutils-9.12-r0: task do_unpack: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_patch: Started
NOTE: recipe bsd-headers-1.0-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe shadow-4.20.4-r0: task do_patch: Started
NOTE: Running setscene task 619 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_recipe_qa_setscene)
NOTE: recipe linux-libc-headers-7.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 620 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_deploy_source_date_epoch_setscene)
NOTE: recipe sqlite3-3_3.54.1-r0: task do_patch: Succeeded
NOTE: recipe libssp-nonshared-1.0-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe musl-1.2.6+git-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libgcc-initial-16.2.0-r0: task do_recipe_qa_setscene: Started
NOTE: Running setscene task 621 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_recipe_qa_setscene)
NOTE: Running task 1045 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_fetch)
NOTE: Running task 1048 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/psmisc/psmisc_23.7.bb:do_unpack)
NOTE: recipe bsd-headers-1.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe libgcc-initial-16.2.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe shadow-4.20.4-r0: task do_patch: Succeeded
NOTE: Running task 1051 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/gawk/gawk_5.4.1.bb:do_unpack)
NOTE: Running task 1056 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_prepare_recipe_sysroot)
NOTE: recipe libssp-nonshared-1.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_fetch: Started
NOTE: recipe bsd-headers-1.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe psmisc-23.7-r0: task do_unpack: Started
NOTE: Running task 1058 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_fetch)
NOTE: recipe linux-libc-headers-7.2-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_patch: Succeeded
NOTE: Running setscene task 622 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_recipe_qa_setscene)
NOTE: Running task 1060 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow-sysroot_4.6.bb:do_unpack)
NOTE: recipe libssp-nonshared-1.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running task 1062 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_fetch)
NOTE: recipe base-files-3.0.14-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe libcap-ng-0.9.6-r0: task do_unpack: Succeeded
NOTE: recipe gawk-5.4.1-r0: task do_unpack: Started
NOTE: Running task 1063 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_0.9.6.bb:do_patch)
NOTE: recipe base-files-3.0.14-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_fetch: Started
NOTE: Running task 1064 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_configure)
NOTE: recipe perl-5.44.0-r0: task do_patch: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_fetch: Succeeded
NOTE: recipe shadow-sysroot-4.6-r0: task do_unpack: Started
NOTE: recipe readline-8.3-r0: task do_patch: Succeeded
NOTE: Running task 1066 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_unpack)
NOTE: Running task 1067 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_unpack)
NOTE: Running task 1068 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_prepare_recipe_sysroot)
NOTE: recipe linux-libc-headers-7.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe shadow-sysroot-4.6-r0: task do_unpack: Succeeded
NOTE: recipe openssl-4.1.1-r0: task do_unpack: Succeeded
NOTE: Running task 1070 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow-sysroot_4.6.bb:do_patch)
NOTE: Running task 1071 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_patch)
NOTE: recipe libssp-nonshared-1.0-r0: task do_fetch: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_fetch: Succeeded
NOTE: recipe musl-1.2.6+git-r0: task do_fetch: Succeeded
NOTE: Running task 1072 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_unpack)
NOTE: Running task 1073 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_unpack)
NOTE: recipe libcap-ng-0.9.6-r0: task do_patch: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_configure: Started
NOTE: Setscene tasks completed
NOTE: Running task 1075 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_fetch)
NOTE: recipe shadow-sysroot-4.6-r0: task do_patch: Started
NOTE: recipe bsd-headers-1.0-r0: task do_unpack: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_unpack: Started
NOTE: recipe bsd-headers-1.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe bsd-headers-1.0-r0: task do_unpack: Succeeded
NOTE: Running task 1076 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_patch)
NOTE: recipe openssl-4.1.1-r0: task do_patch: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_unpack: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_unpack: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_configure: Succeeded
NOTE: recipe musl-1.2.6+git-r0: task do_unpack: Started
NOTE: Running task 1077 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_patch)
NOTE: Running task 1078 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_compile)
NOTE: recipe linux-libc-headers-7.2-r0: task do_fetch: Started
NOTE: recipe ncurses-6.6-r0: task do_patch: Succeeded
NOTE: recipe libcap-ng-0.9.6-r0: task do_patch: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe linux-libc-headers-7.2-r0: task do_fetch: Succeeded
NOTE: Running task 1099 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_fetch)
NOTE: recipe bsd-headers-1.0-r0: task do_patch: Started
NOTE: Running task 1114 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_unpack)
NOTE: Running task 1115 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1117 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/procps/procps_4.0.7.bb:do_fetch)
NOTE: recipe shadow-sysroot-4.6-r0: task do_patch: Succeeded
NOTE: Running task 1147 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.3.bb:do_create_recipe_spdx)
NOTE: recipe libssp-nonshared-1.0-r0: task do_patch: Started
NOTE: recipe base-files-3.0.14-r0: task do_compile: Started
NOTE: recipe bsd-headers-1.0-r0: task do_patch: Succeeded
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_unpack: Succeeded
NOTE: Running noexec task 1149 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_configure)
NOTE: Running noexec task 1150 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_compile)
NOTE: Running task 1151 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_install)
NOTE: recipe make-4.4.1-r0: task do_fetch: Started
NOTE: recipe base-files-3.0.14-r0: task do_compile: Succeeded
NOTE: recipe linux-libc-headers-7.2-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_unpack: Started
NOTE: recipe make-4.4.1-r0: task do_fetch: Succeeded
NOTE: recipe gawk-5.4.1-r0: task do_unpack: Succeeded
NOTE: recipe util-linux-2.42.4-r0: task do_unpack: Succeeded
NOTE: recipe coreutils-9.12-r0: task do_unpack: Succeeded
NOTE: recipe procps-4.0.7-r0: task do_fetch: Started
NOTE: recipe libpam-1.7.3-r0: task do_create_recipe_spdx: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_patch: Succeeded
NOTE: recipe openssl-4.1.1-r0: task do_patch: Succeeded
NOTE: recipe linux-libc-headers-7.2-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe psmisc-23.7-r0: task do_unpack: Succeeded
NOTE: recipe procps-4.0.7-r0: task do_fetch: Succeeded
NOTE: recipe libpam-1.7.3-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe ptest-runner-2.5.1-r0: task do_unpack: Succeeded
NOTE: Running task 1153 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_deploy_source_date_epoch)
NOTE: Running task 1154 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_patch)
NOTE: Running task 1155 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_patch)
NOTE: Running task 1156 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/coreutils/coreutils_9.12.bb:do_patch)
NOTE: Running task 1157 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/psmisc/psmisc_23.7.bb:do_patch)
NOTE: recipe musl-1.2.6+git-r0: task do_unpack: Succeeded
NOTE: Running task 1158 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/gawk/gawk_5.4.1.bb:do_patch)
NOTE: Running task 1159 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_install)
NOTE: Running task 1160 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_patch)
NOTE: Running task 1161 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_unpack)
NOTE: Running task 1162 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/procps/procps_4.0.7.bb:do_unpack)
NOTE: Running task 1165 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_create_recipe_spdx)
NOTE: Running task 1166 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_patch)
NOTE: Running task 1172 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_create_recipe_spdx)
NOTE: Running task 1179 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/perl/perl_5.44.0.bb:do_create_recipe_spdx)
NOTE: recipe bsd-headers-1.0-r0: task do_install: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_patch: Started
NOTE: recipe openssl-4.1.1-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_patch: Started
NOTE: recipe base-files-3.0.14-r0: task do_install: Started
NOTE: recipe make-4.4.1-r0: task do_unpack: Started
NOTE: recipe psmisc-23.7-r0: task do_patch: Started
NOTE: recipe coreutils-9.12-r0: task do_patch: Started
NOTE: recipe gawk-5.4.1-r0: task do_patch: Started
NOTE: recipe shadow-4.20.4-r0: task do_create_recipe_spdx: Started
NOTE: recipe musl-1.2.6+git-r0: task do_patch: Started
NOTE: recipe procps-4.0.7-r0: task do_unpack: Started
NOTE: recipe util-linux-2.42.4-r0: task do_patch: Started
NOTE: recipe openssl-4.1.1-r0: task do_create_recipe_spdx: Started
NOTE: recipe perl-5.44.0-r0: task do_create_recipe_spdx: Started
NOTE: recipe make-4.4.1-r0: task do_unpack: Succeeded
NOTE: Running task 1180 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_patch)
NOTE: recipe bsd-headers-1.0-r0: task do_install: Succeeded
NOTE: recipe ptest-runner-2.5.1-r0: task do_patch: Succeeded
NOTE: Running task 1182 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/sed/sed_4.10.bb:do_create_recipe_spdx)
NOTE: recipe psmisc-23.7-r0: task do_patch: Succeeded
NOTE: Running task 1186 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_package)
NOTE: recipe make-4.4.1-r0: task do_patch: Started
NOTE: recipe sed-4.10-r0: task do_create_recipe_spdx: Started
NOTE: recipe bsd-headers-1.0-r0: task do_package: Started
NOTE: recipe gawk-5.4.1-r0: task do_patch: Succeeded
NOTE: recipe coreutils-9.12-r0: task do_patch: Succeeded
NOTE: Running task 1187 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/gawk/gawk_5.4.1.bb:do_deploy_source_date_epoch)
NOTE: recipe openssl-4.1.1-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe openssl-4.1.1-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe shadow-4.20.4-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe perl-5.44.0-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe gawk-5.4.1-r0: task do_deploy_source_date_epoch: Started
NOTE: recipe base-files-3.0.14-r0: task do_install: Succeeded
NOTE: Running task 1190 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_package)
NOTE: Running task 1191 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_populate_sysroot)
NOTE: recipe sed-4.10-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe make-4.4.1-r0: task do_patch: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_populate_sysroot: Started
NOTE: recipe base-files-3.0.14-r0: task do_package: Started
NOTE: recipe musl-1.2.6+git-r0: task do_patch: Succeeded
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_patch: Succeeded
NOTE: recipe gawk-5.4.1-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: recipe util-linux-2.42.4-r0: task do_patch: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/gawk/gawk_5.4.1.bb:do_deploy_source_date_epoch unihash changed to 40c0a82712dbdc4e90fb70f0589583e404b99b9ea1bfe9b5975e97479274421b
NOTE: Setscene tasks completed
NOTE: recipe procps-4.0.7-r0: task do_unpack: Succeeded
NOTE: Running task 1196 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/procps/procps_4.0.7.bb:do_patch)
NOTE: recipe procps-4.0.7-r0: task do_patch: Started
NOTE: recipe base-files-3.0.14-r0: task do_populate_sysroot: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_populate_sysroot unihash changed to 8a33eb8a769d1a4df5978434c2233a97eacebab02c58947da65b8656af48f7e7
NOTE: Setscene tasks completed
NOTE: recipe procps-4.0.7-r0: task do_patch: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_package: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_package unihash changed to 989cc3376a0ef1c5cf5f0ed3393badab809d44cfd2a497e6244d7502af7012c8
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_packagedata became valid
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_create_spdx became valid
NOTE: recipe base-files-3.0.14-r0: task do_package: Succeeded
NOTE: Running setscene task 614 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_create_spdx_setscene)
NOTE: Running task 1198 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_packagedata)
NOTE: recipe bsd-headers-1.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_packagedata: Started
NOTE: recipe bsd-headers-1.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 622 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_packagedata_setscene)
NOTE: recipe bsd-headers-1.0-r0: task do_packagedata_setscene: Started
NOTE: recipe bsd-headers-1.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_packagedata: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_packagedata unihash changed to 570c114e7136e01d53b00c60faf443779ca7fcdb2c2fbd405ddaba11406ca145
NOTE: Setscene tasks completed
NOTE: Running task 1201 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_create_spdx)
NOTE: recipe base-files-3.0.14-r0: task do_create_spdx: Started
NOTE: recipe base-files-3.0.14-r0: task do_create_spdx: Succeeded
NOTE: recipe linux-libc-headers-7.2-r0: task do_unpack: Succeeded
NOTE: Running task 1202 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_patch)
NOTE: recipe linux-libc-headers-7.2-r0: task do_patch: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_patch: Succeeded
NOTE: Running noexec task 1204 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_configure)
NOTE: Running noexec task 1205 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_compile)
NOTE: Running task 1206 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_install)
NOTE: recipe linux-libc-headers-7.2-r0: task do_install: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_install: Succeeded
NOTE: Running task 1219 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1222 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_package)
NOTE: recipe libssp-nonshared-1.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_package: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running noexec task 1223 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_configure)
NOTE: Running task 1224 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_compile)
NOTE: recipe libssp-nonshared-1.0-r0: task do_compile: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_compile: Succeeded
NOTE: Running task 1225 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_install)
NOTE: recipe libssp-nonshared-1.0-r0: task do_install: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_install: Succeeded
NOTE: Running task 1227 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1228 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_package)
NOTE: recipe musl-1.2.6+git-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_package: Started
NOTE: recipe musl-1.2.6+git-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1229 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_configure)
NOTE: recipe musl-1.2.6+git-r0: task do_configure: Started
NOTE: recipe musl-1.2.6+git-r0: task do_configure: Succeeded
NOTE: Running task 1230 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_compile)
NOTE: recipe musl-1.2.6+git-r0: task do_compile: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_package: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_package unihash changed to 581e504f56b0190f50a2b4fbc168fafc915c2c41c4b93e89e3525746536d20c6
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_packagedata became valid
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_create_spdx became valid
NOTE: Running setscene task 617 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_create_spdx_setscene)
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 622 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_packagedata_setscene)
NOTE: recipe libssp-nonshared-1.0-r0: task do_packagedata_setscene: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Setscene tasks completed
NOTE: recipe linux-libc-headers-7.2-r0: task do_package: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_package unihash changed to af5e2c1970867519bb8b840a8ae0f6495d5d75f11efb014f9d68fe7c6efad325
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_packagedata became valid
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_create_spdx became valid
NOTE: Running setscene task 616 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_create_spdx_setscene)
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_spdx_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 622 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_packagedata_setscene)
NOTE: recipe linux-libc-headers-7.2-r0: task do_packagedata_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_packagedata_setscene: Succeeded
NOTE: Setscene tasks completed
NOTE: recipe musl-1.2.6+git-r0: task do_compile: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 1237 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_install)
NOTE: recipe musl-1.2.6+git-r0: task do_install: Started
NOTE: recipe musl-1.2.6+git-r0: task do_install: Succeeded
NOTE: Running task 1239 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1240 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_package)
NOTE: recipe libgcc-16.2.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe musl-1.2.6+git-r0: task do_package: Started
NOTE: recipe libgcc-16.2.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1241 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_configure)
NOTE: recipe libgcc-16.2.0-r0: task do_configure: Started
NOTE: recipe libgcc-16.2.0-r0: task do_configure: Succeeded
NOTE: Running task 1242 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_compile)
NOTE: recipe libgcc-16.2.0-r0: task do_compile: Started
NOTE: recipe musl-1.2.6+git-r0: task do_package: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_package unihash changed to 5ebfef056fc744a07fe82883272a78cf2826fffd4c1aaac8e21404bb64245430
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_create_spdx became valid
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_packagedata became valid
NOTE: Running setscene task 617 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_create_spdx_setscene)
NOTE: recipe musl-1.2.6+git-r0: task do_create_spdx_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 622 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_packagedata_setscene)
NOTE: recipe musl-1.2.6+git-r0: task do_packagedata_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_packagedata_setscene: Succeeded
NOTE: Setscene tasks completed
NOTE: recipe libgcc-16.2.0-r0: task do_compile: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 1245 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_install)
NOTE: recipe libgcc-16.2.0-r0: task do_install: Started
NOTE: recipe libgcc-16.2.0-r0: task do_install: Succeeded
NOTE: Running task 1246 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_multilib_install)
NOTE: recipe libgcc-16.2.0-r0: task do_multilib_install: Started
NOTE: recipe libgcc-16.2.0-r0: task do_multilib_install: Succeeded
NOTE: Running task 1247 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_extra_symlinks)
NOTE: recipe libgcc-16.2.0-r0: task do_extra_symlinks: Started
NOTE: recipe libgcc-16.2.0-r0: task do_extra_symlinks: Succeeded
NOTE: Running task 1249 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1250 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_package)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe libgcc-16.2.0-r0: task do_package: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1251 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_configure)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_configure: Started
NOTE: recipe libgcc-16.2.0-r0: task do_package: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_package unihash changed to 754e6e5949b86804ca59cf88c26e3815b62de49d95abaed4624d73977c18648c
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_create_spdx became valid
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_packagedata became valid
NOTE: Running setscene task 615 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_create_spdx_setscene)
NOTE: recipe libgcc-16.2.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe libgcc-16.2.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 622 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_packagedata_setscene)
NOTE: recipe libgcc-16.2.0-r0: task do_packagedata_setscene: Started
NOTE: recipe libgcc-16.2.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Setscene tasks completed
NOTE: recipe gcc-runtime-16.2.0-r0: task do_configure: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 1254 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_compile)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_compile: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_compile: Succeeded
NOTE: Running task 1255 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_install)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_install: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_install: Succeeded
NOTE: Running task 1262 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1263 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.3.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1264 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1265 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1266 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_package)
NOTE: Running task 1267 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gmp/gmp_6.3.0.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1268 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1269 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1270 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1271 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.54.1.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1272 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1273 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_prepare_recipe_sysroot)
NOTE: recipe opkg-utils-0.7.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe zlib-1.4-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe gdbm-1.26-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe libpam-1.7.3-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe gmp-6.3.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe bash-completion-2.18.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe sqlite3-3_3.54.1-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe openssl-4.1.1-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_package: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe make-4.4.1-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe zlib-1.4-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1274 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_configure)
NOTE: recipe sqlite3-3_3.54.1-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1275 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.54.1.bb:do_configure)
NOTE: recipe opkg-utils-0.7.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe zlib-1.4-r0: task do_configure: Started
NOTE: Running task 1276 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_configure)
NOTE: recipe sqlite3-3_3.54.1-r0: task do_configure: Started
NOTE: recipe gmp-6.3.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe base-passwd-3.6.8-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe bash-completion-2.18.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe gdbm-1.26-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe openssl-4.1.1-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1277 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_configure)
NOTE: Running task 1278 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gmp/gmp_6.3.0.bb:do_configure)
NOTE: Running task 1279 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_configure)
NOTE: Running task 1280 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_configure)
NOTE: Running task 1281 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_configure)
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe make-4.4.1-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1282 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_configure)
NOTE: Running task 1283 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_configure)
NOTE: recipe opkg-utils-0.7.0-r0: task do_configure: Started
NOTE: recipe bash-completion-2.18.0-r0: task do_configure: Started
NOTE: recipe gmp-6.3.0-r0: task do_configure: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_configure: Started
NOTE: recipe gdbm-1.26-r0: task do_configure: Started
NOTE: recipe make-4.4.1-r0: task do_configure: Started
NOTE: recipe openssl-4.1.1-r0: task do_configure: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_configure: Succeeded
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_configure: Started
NOTE: Running task 1284 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_compile)
NOTE: recipe libpam-1.7.3-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1285 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.3.bb:do_configure)
NOTE: recipe opkg-utils-0.7.0-r0: task do_compile: Started
NOTE: recipe libpam-1.7.3-r0: task do_configure: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_compile: Succeeded
NOTE: Running task 1286 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_install)
NOTE: recipe opkg-utils-0.7.0-r0: task do_install: Started
NOTE: recipe zlib-1.4-r0: task do_configure: Succeeded
NOTE: Running task 1287 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_configure_ptest_base)
NOTE: recipe zlib-1.4-r0: task do_configure_ptest_base: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_install: Succeeded
NOTE: recipe zlib-1.4-r0: task do_configure_ptest_base: Succeeded
NOTE: Running task 1288 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_compile)
NOTE: Running task 1290 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1291 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1292 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1293 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/sed/sed_4.10.bb:do_prepare_recipe_sysroot)
NOTE: recipe zlib-1.4-r0: task do_compile: Started
NOTE: recipe attr-2.6.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe bzip2-1.0.8-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe ncurses-6.6-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe sed-4.10-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe bzip2-1.0.8-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe ncurses-6.6-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe attr-2.6.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe sed-4.10-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1294 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_configure)
NOTE: Running task 1295 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_configure)
NOTE: Running task 1296 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_configure)
NOTE: Running task 1297 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/sed/sed_4.10.bb:do_configure)
NOTE: recipe attr-2.6.0-r0: task do_configure: Started
NOTE: recipe bzip2-1.0.8-r0: task do_configure: Started
NOTE: recipe ncurses-6.6-r0: task do_configure: Started
NOTE: recipe sed-4.10-r0: task do_configure: Started
NOTE: recipe zlib-1.4-r0: task do_compile: Succeeded
NOTE: Running task 1298 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_compile_ptest_base)
NOTE: recipe zlib-1.4-r0: task do_compile_ptest_base: Started
NOTE: recipe zlib-1.4-r0: task do_compile_ptest_base: Succeeded
NOTE: Running task 1299 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_install)
NOTE: recipe zlib-1.4-r0: task do_install: Started
NOTE: recipe zlib-1.4-r0: task do_install: Succeeded
NOTE: Running task 1300 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_install_ptest_base)
NOTE: recipe zlib-1.4-r0: task do_install_ptest_base: Started
NOTE: recipe zlib-1.4-r0: task do_install_ptest_base: Succeeded
NOTE: recipe sqlite3-3_3.54.1-r0: task do_configure: Succeeded
NOTE: Running task 1302 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.54.1.bb:do_compile)
NOTE: recipe sqlite3-3_3.54.1-r0: task do_compile: Started
NOTE: recipe bash-completion-2.18.0-r0: task do_configure: Succeeded
NOTE: Running task 1303 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_compile)
NOTE: recipe bash-completion-2.18.0-r0: task do_compile: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_configure: Succeeded
NOTE: Running task 1304 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_compile)
NOTE: recipe base-passwd-3.6.8-r0: task do_compile: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_compile: Succeeded
NOTE: Running task 1305 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_install)
NOTE: recipe base-passwd-3.6.8-r0: task do_install: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_install: Succeeded
NOTE: recipe libpam-1.7.3-r0: task do_configure: Succeeded
NOTE: Running task 1307 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.3.bb:do_configure_ptest_base)
NOTE: recipe libpam-1.7.3-r0: task do_configure_ptest_base: Started
NOTE: recipe libpam-1.7.3-r0: task do_configure_ptest_base: Succeeded
NOTE: Running task 1313 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.3.bb:do_compile)
NOTE: recipe libpam-1.7.3-r0: task do_compile: Started
NOTE: recipe bash-completion-2.18.0-r0: task do_compile: Succeeded
NOTE: Running task 1314 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_install)
NOTE: recipe bash-completion-2.18.0-r0: task do_install: Started
NOTE: recipe libpam-1.7.3-r0: task do_compile: Succeeded
NOTE: Running task 1315 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.3.bb:do_compile_ptest_base)
NOTE: recipe libpam-1.7.3-r0: task do_compile_ptest_base: Started
NOTE: recipe libpam-1.7.3-r0: task do_compile_ptest_base: Succeeded
NOTE: Running task 1316 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.3.bb:do_install)
NOTE: recipe libpam-1.7.3-r0: task do_install: Started
NOTE: recipe bzip2-1.0.8-r0: task do_configure: Succeeded
NOTE: Running task 1317 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_configure_ptest_base)
NOTE: recipe bzip2-1.0.8-r0: task do_configure_ptest_base: Started
NOTE: recipe bzip2-1.0.8-r0: task do_configure_ptest_base: Succeeded
NOTE: Running task 1318 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_compile)
NOTE: recipe bzip2-1.0.8-r0: task do_compile: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_package: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_package unihash changed to 92025c3074008c2aadb67298b9176608edcbff0a163ec53706d26ee51f666656
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_create_spdx became valid
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_packagedata became valid
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow-sysroot_4.6.bb:do_create_spdx became valid
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_create_spdx became valid
NOTE: recipe libpam-1.7.3-r0: task do_install: Succeeded
NOTE: Running setscene task 572 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow-sysroot_4.6.bb:do_create_spdx_setscene)
NOTE: Running task 1319 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.3.bb:do_install_ptest_base)
NOTE: recipe shadow-sysroot-4.6-r0: task do_create_spdx_setscene: Started
NOTE: recipe libpam-1.7.3-r0: task do_install_ptest_base: Started
NOTE: recipe shadow-sysroot-4.6-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 620 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_create_spdx_setscene)
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_spdx_setscene: Started
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 621 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_create_spdx_setscene)
NOTE: recipe libpam-1.7.3-r0: task do_install_ptest_base: Succeeded
NOTE: Running task 1320 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.3.bb:do_populate_sysroot)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 622 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_packagedata_setscene)
NOTE: recipe libpam-1.7.3-r0: task do_populate_sysroot: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_packagedata_setscene: Started
NOTE: recipe bzip2-1.0.8-r0: task do_compile: Succeeded
NOTE: Running task 1321 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_compile_ptest_base)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 1323 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_package)
NOTE: Running task 1324 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.3.bb:do_package)
NOTE: recipe bzip2-1.0.8-r0: task do_compile_ptest_base: Started
NOTE: Running task 1326 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_package)
NOTE: Running task 1327 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_package)
NOTE: recipe bzip2-1.0.8-r0: task do_compile_ptest_base: Succeeded
NOTE: Running task 1328 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_install)
NOTE: recipe opkg-utils-0.7.0-r0: task do_package: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_package: Started
NOTE: recipe libpam-1.7.3-r0: task do_package: Started
NOTE: recipe zlib-1.4-r0: task do_package: Started
NOTE: recipe bzip2-1.0.8-r0: task do_install: Started
NOTE: recipe libpam-1.7.3-r0: task do_populate_sysroot: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.3.bb:do_populate_sysroot unihash changed to 4ff1385d7c50f0a6dd6a025870d12c3c09648764228159256a86bc56e5388678
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_populate_sysroot became valid
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_populate_sysroot became valid
NOTE: Running setscene task 614 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_populate_sysroot_setscene)
NOTE: recipe shadow-4.20.4-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe attr-2.6.0-r0: task do_configure: Succeeded
NOTE: Running setscene task 621 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_populate_sysroot_setscene)
NOTE: recipe bzip2-1.0.8-r0: task do_install: Succeeded
NOTE: Running task 1329 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_configure_ptest_base)
NOTE: recipe shadow-4.20.4-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running task 1330 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_install_ptest_base)
NOTE: recipe libcap-2.78-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe attr-2.6.0-r0: task do_configure_ptest_base: Started
NOTE: recipe gdbm-1.26-r0: task do_configure: Succeeded
NOTE: recipe bzip2-1.0.8-r0: task do_install_ptest_base: Started
NOTE: recipe attr-2.6.0-r0: task do_configure_ptest_base: Succeeded
NOTE: Running task 1331 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_configure_ptest_base)
NOTE: recipe libcap-2.78-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 1332 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1333 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_compile)
NOTE: recipe gdbm-1.26-r0: task do_configure_ptest_base: Started
NOTE: recipe libcap-2.78-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe attr-2.6.0-r0: task do_compile: Started
NOTE: recipe gdbm-1.26-r0: task do_configure_ptest_base: Succeeded
NOTE: Running task 1334 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_compile)
NOTE: recipe bzip2-1.0.8-r0: task do_install_ptest_base: Succeeded
NOTE: recipe gdbm-1.26-r0: task do_compile: Started
NOTE: recipe libcap-2.78-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe make-4.4.1-r0: task do_configure: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 1337 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_configure)
NOTE: Running task 1338 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_compile)
NOTE: recipe libcap-2.78-r0: task do_configure: Started
NOTE: recipe make-4.4.1-r0: task do_compile: Started
NOTE: recipe libcap-2.78-r0: task do_configure: Succeeded
NOTE: recipe openssl-4.1.1-r0: task do_configure: Succeeded
NOTE: Running task 1339 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_configure_ptest_base)
NOTE: Setscene tasks completed
NOTE: Running task 1340 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_configure_ptest_base)
NOTE: recipe libcap-2.78-r0: task do_configure_ptest_base: Started
NOTE: recipe openssl-4.1.1-r0: task do_configure_ptest_base: Started
NOTE: recipe libcap-2.78-r0: task do_configure_ptest_base: Succeeded
NOTE: Running task 1341 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_compile)
NOTE: recipe openssl-4.1.1-r0: task do_configure_ptest_base: Succeeded
NOTE: Running task 1342 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_compile)
NOTE: recipe libcap-2.78-r0: task do_compile: Started
NOTE: recipe openssl-4.1.1-r0: task do_compile: Started
NOTE: recipe attr-2.6.0-r0: task do_compile: Succeeded
NOTE: Running task 1343 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_compile_ptest_base)
NOTE: recipe attr-2.6.0-r0: task do_compile_ptest_base: Started
NOTE: recipe attr-2.6.0-r0: task do_compile_ptest_base: Succeeded
NOTE: Running task 1344 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_install)
NOTE: recipe attr-2.6.0-r0: task do_install: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_package: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_package unihash changed to f7d1e6eae0cc3fde3bdc1834fa7aa832fa49a2ea1440de4dcba868c64fd3494f
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_create_spdx became valid
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_packagedata became valid
NOTE: Running setscene task 621 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_create_spdx_setscene)
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 622 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_packagedata_setscene)
NOTE: recipe opkg-utils-0.7.0-r0: task do_packagedata_setscene: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running task 1346 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_package)
NOTE: recipe base-passwd-3.6.8-r0: task do_package: Succeeded
NOTE: recipe bzip2-1.0.8-r0: task do_package: Started
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_package unihash changed to 6e2235e5db7c82a9853f399347425c65604b54fded32f00ce786fda5a68f739c
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_create_spdx became valid
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_packagedata became valid
NOTE: Running setscene task 621 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_create_spdx_setscene)
NOTE: recipe make-4.4.1-r0: task do_compile: Succeeded
NOTE: recipe attr-2.6.0-r0: task do_install: Succeeded
NOTE: Running task 1348 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_install)
NOTE: Running task 1349 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_install_ptest_base)
NOTE: recipe base-passwd-3.6.8-r0: task do_create_spdx_setscene: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 622 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_packagedata_setscene)
NOTE: recipe make-4.4.1-r0: task do_install: Started
NOTE: recipe attr-2.6.0-r0: task do_install_ptest_base: Started
NOTE: recipe zlib-1.4-r0: task do_package: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_package unihash changed to eb110dfcbdd6760dd8cf2ee11366c040acb1ab30c0aea4b9a65d488a790e9229
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_create_spdx became valid
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_packagedata became valid
NOTE: recipe base-passwd-3.6.8-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 621 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_create_spdx_setscene)
NOTE: recipe attr-2.6.0-r0: task do_install_ptest_base: Succeeded
NOTE: recipe base-passwd-3.6.8-r0: task do_packagedata_setscene: Succeeded
NOTE: Running task 1351 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1352 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_package)
NOTE: recipe zlib-1.4-r0: task do_create_spdx_setscene: Started
NOTE: recipe acl-2.4.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe attr-2.6.0-r0: task do_package: Started
NOTE: recipe zlib-1.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 622 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/zlib/zlib_1.4.bb:do_packagedata_setscene)
NOTE: recipe zlib-1.4-r0: task do_packagedata_setscene: Started
NOTE: recipe zlib-1.4-r0: task do_packagedata_setscene: Succeeded
NOTE: Setscene tasks completed
NOTE: recipe gdbm-1.26-r0: task do_compile: Succeeded
NOTE: recipe acl-2.4.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1358 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_compile_ptest_base)
NOTE: Running task 1359 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_configure)
NOTE: recipe gdbm-1.26-r0: task do_compile_ptest_base: Started
NOTE: recipe acl-2.4.0-r0: task do_configure: Started
NOTE: recipe make-4.4.1-r0: task do_install: Succeeded
NOTE: recipe libcap-2.78-r0: task do_compile: Succeeded
NOTE: Running task 1360 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_compile_ptest_base)
NOTE: Running task 1361 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_package)
NOTE: recipe gdbm-1.26-r0: task do_compile_ptest_base: Succeeded
NOTE: Running task 1362 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_install)
NOTE: recipe libcap-2.78-r0: task do_compile_ptest_base: Started
NOTE: recipe make-4.4.1-r0: task do_package: Started
NOTE: recipe gdbm-1.26-r0: task do_install: Started
NOTE: recipe libcap-2.78-r0: task do_compile_ptest_base: Succeeded
NOTE: Running task 1363 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_install)
NOTE: recipe libcap-2.78-r0: task do_install: Started
NOTE: recipe bash-completion-2.18.0-r0: task do_install: Succeeded
NOTE: recipe gdbm-1.26-r0: task do_install: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 1364 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_install_ptest_base)
NOTE: Running task 1366 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_0.9.6.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1367 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_package)
NOTE: recipe libcap-ng-0.9.6-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe gdbm-1.26-r0: task do_install_ptest_base: Started
NOTE: recipe bash-completion-2.18.0-r0: task do_package: Started
NOTE: recipe libcap-ng-0.9.6-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1368 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_0.9.6.bb:do_configure)
NOTE: recipe libcap-ng-0.9.6-r0: task do_configure: Started
NOTE: recipe bzip2-1.0.8-r0: task do_package: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_package unihash changed to 018700270e091f95c132ce14bc01979d9964e58f4174b7629217415a5190e24f
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_packagedata became valid
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_create_spdx became valid
NOTE: Running setscene task 620 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_create_spdx_setscene)
NOTE: recipe bzip2-1.0.8-r0: task do_create_spdx_setscene: Started
NOTE: recipe bzip2-1.0.8-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 622 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bzip2/bzip2_1.0.8.bb:do_packagedata_setscene)
NOTE: recipe bzip2-1.0.8-r0: task do_packagedata_setscene: Started
NOTE: recipe attr-2.6.0-r0: task do_package: Succeeded
NOTE: recipe bzip2-1.0.8-r0: task do_packagedata_setscene: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_package unihash changed to ee08291cd6edc244206c085d97fceab3e3e35611bb8106500b2af2bffcbcc9f8
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_packagedata became valid
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_create_spdx became valid
NOTE: Running setscene task 612 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_create_spdx_setscene)
NOTE: recipe libcap-2.78-r0: task do_install: Succeeded
NOTE: Running task 1371 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_install_ptest_base)
NOTE: recipe attr-2.6.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe libcap-2.78-r0: task do_install_ptest_base: Started
NOTE: recipe attr-2.6.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 622 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_packagedata_setscene)
NOTE: recipe attr-2.6.0-r0: task do_packagedata_setscene: Started
NOTE: recipe libcap-2.78-r0: task do_install_ptest_base: Succeeded
NOTE: recipe attr-2.6.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe gdbm-1.26-r0: task do_install_ptest_base: Succeeded
NOTE: Running task 1376 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/perl/perl_5.44.0.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1377 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_package)
NOTE: recipe make-4.4.1-r0: task do_package: Succeeded
NOTE: recipe perl-5.44.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_package unihash changed to 046354b6e984086ce0538aec7814ba0563813d81f2a2e4615b303f85b5dc3fe0
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_packagedata became valid
NOTE: recipe gdbm-1.26-r0: task do_package: Started
NOTE: Running setscene task 622 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/make/make_4.4.1.bb:do_packagedata_setscene)
NOTE: recipe make-4.4.1-r0: task do_packagedata_setscene: Started
NOTE: recipe perl-5.44.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1378 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/perl/perl_5.44.0.bb:do_configure)
NOTE: recipe make-4.4.1-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe perl-5.44.0-r0: task do_configure: Started
NOTE: recipe libpam-1.7.3-r0: task do_package: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.3.bb:do_package unihash changed to 6c9ec8004b267c4f746128e62b8fb33ed6b4396e5ad3ef853cd6d69ec523bf8c
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.3.bb:do_packagedata became valid
NOTE: Running setscene task 622 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.3.bb:do_packagedata_setscene)
NOTE: recipe libpam-1.7.3-r0: task do_packagedata_setscene: Started
NOTE: recipe libpam-1.7.3-r0: task do_packagedata_setscene: Succeeded
NOTE: Running task 1381 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_package)
NOTE: Running task 1382 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.3.bb:do_create_spdx)
NOTE: recipe libcap-2.78-r0: task do_package: Started
NOTE: recipe libpam-1.7.3-r0: task do_create_spdx: Started
NOTE: recipe bash-completion-2.18.0-r0: task do_package: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_package unihash changed to 16b28242c51953da90bb74eb447149e8ebed56821afbdfbf74a8fb0d02395f0d
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_packagedata became valid
NOTE: Running setscene task 622 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/bash-completion/bash-completion_2.18.0.bb:do_packagedata_setscene)
NOTE: recipe bash-completion-2.18.0-r0: task do_packagedata_setscene: Started
NOTE: recipe bash-completion-2.18.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Setscene tasks completed
NOTE: recipe libpam-1.7.3-r0: task do_create_spdx: Succeeded
NOTE: recipe gmp-6.3.0-r0: task do_configure: Succeeded
NOTE: Running task 1384 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gmp/gmp_6.3.0.bb:do_compile)
NOTE: recipe gmp-6.3.0-r0: task do_compile: Started
NOTE: recipe acl-2.4.0-r0: task do_configure: Succeeded
NOTE: recipe gdbm-1.26-r0: task do_package: Succeeded
NOTE: Running task 1385 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_configure_ptest_base)
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_package unihash changed to 09130915306fad126dad04817e233477bd5a97945e4fa2eb8bf1e5fccb066342
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_create_spdx became valid
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_packagedata became valid
NOTE: recipe acl-2.4.0-r0: task do_configure_ptest_base: Started
NOTE: Running setscene task 621 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_create_spdx_setscene)
NOTE: recipe acl-2.4.0-r0: task do_configure_ptest_base: Succeeded
NOTE: Running task 1386 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_compile)
NOTE: recipe gdbm-1.26-r0: task do_create_spdx_setscene: Started
NOTE: recipe acl-2.4.0-r0: task do_compile: Started
NOTE: recipe gdbm-1.26-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 622 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gdbm/gdbm_1.26.bb:do_packagedata_setscene)
NOTE: recipe gdbm-1.26-r0: task do_packagedata_setscene: Started
NOTE: recipe gdbm-1.26-r0: task do_packagedata_setscene: Succeeded
NOTE: Setscene tasks completed
NOTE: recipe libcap-2.78-r0: task do_package: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_package unihash changed to dce8184fa0791bfc42fb9043fbe4d36ac979b9df86d019a2ccdc6d0108061bd7
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_packagedata became valid
NOTE: Running setscene task 622 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap/libcap_2.78.bb:do_packagedata_setscene)
NOTE: recipe acl-2.4.0-r0: task do_compile: Succeeded
NOTE: Running task 1389 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_compile_ptest_base)
NOTE: recipe libcap-2.78-r0: task do_packagedata_setscene: Started
NOTE: recipe acl-2.4.0-r0: task do_compile_ptest_base: Started
NOTE: recipe libcap-2.78-r0: task do_packagedata_setscene: Succeeded
NOTE: Setscene tasks completed
NOTE: recipe acl-2.4.0-r0: task do_compile_ptest_base: Succeeded
NOTE: Running task 1391 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_install)
NOTE: recipe acl-2.4.0-r0: task do_install: Started
NOTE: recipe libcap-ng-0.9.6-r0: task do_configure: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 1392 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_0.9.6.bb:do_compile)
NOTE: recipe acl-2.4.0-r0: task do_install: Succeeded
NOTE: Running task 1393 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_install_ptest_base)
NOTE: recipe libcap-ng-0.9.6-r0: task do_compile: Started
NOTE: recipe acl-2.4.0-r0: task do_install_ptest_base: Started
NOTE: recipe acl-2.4.0-r0: task do_install_ptest_base: Succeeded
NOTE: Running task 1395 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1396 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_package)
NOTE: recipe shadow-4.20.4-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe acl-2.4.0-r0: task do_package: Started
NOTE: recipe shadow-4.20.4-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1397 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_configure)
NOTE: recipe shadow-4.20.4-r0: task do_configure: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_configure: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 1398 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_compile)
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_compile: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_compile: Succeeded
NOTE: Running task 1399 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_install)
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_install: Started
NOTE: recipe libcap-ng-0.9.6-r0: task do_compile: Succeeded
NOTE: Running task 1400 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_0.9.6.bb:do_install)
NOTE: recipe libcap-ng-0.9.6-r0: task do_install: Started
NOTE: recipe libcap-ng-0.9.6-r0: task do_install: Succeeded
NOTE: Running task 1402 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_0.9.6.bb:do_package)
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_install: Succeeded
NOTE: Running task 1404 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_package)
NOTE: recipe libcap-ng-0.9.6-r0: task do_package: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_package: Started
NOTE: recipe acl-2.4.0-r0: task do_package: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_package unihash changed to 885fa68924c50439a01334c0eef3c5b18fcef62321bbcfa1762663f3a381e483
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_create_spdx became valid
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_packagedata became valid
NOTE: recipe sed-4.10-r0: task do_configure: Succeeded
NOTE: Running setscene task 618 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_create_spdx_setscene)
NOTE: Running task 1405 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/sed/sed_4.10.bb:do_configure_ptest_base)
NOTE: recipe acl-2.4.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe sed-4.10-r0: task do_configure_ptest_base: Started
NOTE: recipe sed-4.10-r0: task do_configure_ptest_base: Succeeded
NOTE: recipe acl-2.4.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 622 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_packagedata_setscene)
NOTE: Running task 1406 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/sed/sed_4.10.bb:do_compile)
NOTE: recipe acl-2.4.0-r0: task do_packagedata_setscene: Started
NOTE: recipe sed-4.10-r0: task do_compile: Started
NOTE: recipe acl-2.4.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Setscene tasks completed
NOTE: recipe gmp-6.3.0-r0: task do_compile: Succeeded
NOTE: Running task 1409 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gmp/gmp_6.3.0.bb:do_install)
NOTE: recipe gmp-6.3.0-r0: task do_install: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_package: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_package unihash changed to 96a38ef71f2c8a820ecbdb2fa5e0a1922ac3eb9041185bc982e139e124775fdc
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_packagedata became valid
NOTE: Running setscene task 622 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux-libuuid_2.42.4.bb:do_packagedata_setscene)
NOTE: recipe libcap-ng-0.9.6-r0: task do_package: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_0.9.6.bb:do_package unihash changed to 128b68c1991cfbf3041ccd9ebdad9a8981ee52924d37c1afbf77575e23fc5e25
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_0.9.6.bb:do_packagedata became valid
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_packagedata_setscene: Started
NOTE: Running setscene task 622 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_0.9.6.bb:do_packagedata_setscene)
NOTE: recipe libcap-ng-0.9.6-r0: task do_packagedata_setscene: Started
NOTE: recipe util-linux-libuuid-2.42.4-r0: task do_packagedata_setscene: Succeeded
WARNING: Logfile for failed setscene task is /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/cortexa15t2hf-neon-poky-linux-musleabi/libcap-ng/0.9.6/temp/log.do_packagedata_setscene.570462
WARNING: Setscene task (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_0.9.6.bb:do_packagedata_setscene) failed with exit code '1' - real task will be run instead
NOTE: Setscene tasks completed
NOTE: Running task 1411 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/libcap-ng/libcap-ng_0.9.6.bb:do_packagedata)
NOTE: recipe gmp-6.3.0-r0: task do_install: Succeeded
NOTE: recipe libcap-ng-0.9.6-r0: task do_packagedata: Started
NOTE: Running task 1413 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/mpfr/mpfr_4.2.2.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1414 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/coreutils/coreutils_9.12.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1415 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gmp/gmp_6.3.0.bb:do_package)
NOTE: recipe mpfr-4.2.2-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe gmp-6.3.0-r0: task do_package: Started
NOTE: recipe coreutils-9.12-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe libcap-ng-0.9.6-r0: task do_packagedata: Succeeded
NOTE: recipe mpfr-4.2.2-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1416 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/mpfr/mpfr_4.2.2.bb:do_configure)
NOTE: recipe coreutils-9.12-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1417 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/coreutils/coreutils_9.12.bb:do_configure)
NOTE: recipe mpfr-4.2.2-r0: task do_configure: Started
NOTE: recipe coreutils-9.12-r0: task do_configure: Started
NOTE: recipe sed-4.10-r0: task do_compile: Succeeded
NOTE: Running task 1418 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/sed/sed_4.10.bb:do_compile_ptest_base)
NOTE: recipe sed-4.10-r0: task do_compile_ptest_base: Started
NOTE: recipe ncurses-6.6-r0: task do_configure: Succeeded
NOTE: recipe sed-4.10-r0: task do_compile_ptest_base: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 1419 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_compile)
NOTE: Running task 1420 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/sed/sed_4.10.bb:do_install)
NOTE: recipe ncurses-6.6-r0: task do_compile: Started
NOTE: recipe sed-4.10-r0: task do_install: Started
NOTE: recipe sed-4.10-r0: task do_install: Succeeded
NOTE: Running task 1421 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/sed/sed_4.10.bb:do_install_ptest_base)
NOTE: recipe gmp-6.3.0-r0: task do_package: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gmp/gmp_6.3.0.bb:do_package unihash changed to 7066cdf6940825c15b1d2dbbaa3281ba4f4f7e42312e7edb7344c636cdc6ed1a
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gmp/gmp_6.3.0.bb:do_packagedata became valid
NOTE: recipe sed-4.10-r0: task do_install_ptest_base: Started
NOTE: Running setscene task 614 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/gmp/gmp_6.3.0.bb:do_packagedata_setscene)
NOTE: recipe gmp-6.3.0-r0: task do_packagedata_setscene: Started
NOTE: recipe gmp-6.3.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Setscene tasks completed
NOTE: recipe sed-4.10-r0: task do_install_ptest_base: Succeeded
NOTE: Running task 1423 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/sed/sed_4.10.bb:do_package)
NOTE: Running task 1424 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/sed/sed_4.10.bb:do_populate_sysroot)
NOTE: recipe sed-4.10-r0: task do_package: Started
NOTE: recipe sed-4.10-r0: task do_populate_sysroot: Started
NOTE: recipe sed-4.10-r0: task do_populate_sysroot: Succeeded
NOTE: recipe shadow-4.20.4-r0: task do_configure: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 1425 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_compile)
NOTE: recipe shadow-4.20.4-r0: task do_compile: Started
NOTE: recipe sed-4.10-r0: task do_package: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/sed/sed_4.10.bb:do_package unihash changed to f1233aeb56e603fecfae0f611cc565a3d777cded0e942ac9f92339c134bed0f5
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/sed/sed_4.10.bb:do_packagedata became valid
NOTE: Running setscene task 622 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/sed/sed_4.10.bb:do_packagedata_setscene)
NOTE: recipe sed-4.10-r0: task do_packagedata_setscene: Started
NOTE: recipe mpfr-4.2.2-r0: task do_configure: Succeeded
NOTE: Running task 1426 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/mpfr/mpfr_4.2.2.bb:do_configure_ptest_base)
NOTE: recipe mpfr-4.2.2-r0: task do_configure_ptest_base: Started
NOTE: recipe sed-4.10-r0: task do_packagedata_setscene: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 1428 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/sed/sed_4.10.bb:do_create_spdx)
NOTE: recipe mpfr-4.2.2-r0: task do_configure_ptest_base: Succeeded
NOTE: Running task 1429 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/mpfr/mpfr_4.2.2.bb:do_compile)
NOTE: recipe sed-4.10-r0: task do_create_spdx: Started
NOTE: recipe mpfr-4.2.2-r0: task do_compile: Started
NOTE: recipe sed-4.10-r0: task do_create_spdx: Succeeded
NOTE: recipe shadow-4.20.4-r0: task do_compile: Succeeded
NOTE: Running task 1430 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_install)
NOTE: recipe shadow-4.20.4-r0: task do_install: Started
NOTE: recipe ncurses-6.6-r0: task do_compile: Succeeded
NOTE: Running task 1431 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_install)
NOTE: recipe ncurses-6.6-r0: task do_install: Started
NOTE: recipe shadow-4.20.4-r0: task do_install: Succeeded
NOTE: Running task 1432 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_package)
NOTE: Running task 1434 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_prepare_recipe_sysroot)
NOTE: recipe ptest-runner-2.5.1-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe shadow-4.20.4-r0: task do_package: Started
NOTE: recipe mpfr-4.2.2-r0: task do_compile: Succeeded
NOTE: Running task 1435 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/mpfr/mpfr_4.2.2.bb:do_compile_ptest_base)
NOTE: recipe ptest-runner-2.5.1-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1436 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_configure)
NOTE: recipe mpfr-4.2.2-r0: task do_compile_ptest_base: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_configure: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_configure: Succeeded
NOTE: Running task 1437 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_compile)
NOTE: recipe ptest-runner-2.5.1-r0: task do_compile: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_compile: Succeeded
NOTE: Running task 1438 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_install)
NOTE: recipe ptest-runner-2.5.1-r0: task do_install: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_install: Succeeded
NOTE: recipe shadow-4.20.4-r0: task do_package: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_package unihash changed to 7e35da9f61385e03d29614db47bd8c3b539785960c98699cea1c4a9e37233edb
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_packagedata became valid
NOTE: Running setscene task 622 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_packagedata_setscene)
NOTE: recipe shadow-4.20.4-r0: task do_packagedata_setscene: Started
NOTE: recipe shadow-4.20.4-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe mpfr-4.2.2-r0: task do_compile_ptest_base: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 1440 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/mpfr/mpfr_4.2.2.bb:do_install)
NOTE: Running task 1442 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_package)
NOTE: Running task 1443 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.4.bb:do_create_spdx)
NOTE: recipe ptest-runner-2.5.1-r0: task do_package: Started
NOTE: recipe mpfr-4.2.2-r0: task do_install: Started
NOTE: recipe shadow-4.20.4-r0: task do_create_spdx: Started
NOTE: recipe mpfr-4.2.2-r0: task do_install: Succeeded
NOTE: Running task 1444 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/mpfr/mpfr_4.2.2.bb:do_install_ptest_base)
NOTE: recipe mpfr-4.2.2-r0: task do_install_ptest_base: Started
NOTE: recipe shadow-4.20.4-r0: task do_create_spdx: Succeeded
NOTE: recipe ptest-runner-2.5.1-r0: task do_package: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_package unihash changed to 30f585fe283eded3f699fa4dfe6958d80c11c5be008b0e2b2174a55ad21b7706
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_packagedata became valid
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_create_spdx became valid
NOTE: Running setscene task 621 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_create_spdx_setscene)
NOTE: recipe ptest-runner-2.5.1-r0: task do_create_spdx_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 622 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_packagedata_setscene)
NOTE: recipe ptest-runner-2.5.1-r0: task do_packagedata_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_packagedata_setscene: Succeeded
NOTE: Setscene tasks completed
NOTE: recipe openssl-4.1.1-r0: task do_compile: Succeeded
NOTE: Running task 1447 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_compile_ptest_base)
NOTE: recipe openssl-4.1.1-r0: task do_compile_ptest_base: Started
NOTE: recipe openssl-4.1.1-r0: task do_compile_ptest_base: Succeeded
NOTE: Running task 1448 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_install)
NOTE: recipe openssl-4.1.1-r0: task do_install: Started
NOTE: recipe openssl-4.1.1-r0: task do_install: Succeeded
NOTE: Running task 1449 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_install_ptest_base)
NOTE: recipe openssl-4.1.1-r0: task do_install_ptest_base: Started
NOTE: recipe mpfr-4.2.2-r0: task do_install_ptest_base: Succeeded
NOTE: Running task 1451 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/mpfr/mpfr_4.2.2.bb:do_package)
NOTE: recipe mpfr-4.2.2-r0: task do_package: Started
NOTE: recipe ncurses-6.6-r0: task do_install: Succeeded
NOTE: recipe sqlite3-3_3.54.1-r0: task do_compile: Succeeded
NOTE: Running task 1453 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1454 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1455 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_package)
NOTE: Running task 1456 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/psmisc/psmisc_23.7.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1457 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/procps/procps_4.0.7.bb:do_prepare_recipe_sysroot)
NOTE: Setscene tasks completed
NOTE: Running task 1458 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.54.1.bb:do_install)
NOTE: recipe readline-8.3-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe bash-5.3-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe ncurses-6.6-r0: task do_package: Started
NOTE: recipe psmisc-23.7-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe procps-4.0.7-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe sqlite3-3_3.54.1-r0: task do_install: Started
NOTE: recipe sqlite3-3_3.54.1-r0: task do_install: Succeeded
NOTE: recipe bash-5.3-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1460 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_prepare_recipe_sysroot)
NOTE: recipe readline-8.3-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1461 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.54.1.bb:do_package)
NOTE: recipe psmisc-23.7-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe procps-4.0.7-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1462 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_configure)
NOTE: Running task 1463 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_configure)
NOTE: Running task 1464 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/procps/procps_4.0.7.bb:do_configure)
NOTE: Running task 1465 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/psmisc/psmisc_23.7.bb:do_configure)
NOTE: recipe sqlite3-3_3.54.1-r0: task do_package: Started
NOTE: recipe readline-8.3-r0: task do_configure: Started
NOTE: recipe util-linux-2.42.4-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe bash-5.3-r0: task do_configure: Started
NOTE: recipe procps-4.0.7-r0: task do_configure: Started
NOTE: recipe psmisc-23.7-r0: task do_configure: Started
NOTE: recipe util-linux-2.42.4-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1466 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_configure)
NOTE: recipe util-linux-2.42.4-r0: task do_configure: Started
NOTE: recipe mpfr-4.2.2-r0: task do_package: Succeeded
NOTE: Running task 1467 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/mpfr/mpfr_4.2.2.bb:do_packagedata)
NOTE: recipe mpfr-4.2.2-r0: task do_packagedata: Started
NOTE: recipe mpfr-4.2.2-r0: task do_packagedata: Succeeded
NOTE: recipe sqlite3-3_3.54.1-r0: task do_package: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.54.1.bb:do_package unihash changed to 5798bd1cca4045525974dbf0add7f00afb5a74550e991788cbcd58e14c6d5d38
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.54.1.bb:do_packagedata became valid
NOTE: Running setscene task 619 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/sqlite/sqlite3_3.54.1.bb:do_packagedata_setscene)
NOTE: recipe sqlite3-3_3.54.1-r0: task do_packagedata_setscene: Started
NOTE: recipe sqlite3-3_3.54.1-r0: task do_packagedata_setscene: Succeeded
NOTE: Setscene tasks completed
NOTE: recipe readline-8.3-r0: task do_configure: Succeeded
NOTE: Running task 1469 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_compile)
NOTE: recipe readline-8.3-r0: task do_compile: Started
NOTE: recipe readline-8.3-r0: task do_compile: Succeeded
NOTE: Running task 1470 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_install)
NOTE: recipe readline-8.3-r0: task do_install: Started
NOTE: recipe perl-5.44.0-r0: task do_configure: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 1471 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/perl/perl_5.44.0.bb:do_configure_ptest_base)
NOTE: recipe perl-5.44.0-r0: task do_configure_ptest_base: Started
NOTE: recipe perl-5.44.0-r0: task do_configure_ptest_base: Succeeded
NOTE: Running task 1472 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/perl/perl_5.44.0.bb:do_compile)
NOTE: recipe perl-5.44.0-r0: task do_compile: Started
NOTE: recipe readline-8.3-r0: task do_install: Succeeded
NOTE: Running task 1473 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_populate_sysroot)
NOTE: recipe readline-8.3-r0: task do_populate_sysroot: Started
NOTE: recipe readline-8.3-r0: task do_populate_sysroot: Succeeded
NOTE: Running task 1474 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/gawk/gawk_5.4.1.bb:do_prepare_recipe_sysroot)
NOTE: recipe gawk-5.4.1-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe gawk-5.4.1-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1475 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/gawk/gawk_5.4.1.bb:do_configure)
NOTE: recipe gawk-5.4.1-r0: task do_configure: Started
NOTE: recipe ncurses-6.6-r0: task do_package: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_package unihash changed to 0b2686e9b75226007d6e4f3a36dde20cc31f6d513a2197084fc73f1ff114060e
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_create_spdx became valid
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_packagedata became valid
NOTE: Running setscene task 619 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_create_spdx_setscene)
NOTE: recipe coreutils-9.12-r0: task do_configure: Succeeded
NOTE: Running task 1476 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/coreutils/coreutils_9.12.bb:do_configure_ptest_base)
NOTE: recipe ncurses-6.6-r0: task do_create_spdx_setscene: Started
NOTE: recipe ncurses-6.6-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 622 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_packagedata_setscene)
NOTE: recipe coreutils-9.12-r0: task do_configure_ptest_base: Started
NOTE: recipe coreutils-9.12-r0: task do_configure_ptest_base: Succeeded
NOTE: Running task 1477 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/coreutils/coreutils_9.12.bb:do_compile)
NOTE: recipe ncurses-6.6-r0: task do_packagedata_setscene: Started
NOTE: recipe coreutils-9.12-r0: task do_compile: Started
NOTE: recipe ncurses-6.6-r0: task do_packagedata_setscene: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 1479 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_package)
NOTE: recipe readline-8.3-r0: task do_package: Started
NOTE: recipe procps-4.0.7-r0: task do_configure: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 1481 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/procps/procps_4.0.7.bb:do_compile)
NOTE: recipe procps-4.0.7-r0: task do_compile: Started
NOTE: recipe readline-8.3-r0: task do_package: Succeeded
NOTE: Running task 1482 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/readline/readline_8.3.bb:do_packagedata)
NOTE: recipe readline-8.3-r0: task do_packagedata: Started
NOTE: recipe openssl-4.1.1-r0: task do_install_ptest_base: Succeeded
NOTE: Running task 1483 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_package)
NOTE: Running task 1484 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_populate_sysroot)
NOTE: recipe openssl-4.1.1-r0: task do_populate_sysroot: Started
NOTE: recipe openssl-4.1.1-r0: task do_package: Started
NOTE: recipe readline-8.3-r0: task do_packagedata: Succeeded
NOTE: recipe psmisc-23.7-r0: task do_configure: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 1485 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/psmisc/psmisc_23.7.bb:do_configure_ptest_base)
NOTE: recipe psmisc-23.7-r0: task do_configure_ptest_base: Started
NOTE: recipe psmisc-23.7-r0: task do_configure_ptest_base: Succeeded
NOTE: Running task 1486 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/psmisc/psmisc_23.7.bb:do_compile)
NOTE: recipe psmisc-23.7-r0: task do_compile: Started
NOTE: recipe openssl-4.1.1-r0: task do_populate_sysroot: Succeeded
NOTE: recipe bash-5.3-r0: task do_configure: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 1487 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_configure_ptest_base)
NOTE: recipe bash-5.3-r0: task do_configure_ptest_base: Started
NOTE: recipe bash-5.3-r0: task do_configure_ptest_base: Succeeded
NOTE: Running task 1488 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_compile)
NOTE: recipe bash-5.3-r0: task do_compile: Started
NOTE: recipe psmisc-23.7-r0: task do_compile: Succeeded
NOTE: Running task 1489 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/psmisc/psmisc_23.7.bb:do_compile_ptest_base)
NOTE: recipe psmisc-23.7-r0: task do_compile_ptest_base: Started
NOTE: recipe psmisc-23.7-r0: task do_compile_ptest_base: Succeeded
NOTE: Running task 1490 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/psmisc/psmisc_23.7.bb:do_install)
NOTE: recipe psmisc-23.7-r0: task do_install: Started
NOTE: recipe procps-4.0.7-r0: task do_compile: Succeeded
NOTE: Running task 1491 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/procps/procps_4.0.7.bb:do_install)
NOTE: recipe procps-4.0.7-r0: task do_install: Started
NOTE: recipe coreutils-9.12-r0: task do_compile: Succeeded
NOTE: Running task 1492 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/coreutils/coreutils_9.12.bb:do_compile_ptest_base)
NOTE: recipe coreutils-9.12-r0: task do_compile_ptest_base: Started
NOTE: recipe coreutils-9.12-r0: task do_compile_ptest_base: Succeeded
NOTE: Running task 1493 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/coreutils/coreutils_9.12.bb:do_install)
NOTE: recipe coreutils-9.12-r0: task do_install: Started
NOTE: recipe psmisc-23.7-r0: task do_install: Succeeded
NOTE: Running task 1494 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/psmisc/psmisc_23.7.bb:do_install_ptest_base)
NOTE: recipe psmisc-23.7-r0: task do_install_ptest_base: Started
NOTE: recipe psmisc-23.7-r0: task do_install_ptest_base: Succeeded
NOTE: Running task 1495 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/psmisc/psmisc_23.7.bb:do_package)
NOTE: recipe procps-4.0.7-r0: task do_install: Succeeded
NOTE: Running task 1496 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/procps/procps_4.0.7.bb:do_package)
NOTE: recipe psmisc-23.7-r0: task do_package: Started
NOTE: recipe procps-4.0.7-r0: task do_package: Started
NOTE: recipe coreutils-9.12-r0: task do_install: Succeeded
NOTE: Running task 1497 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/coreutils/coreutils_9.12.bb:do_install_ptest_base)
NOTE: recipe coreutils-9.12-r0: task do_install_ptest_base: Started
NOTE: recipe procps-4.0.7-r0: task do_package: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/procps/procps_4.0.7.bb:do_package unihash changed to 32724f8d41209ba83e2aae618792b179e8aa2d07f10101130cecad010106b3aa
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/procps/procps_4.0.7.bb:do_packagedata became valid
NOTE: Running setscene task 622 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/procps/procps_4.0.7.bb:do_packagedata_setscene)
NOTE: recipe procps-4.0.7-r0: task do_packagedata_setscene: Started
NOTE: recipe procps-4.0.7-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe psmisc-23.7-r0: task do_package: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/psmisc/psmisc_23.7.bb:do_package unihash changed to 01443140d332113368d5a1b4ec6ec9af13d0b4c9b1ca37ead798c2f63824c807
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/psmisc/psmisc_23.7.bb:do_packagedata became valid
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_package_qa became valid
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_package_write_deb became valid
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_package_write_ipk became valid
NOTE: Running setscene task 619 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_package_write_deb_setscene)
NOTE: Running setscene task 620 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_package_qa_setscene)
NOTE: Running setscene task 621 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_package_write_ipk_setscene)
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_qa_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_write_deb_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_write_ipk_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_qa_setscene: Succeeded
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_write_deb_setscene: Succeeded
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_write_ipk_setscene: Succeeded
NOTE: Running setscene task 622 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/psmisc/psmisc_23.7.bb:do_packagedata_setscene)
NOTE: recipe psmisc-23.7-r0: task do_packagedata_setscene: Started
NOTE: recipe bash-5.3-r0: task do_compile: Succeeded
NOTE: Running task 1499 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_compile_ptest_base)
NOTE: recipe psmisc-23.7-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe bash-5.3-r0: task do_compile_ptest_base: Started
NOTE: Setscene tasks completed
NOTE: Running task 1503 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_package_write_rpm)
NOTE: recipe bash-5.3-r0: task do_compile_ptest_base: Succeeded
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_write_rpm: Started
NOTE: Running task 1505 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_install)
NOTE: recipe bash-5.3-r0: task do_install: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_write_rpm: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_package_write_rpm unihash changed to 4f405831d02a24bf8ec6d3d4733cfb01e911c5b6bdf8ef60f2a92bdb4663d68b
NOTE: recipe util-linux-2.42.4-r0: task do_configure: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 1506 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_configure_ptest_base)
NOTE: recipe util-linux-2.42.4-r0: task do_configure_ptest_base: Started
NOTE: recipe util-linux-2.42.4-r0: task do_configure_ptest_base: Succeeded
NOTE: Running task 1507 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_compile)
NOTE: recipe util-linux-2.42.4-r0: task do_compile: Started
NOTE: recipe coreutils-9.12-r0: task do_install_ptest_base: Succeeded
NOTE: Running task 1508 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/coreutils/coreutils_9.12.bb:do_package)
NOTE: recipe coreutils-9.12-r0: task do_package: Started
NOTE: recipe bash-5.3-r0: task do_install: Succeeded
NOTE: Running task 1509 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_install_ptest_base)
NOTE: recipe bash-5.3-r0: task do_install_ptest_base: Started
NOTE: recipe bash-5.3-r0: task do_install_ptest_base: Succeeded
NOTE: Running task 1510 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_package)
NOTE: recipe bash-5.3-r0: task do_package: Started
NOTE: recipe gawk-5.4.1-r0: task do_configure: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 1512 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/gawk/gawk_5.4.1.bb:do_configure_ptest_base)
NOTE: recipe gawk-5.4.1-r0: task do_configure_ptest_base: Started
NOTE: recipe gawk-5.4.1-r0: task do_configure_ptest_base: Succeeded
NOTE: Running task 1513 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/gawk/gawk_5.4.1.bb:do_compile)
NOTE: recipe gawk-5.4.1-r0: task do_compile: Started
NOTE: recipe openssl-4.1.1-r0: task do_package: Succeeded
NOTE: Running task 1514 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_packagedata)
NOTE: recipe openssl-4.1.1-r0: task do_packagedata: Started
NOTE: recipe openssl-4.1.1-r0: task do_packagedata: Succeeded
NOTE: Running task 1515 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_create_spdx)
NOTE: recipe openssl-4.1.1-r0: task do_create_spdx: Started
NOTE: recipe util-linux-2.42.4-r0: task do_compile: Succeeded
NOTE: Running task 1516 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_compile_ptest_base)
NOTE: recipe util-linux-2.42.4-r0: task do_compile_ptest_base: Started
NOTE: recipe gawk-5.4.1-r0: task do_compile: Succeeded
NOTE: Running task 1517 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/gawk/gawk_5.4.1.bb:do_compile_ptest_base)
NOTE: recipe gawk-5.4.1-r0: task do_compile_ptest_base: Started
NOTE: recipe gawk-5.4.1-r0: task do_compile_ptest_base: Succeeded
NOTE: Running task 1518 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/gawk/gawk_5.4.1.bb:do_install)
NOTE: recipe bash-5.3-r0: task do_package: Succeeded
NOTE: recipe gawk-5.4.1-r0: task do_install: Started
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_package unihash changed to 7e6f4a301186179964c2ae4a3410eb17efd38d065dd75f6344c23d8618a14ddd
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_create_spdx became valid
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_packagedata became valid
NOTE: Running setscene task 621 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_create_spdx_setscene)
NOTE: recipe bash-5.3-r0: task do_create_spdx_setscene: Started
NOTE: recipe bash-5.3-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 622 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_packagedata_setscene)
NOTE: recipe bash-5.3-r0: task do_packagedata_setscene: Started
NOTE: recipe bash-5.3-r0: task do_packagedata_setscene: Succeeded
NOTE: Setscene tasks completed
NOTE: recipe util-linux-2.42.4-r0: task do_compile_ptest_base: Succeeded
NOTE: Running task 1521 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_install)
NOTE: recipe util-linux-2.42.4-r0: task do_install: Started
NOTE: recipe openssl-4.1.1-r0: task do_create_spdx: Succeeded
NOTE: recipe gawk-5.4.1-r0: task do_install: Succeeded
NOTE: Running task 1522 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/gawk/gawk_5.4.1.bb:do_install_ptest_base)
NOTE: recipe gawk-5.4.1-r0: task do_install_ptest_base: Started
NOTE: recipe util-linux-2.42.4-r0: task do_install: Succeeded
NOTE: Running task 1523 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_install_ptest_base)
NOTE: recipe util-linux-2.42.4-r0: task do_install_ptest_base: Started
NOTE: recipe util-linux-2.42.4-r0: task do_install_ptest_base: Succeeded
NOTE: Running task 1524 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_package)
NOTE: recipe util-linux-2.42.4-r0: task do_package: Started
NOTE: recipe gawk-5.4.1-r0: task do_install_ptest_base: Succeeded
NOTE: Running task 1525 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/gawk/gawk_5.4.1.bb:do_package)
NOTE: recipe gawk-5.4.1-r0: task do_package: Started
NOTE: recipe coreutils-9.12-r0: task do_package: Succeeded
NOTE: Running task 1526 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/coreutils/coreutils_9.12.bb:do_packagedata)
NOTE: recipe coreutils-9.12-r0: task do_packagedata: Started
NOTE: recipe coreutils-9.12-r0: task do_packagedata: Succeeded
NOTE: recipe gawk-5.4.1-r0: task do_package: Succeeded
NOTE: Running task 1527 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/gawk/gawk_5.4.1.bb:do_packagedata)
NOTE: recipe gawk-5.4.1-r0: task do_packagedata: Started
NOTE: recipe gawk-5.4.1-r0: task do_packagedata: Succeeded
NOTE: recipe util-linux-2.42.4-r0: task do_package: Succeeded
NOTE: Running task 1528 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/util-linux/util-linux_2.42.4.bb:do_packagedata)
NOTE: recipe util-linux-2.42.4-r0: task do_packagedata: Started
NOTE: recipe util-linux-2.42.4-r0: task do_packagedata: Succeeded
NOTE: recipe perl-5.44.0-r0: task do_compile: Succeeded
NOTE: Running task 1529 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/perl/perl_5.44.0.bb:do_compile_ptest_base)
NOTE: recipe perl-5.44.0-r0: task do_compile_ptest_base: Started
NOTE: recipe perl-5.44.0-r0: task do_compile_ptest_base: Succeeded
NOTE: Running task 1530 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/perl/perl_5.44.0.bb:do_install)
NOTE: recipe perl-5.44.0-r0: task do_install: Started
NOTE: recipe perl-5.44.0-r0: task do_install: Succeeded
NOTE: Running task 1531 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/perl/perl_5.44.0.bb:do_install_ptest_base)
NOTE: recipe perl-5.44.0-r0: task do_install_ptest_base: Started
NOTE: recipe perl-5.44.0-r0: task do_install_ptest_base: Succeeded
NOTE: Running task 1532 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/perl/perl_5.44.0.bb:do_package)
NOTE: Running task 1533 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/perl/perl_5.44.0.bb:do_populate_sysroot)
NOTE: recipe perl-5.44.0-r0: task do_populate_sysroot: Started
NOTE: recipe perl-5.44.0-r0: task do_package: Started
NOTE: recipe perl-5.44.0-r0: task do_populate_sysroot: Succeeded
NOTE: recipe perl-5.44.0-r0: task do_package: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/perl/perl_5.44.0.bb:do_package unihash changed to 84f1085051c6dd9151b453c532c13dd2f1453f90450afcc50b59b642a081be9d
NOTE: Setscene task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/perl/perl_5.44.0.bb:do_packagedata became valid
NOTE: Running setscene task 622 of 622 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/perl/perl_5.44.0.bb:do_packagedata_setscene)
NOTE: recipe perl-5.44.0-r0: task do_packagedata_setscene: Started
NOTE: recipe perl-5.44.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 1535 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/perl/perl_5.44.0.bb:do_create_spdx)
NOTE: Running task 1536 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_package_write_ipk)
NOTE: Running task 1537 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_package_write_deb)
NOTE: Running task 1538 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_package_write_rpm)
NOTE: Running task 1539 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_package_qa)
NOTE: Running task 1540 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/perl/perl_5.44.0.bb:do_package_write_ipk)
NOTE: Running task 1541 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/perl/perl_5.44.0.bb:do_package_write_deb)
NOTE: recipe perl-5.44.0-r0: task do_create_spdx: Started
NOTE: Running task 1542 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/perl/perl_5.44.0.bb:do_package_write_rpm)
NOTE: Running task 1543 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/perl/perl_5.44.0.bb:do_package_qa)
NOTE: Running task 1544 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/sed/sed_4.10.bb:do_package_write_ipk)
NOTE: recipe bash-5.3-r0: task do_package_write_deb: Started
NOTE: recipe bash-5.3-r0: task do_package_write_ipk: Started
NOTE: Running task 1545 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/sed/sed_4.10.bb:do_package_write_deb)
NOTE: recipe bash-5.3-r0: task do_package_write_rpm: Started
NOTE: Running task 1546 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/sed/sed_4.10.bb:do_package_write_rpm)
NOTE: recipe bash-5.3-r0: task do_package_qa: Started
NOTE: Running task 1547 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/sed/sed_4.10.bb:do_package_qa)
NOTE: Running task 1548 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_package_write_ipk)
NOTE: recipe perl-5.44.0-r0: task do_package_write_ipk: Started
NOTE: recipe perl-5.44.0-r0: task do_package_write_deb: Started
NOTE: Running task 1549 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_package_write_deb)
NOTE: recipe perl-5.44.0-r0: task do_package_write_rpm: Started
NOTE: Running task 1550 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_package_write_rpm)
NOTE: recipe perl-5.44.0-r0: task do_package_qa: Started
NOTE: recipe sed-4.10-r0: task do_package_write_ipk: Started
NOTE: recipe sed-4.10-r0: task do_package_write_deb: Started
NOTE: recipe sed-4.10-r0: task do_package_write_rpm: Started
NOTE: recipe sed-4.10-r0: task do_package_qa: Started
NOTE: recipe openssl-4.1.1-r0: task do_package_write_rpm: Started
NOTE: recipe openssl-4.1.1-r0: task do_package_write_deb: Started
NOTE: recipe openssl-4.1.1-r0: task do_package_write_ipk: Started
NOTE: recipe sed-4.10-r0: task do_package_qa: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/sed/sed_4.10.bb:do_package_qa unihash changed to 72870731dce6b21599612b25ff5e17d780ea671c0735be13cab083c0dfe586d1
NOTE: Running task 1551 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_package_qa)
NOTE: recipe openssl-4.1.1-r0: task do_package_qa: Started
NOTE: recipe sed-4.10-r0: task do_package_write_ipk: Succeeded
NOTE: recipe sed-4.10-r0: task do_package_write_rpm: Succeeded
NOTE: recipe sed-4.10-r0: task do_package_write_deb: Succeeded
NOTE: recipe bash-5.3-r0: task do_package_write_deb: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_package_write_deb unihash changed to e22060273e38a4062634ac3e14436d14b9e315585a892b47f58ff63359e8ecb5
NOTE: recipe bash-5.3-r0: task do_package_write_ipk: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_package_write_ipk unihash changed to 3587eff97f9dc071ca55c94edcceec4bad90d2c20fcef8b1209ba40331751488
NOTE: recipe bash-5.3-r0: task do_package_write_rpm: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_package_write_rpm unihash changed to 155df2ab3e3d7b4b0287a073b79d915e1bbe675d63683c8a7b01f65355950100
NOTE: recipe bash-5.3-r0: task do_package_qa: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/bash/bash_5.3.bb:do_package_qa unihash changed to 835d774fe9c4778ded279851940c9bd37261b89fcacc398807e9afc99cf891e4
NOTE: recipe openssl-4.1.1-r0: task do_package_write_ipk: Succeeded
NOTE: recipe openssl-4.1.1-r0: task do_package_qa: Succeeded
NOTE: recipe perl-5.44.0-r0: task do_create_spdx: Succeeded
NOTE: recipe openssl-4.1.1-r0: task do_package_write_rpm: Succeeded
NOTE: Running task 1552 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_create_package_spdx)
NOTE: recipe openssl-4.1.1-r0: task do_create_package_spdx: Started
NOTE: recipe perl-5.44.0-r0: task do_package_write_ipk: Succeeded
NOTE: recipe openssl-4.1.1-r0: task do_create_package_spdx: Succeeded
NOTE: recipe perl-5.44.0-r0: task do_package_qa: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/perl/perl_5.44.0.bb:do_package_qa unihash changed to fec574ccda2aeb27f6e3e7620986fcbb542c3b3436f9e9ae41cfc6a2b18718ab
NOTE: recipe openssl-4.1.1-r0: task do_package_write_deb: Succeeded
NOTE: recipe perl-5.44.0-r0: task do_package_write_deb: Succeeded
NOTE: recipe perl-5.44.0-r0: task do_package_write_rpm: Succeeded
NOTE: Running noexec task 1553 of 1553 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-connectivity/openssl/openssl_4.1.1.bb:do_build)
NOTE: Tasks Summary: Attempted 1553 tasks of which 1165 didn't need to be rerun and all succeeded.
NOTE: Writing buildhistory
NOTE: Writing buildhistory took: 1 seconds

Summary: There were 10 ERROR messages, returning a non-zero exit code.
ERROR: libcap-ng-0.9.6-r0 do_packagedata_setscene: QA Issue: Package version for package libcap-ng-src went backwards which would break package feeds (from 0:1.0-r0 to 0:0.9.6-r0) [version-going-backwards]
ERROR: libcap-ng-0.9.6-r0 do_packagedata_setscene: QA Issue: Package version for package libcap-ng-dbg went backwards which would break package feeds (from 0:1.0-r0 to 0:0.9.6-r0) [version-going-backwards]
ERROR: libcap-ng-0.9.6-r0 do_packagedata_setscene: QA Issue: Package version for package libcap-ng-staticdev went backwards which would break package feeds (from 0:1.0-r0 to 0:0.9.6-r0) [version-going-backwards]
ERROR: libcap-ng-0.9.6-r0 do_packagedata_setscene: QA Issue: Package version for package libcap-ng-dev went backwards which would break package feeds (from 0:1.0-r0 to 0:0.9.6-r0) [version-going-backwards]
ERROR: libcap-ng-0.9.6-r0 do_packagedata_setscene: QA Issue: Package version for package libcap-ng-doc went backwards which would break package feeds (from 0:1.0-r0 to 0:0.9.6-r0) [version-going-backwards]
ERROR: libcap-ng-0.9.6-r0 do_packagedata_setscene: QA Issue: Package version for package libcap-ng-locale went backwards which would break package feeds (from 0:1.0-r0 to 0:0.9.6-r0) [version-going-backwards]
ERROR: libcap-ng-0.9.6-r0 do_packagedata_setscene: QA Issue: Package version for package libcap-ng-bin went backwards which would break package feeds (from 0:1.0-r0 to 0:0.9.6-r0) [version-going-backwards]
ERROR: libcap-ng-0.9.6-r0 do_packagedata_setscene: QA Issue: Package version for package libcap-ng-bash-completion went backwards which would break package feeds (from 0:1.0-r0 to 0:0.9.6-r0) [version-going-backwards]
ERROR: libcap-ng-0.9.6-r0 do_packagedata_setscene: QA Issue: Package version for package libcap-ng went backwards which would break package feeds (from 0:1.0-r0 to 0:0.9.6-r0) [version-going-backwards]
ERROR: libcap-ng-0.9.6-r0 do_packagedata_setscene: Fatal QA errors were found, failing task.

--===============7404195109922635234==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-openssl-upgrade-4.1.0-4.1.1.patch"

RnJvbSBmZTU2M2FlOWRkYzRlZGY1NmRmM2M1NjIzM2VjNTI4NDY4ZGVhNTlhIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFdlZCwgMiBEZWMgMjAyNiAwNTo0NToyMyArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIG9w
ZW5zc2w6IHVwZ3JhZGUgNC4xLjAgLT4gNC4xLjEKTUlNRS1WZXJzaW9uOiAxLjAKQ29udGVudC1U
eXBlOiB0ZXh0L3BsYWluOyBjaGFyc2V0PVVURi04CkNvbnRlbnQtVHJhbnNmZXItRW5jb2Rpbmc6
IDhiaXQKCiMjIyBDaGFuZ2VzIGJldHdlZW4gNC4xLjAgYW5kIDQuMS4xIFsxIERlYyAyMDI2XQog
ICBTZXZlcml0eTogTW9kZXJhdGUKCiAgIElzc3VlIHN1bW1hcnk6IEEgVExTIGNsaWVudCB1c2lu
ZyBFbmNyeXB0ZWQgQ2xpZW50IEhlbGxvIChFQ0gpIGNhbiBiZSBtYWRlCiAgIHRvIGFjY2VwdCBh
IGNlcnRpZmljYXRlIGZvciBhIGRvbWFpbiBjaG9zZW4gYnkgYW4gYXR0YWNrZXIgYXMgdmFsaWQK
ICAgZm9yIHRoZSBzZXJ2ZXIgbmFtZSB0aGUgYXBwbGljYXRpb24gcmVxdWVzdGVkLgoKICAgSW1w
YWN0IHN1bW1hcnk6IEFuIGF0dGFja2VyIHdobyBjYW4gZm9yZ2UgRE5TIHJlc3BvbnNlcyB0byBh
IGNsaWVudCBjYW4KICAgaW1wZXJzb25hdGUgYW55IHNlcnZlciB0aGUgY2xpZW50IGNvbm5lY3Rz
IHRvIHVzaW5nIEVDSC4gIFRoZSBjbGllbnQKICAgdGhlbiBzZW5kcyBpdHMgYXBwbGljYXRpb24g
ZGF0YSB0byB0aGUgYXR0YWNrZXIgYW5kIGFjY2VwdHMgdGhlIGF0dGFja2VyJ3MKICAgcmVzcG9u
c2VzIGFzIGNvbWluZyBmcm9tIHRoZSByZXF1ZXN0ZWQgc2VydmVyLgoKICAgUmVwb3J0ZWQgYnk6
IEFudGhyb3BpYydzIE9TUyBTY2FubmVyIChmaW5kaW5nIEFOVC0yMDI2LUJHNk5KTzRVKSwKICAg
TGF1cmVudCBHYWZmaWUgKHNlY29yaXpvbi5jb20pLCBJZ29yIE1vcmdlbnN0ZXJuaSBhbmQgS2hh
bGVkIFN1bGltYW4gKEFpc2xlCiAgIFJlc2VhcmNoKSwgU2FiaXRoIFNhaGViLgoKICAgKFtDVkUt
MjAyNi0xMjA2NjVdKQogICAqU2FiaXRoIFNhaGViKgogICBTZXZlcml0eTogTW9kZXJhdGUKCiAg
IElzc3VlIHN1bW1hcnk6IEFuIGFwcGxpY2F0aW9uIHRoYXQgcGFyc2VzIGEgbWFsaWNpb3VzbHkg
Y3JhZnRlZCBERVIgQ1JMLAogICBjZXJ0aWZpY2F0ZSBvciBDU1IgZnJvbSBhIGJ1ZmZlciBsYXJn
ZXIgdGhhbiA0IEdpQiBtYXkgdHJpZ2dlciBhIGhlYXAgYnVmZmVyCiAgIG92ZXJmbG93IHdoZW4g
T3BlblNTTCByZS1lbmNvZGVzIHRoZSBpdGVtJ3MgY2FjaGVkIGVuY29kaW5nLgoKICAgSW1wYWN0
IHN1bW1hcnk6IEFuIGF0dGFja2VyIHdobyBzdXBwbGllcyBhIGNyYWZ0ZWQgQ1JMLCBjZXJ0aWZp
Y2F0ZSBvciBDU1IKICAgdG8gYW4gYXBwbGljYXRpb24gdGhhdCBwYXJzZXMgdW50cnVzdGVkIERF
UiBmcm9tIGEgYnVmZmVyIGxhcmdlciB0aGFuIDQgR2lCCiAgIGNhdXNlcyBhIGhlYXAgb3V0LW9m
LWJvdW5kcyB3cml0ZSBvZiBhdHRhY2tlci1jb250cm9sbGVkIGRhdGEsIGNyYXNoaW5nCiAgIHRo
ZSBwcm9jZXNzLCByZXN1bHRpbmcgaW4gRGVuaWFsIG9mIFNlcnZpY2UuCgogICBSZXBvcnRlZCBi
eTogQmhhYmFuaSBTYW5rYXIgRGFzLgogICAoW0NWRS0yMDI2LTEyMDY2N10pCiAgICpOaWtvbGEg
UGFqa292c2vDvSBhbmQgQmhhYmFuaSBTYW5rYXIgRGFzKgogICBTZXZlcml0eTogTW9kZXJhdGUK
CiAgIElzc3VlIHN1bW1hcnk6IEEgcGVlciB0aGF0IGNhbiBtYWtlIGFuIE9wZW5TU0wgVExTIG9y
IERUTFMgc2VydmVyIHByb2Nlc3MKICAgcmVwZWF0ZWQgYENsaWVudEhlbGxvYHMgb24gdGhlIHNh
bWUgY29ubmVjdGlvbiwgY2F1c2VzIHRoZSBzZXJ2ZXIgdG8gYXBwZW5kCiAgIGV2ZXJ5IG1lc3Nh
Z2UgdG8gYSBwZXItY29ubmVjdGlvbiBidWZmZXIgd2l0aG91dCBhbnkgbGltaXQuICBUaGlzIGhh
cHBlbnMKICAgZXZlbiBpZiB0aGUgc2VydmVyIGRvZXMgbm90IHVzZSBFQ0ggKEVuY3J5cHRlZCBD
bGllbnQgSGVsbG8pIHN1cHBvcnQuCgogICBJbXBhY3Qgc3VtbWFyeTogQW4gdW5hdXRoZW50aWNh
dGVkIHBlZXIgY2FuIGV4aGF1c3QgYSBzZXJ2ZXIncyBtZW1vcnkKICAgYnkgc2VuZGluZyBgQ2xp
ZW50SGVsbG9gcyB0aGF0IHRoZSBzZXJ2ZXIgcmV0YWlucywgY2F1c2luZyBEZW5pYWwgb2YgU2Vy
dmljZS4KICAgU2VydmVycyBpbiB0aGVpciBkZWZhdWx0IGNvbmZpZ3VyYXRpb24gYXJlIGFmZmVj
dGVkLCBpbmNsdWRpbmcgVExTLTEuMi1vbmx5CiAgIHNlcnZlcnMuICBUaGUgYXR0YWNrZXIgbXVz
dCBzZW5kIGFzIG11Y2ggZGF0YSBhcyBpcyByZXRhaW5lZCwgYW5kIHRoZSBtZW1vcnkKICAgaXMg
cmVsZWFzZWQgd2hlbiB0aGUgY29ubmVjdGlvbiBpcyBmcmVlZC4KCiAgIFJlcG9ydGVkLWJ5OiBB
bnRocm9waWMncyBPU1MgU2Nhbm5lciAoZmluZGluZyBBTlQtMjAyNi04SVVQVjhTQiksCiAgIEFy
ZWcgR2FzcGFyeWFuLgoKICAgKFtDVkUtMjAyNi0xMjM3ODBdKQogICAqTWF0dCBDYXN3ZWxsKgog
ICBTZXZlcml0eTogTG93CgogICBJc3N1ZSBzdW1tYXJ5OiBBIHNlcnZlciBjb25maWd1cmVkIHdp
dGggdGhlIFN1aXRlIEIgY2VydGlmaWNhdGUgZmxhZyB0aHJvdWdoCiAgIGBTU0xfQ1RYX3NldF9j
ZXJ0X2ZsYWdzKClgIGFuZCB3aXRoIFRMUyAxLjMgZW5hYmxlZCBtYXkgcmVhZCBwYXN0IHRoZSBl
bmQgb2YKICAgYSBmaXhlZCBncm91cCBsaXN0IHdoZW4gaXQgcHJvY2Vzc2VzIGEgYENsaWVudEhl
bGxvYCB3aG9zZSBgc3VwcG9ydGVkX2dyb3Vwc2AKICAgYW5kIGBrZXlfc2hhcmVgIGNvbnRhaW4g
bm8gU3VpdGUgQiBncm91cC4KCiAgIEltcGFjdCBzdW1tYXJ5OiBBIHJlbW90ZSBjbGllbnQgY2Fu
IHNlbmQgYSBgQ2xpZW50SGVsbG9gIHRoYXQgbWFrZXMKICAgdGhlIHNlcnZlciByZWFkIHBhc3Qg
dGhlIGVuZCBvZiBhIHN0YXRpYyBhcnJheS4gIFRoZSB2YWx1ZXMgcmVhZCBhcmUgbmV2ZXIKICAg
cmV0dXJuZWQgdG8gdGhlIGNsaWVudCwgc28gbm8gbWVtb3J5IGlzIGRpc2Nsb3NlZDsgIG9uIGJ1
aWxkcyB3aXRoIHNhbml0aXplcnMKICAgb3IgaGFyZGVuZWQgYWxsb2NhdG9ycyB0aGUgcmVhZCBt
YXkgY3Jhc2ggdGhlIHByb2Nlc3MsIGNhdXNpbmcgRGVuaWFsCiAgIG9mIFNlcnZpY2UuCgogICBS
ZXBvcnRlZCBieTogTGF1cmVudCBHYWZmaWUgKHNlY29yaXpvbi5jb20pLgoKICAgKFtDVkUtMjAy
Ni0zNTE5MF0pCiAgIDwhLS0gLS0+CgogICAqRGFuaWVsIEt1YmVjKgogICBTZXZlcml0eTogTG93
CgogICBJc3N1ZSBzdW1tYXJ5OiBBIFFVSUMgcGVlciB0aGF0IHNlbmRzIG1hbnkgc21hbGwgb3V0
LW9mLW9yZGVyIGBTVFJFQU1gCiAgIGZyYWdtZW50cyB3aGlsZSB3aXRoaG9sZGluZyB0aGUgZmly
c3QgYnl0ZSBvZiB0aGUgc3RyZWFtIG1heSBjYXVzZSBPcGVuU1NMCiAgIFFVSUMgc3RhY2sgdG8g
YnVmZmVyIGEgbGFyZ2UgbnVtYmVyIG9mIHJlYXNzZW1ibHkgbm9kZXMgb2NjdXB5aW5nIG11Y2gK
ICAgbGFyZ2VyIG1lbW9yeSB0aGFuIHRoZSBhY3R1YWwgZGF0YSBzZW50LgoKICAgSW1wYWN0IHN1
bW1hcnk6IEEgcmVtb3RlIHBlZXIgY2FuIHBpbiBsYXJnZSBhbW91bnRzIG9mIG1lbW9yeSBvbiBh
IHNlcnZlcgogICB0aGF0IGFjY2VwdHMgaW5jb21pbmcgUVVJQyBzdHJlYW1zLCBwb3RlbnRpYWxs
eSBleGhhdXN0aW5nIG1lbW9yeSBhbmQKICAgY2F1c2luZyBEZW5pYWwgb2YgU2VydmljZS4KCiAg
IEEgcmVjZWl2ZXIgbm93IGJ1ZmZlcnMgYXQgbW9zdCAxMDI0IGRpc2pvaW50IHJhbmdlcyBvZiBv
dXQtb2Ytb3JkZXIKICAgZGF0YSBwZXIgc3RyZWFtLiAgQSBwZWVyIHRoYXQgZXhjZWVkcyB0aGUg
bGltaXQgaXMgdHJlYXRlZCBhcyB2aW9sYXRpbmcKICAgZmxvdyBjb250cm9sIGFuZCB0aGUgY29u
bmVjdGlvbiBpcyBjbG9zZWQgd2l0aCBgRkxPV19DT05UUk9MX0VSUk9SYC4KCiAgIFJlcG9ydGVk
IGJ5OiBEdWMgQW5oIEx1dSAoVW5pdmVyc2l0eSBvZiBNZWxib3VybmUpIGFuZCBKaXdvbyBLaW0g
KEFycGUpLgoKICAgKFtDVkUtMjAyNi04NDc4NV0pCiAgIDwhLS0gLS0+CgogICAqRHVjIEFuaCBM
dXUqCiAgIFNldmVyaXR5OiBMb3cKCiAgIElzc3VlIHN1bW1hcnk6IEEgREFORS1lbmFibGVkIFRM
UyBjbGllbnQgbWF5IGNyYXNoIGJ5IGRlcmVmZXJlbmNpbmcgYSBOVUxMCiAgIHBvaW50ZXIgd2hl
biBwcm9jZXNzaW5nIGFuIHVudXN1YWwgY29tYmluYXRpb24gb2YgY2VydGlmaWNhdGUgYW5kIFRM
U0EKICAgcmVjb3Jkcy4KCiAgIEltcGFjdCBzdW1tYXJ5OiBUaGUgaW1wYWN0IGlzIGxpbWl0ZWQg
dG8gYSBjbGllbnQgY3Jhc2ggKHBvdGVudGlhbCBEZW5pYWwKICAgb2YgU2VydmljZSkuCgogICBS
ZXBvcnRlZCBieTogU2FuamF5IFJhd2F0IGFuZCBNb2hhbW1lZCBBbHF1cmFpbmkgKEhVTUFJTiku
CgogICAoW0NWRS0yMDI2LTg0Nzg2XSkKICAgPCEtLSAtLT4KCiAgICpWaWt0b3IgRHVraG92bmkq
CiAgIFNldmVyaXR5OiBMb3cKCiAgIElzc3VlIHN1bW1hcnk6IGBCSU9fZGdyYW1fZGV0ZWN0X3Bl
ZXJfYWRkcigpYCByZXR1cm5zIHVuaW5pdGlhbGlzZWQgc3RhY2sKICAgZGF0YSBhcyBwYXJ0IG9m
IGFuIGFkZHJlc3MgZm9yIG5vbi1JUHY0IHNvY2tldHMsIHRoYXQgaXMgdGhlbiB1c2VkIGluIFFV
SUMKICAgYXV0b21hdGljIHBlZXIgZGV0ZWN0aW9uIGNvZGUgYXMgdGhlIGRlc3RpbmF0aW9uIGZv
ciBvdXRnb2luZyBwYWNrZXRzLgoKICAgSW1wYWN0IHN1bW1hcnk6IEFwcGxpY2F0aW9ucyB1c2lu
ZyBRVUlDJ3MgYXV0b21hdGVkIHBlZXIgZGV0ZWN0aW9uIG1lY2hhbmlzbQogICBtYXkgcmVjZWl2
ZSBhbiBpbnZhbGlkIGFkZHJlc3MsIGxlYWRpbmcgdG8gY29ubmVjdGlvbiBsb3NzIGFuZCBkaXNj
bG9zdXJlIG9mCiAgIHVuaW5pdGlhbGl6ZWQgc3RhY2sgZGF0YSB0byBhbiBhdHRhY2tlciBvYnNl
cnZpbmcgdGhlIG91dGdvaW5nIG5ldHdvcmsKICAgdHJhZmZpYy4KCiAgIFJlcG9ydGVkIGJ5OiBK
YWVodW4gTGVlLgoKICAgKFtDVkUtMjAyNi04ODgyMl0pCiAgIDwhLS0gLS0+CgogICAqTmVpbCBI
b3JtYW4qCiAgIFNldmVyaXR5OiBMb3cKCiAgIElzc3VlIHN1bW1hcnk6IFRoZSBBRVMtR0NNLVNJ
ViBpbXBsZW1lbnRhdGlvbiB0cmVhdHMgYSB6ZXJvLWxlbmd0aAogICBBZGRpdGlvbmFsIEF1dGhl
bnRpY2F0ZWQgRGF0YSAoQUFEKSB1cGRhdGUgYXMgYSByZXNldCBvZiBhbGwgdGhlIEFBRAogICBz
dXBwbGllZCBzbyBmYXIsIGluc3RlYWQgb2YgbGVhdmluZyB0aGUgQUFEIHVuY2hhbmdlZC4gQW4g
YXBwbGljYXRpb24gdGhhdAogICBzdXBwbGllcyBpdHMgQUFEIGluIHNldmVyYWwgZgoKW0NoYW5n
ZWxvZyB0cnVuY2F0ZWQgYXMgaXQgZXhjZWVkcyA1MDAwIGNoYXJhY3RlcnM7CnRoZSBmdWxsIGNo
YW5nZWxvZyBjYW4gYmUgZm91bmQgaW4gYW4gYXR0YWNobWVudCB0byB0aGUgQVVIIGVtYWlsXQot
LS0KIC4uLi9vcGVuc3NsLzAwMDEtQ29uZmlndXJlLWRvLW5vdC10d2Vhay1taXBzLWNmbGFncy5w
YXRjaCAgIHwgMiArLQogLi4uaWxkaW5mby1zdHJpcC1zeXNyb290LWFuZC1kZWJ1Zy1wcmVmaXgt
bWFwLWZyb20tY28ucGF0Y2ggfCA2ICsrKy0tLQogLi4uL29wZW5zc2wve29wZW5zc2xfNC4xLjAu
YmIgPT4gb3BlbnNzbF80LjEuMS5iYn0gICAgICAgICAgfCAyICstCiAzIGZpbGVzIGNoYW5nZWQs
IDUgaW5zZXJ0aW9ucygrKSwgNSBkZWxldGlvbnMoLSkKIHJlbmFtZSBtZXRhL3JlY2lwZXMtY29u
bmVjdGl2aXR5L29wZW5zc2wve29wZW5zc2xfNC4xLjAuYmIgPT4gb3BlbnNzbF80LjEuMS5iYn0g
KDk5JSkKCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtY29ubmVjdGl2aXR5L29wZW5zc2wvb3Bl
bnNzbC8wMDAxLUNvbmZpZ3VyZS1kby1ub3QtdHdlYWstbWlwcy1jZmxhZ3MucGF0Y2ggYi9tZXRh
L3JlY2lwZXMtY29ubmVjdGl2aXR5L29wZW5zc2wvb3BlbnNzbC8wMDAxLUNvbmZpZ3VyZS1kby1u
b3QtdHdlYWstbWlwcy1jZmxhZ3MucGF0Y2gKaW5kZXggMjk5MTA4MmE1Zi4uYjU2NTQ3ZTk1MSAx
MDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWNvbm5lY3Rpdml0eS9vcGVuc3NsL29wZW5zc2wvMDAw
MS1Db25maWd1cmUtZG8tbm90LXR3ZWFrLW1pcHMtY2ZsYWdzLnBhdGNoCisrKyBiL21ldGEvcmVj
aXBlcy1jb25uZWN0aXZpdHkvb3BlbnNzbC9vcGVuc3NsLzAwMDEtQ29uZmlndXJlLWRvLW5vdC10
d2Vhay1taXBzLWNmbGFncy5wYXRjaApAQCAtMSw0ICsxLDQgQEAKLUZyb20gODlkMjcwMmUwMGIw
ODI2ZmRlZDgyYjA2YTk4NjZlMGZlNzM4MDU0MCBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKK0Zy
b20gNGE5ZTViNDhlYjE1NGZmZWY2NjJjODA1MTEwYjYwYzc0NGJjNDZlZSBNb24gU2VwIDE3IDAw
OjAwOjAwIDIwMDEKIEZyb206IEFsZXhhbmRlciBLYW5hdmluIDxhbGV4QGxpbnV0cm9uaXguZGU+
CiBEYXRlOiBUdWUsIDMwIE1heSAyMDIzIDA5OjExOjI3IC0wNzAwCiBTdWJqZWN0OiBbUEFUQ0hd
IENvbmZpZ3VyZTogZG8gbm90IHR3ZWFrIG1pcHMgY2ZsYWdzCmRpZmYgLS1naXQgYS9tZXRhL3Jl
Y2lwZXMtY29ubmVjdGl2aXR5L29wZW5zc2wvb3BlbnNzbC8wMDAxLWJ1aWxkaW5mby1zdHJpcC1z
eXNyb290LWFuZC1kZWJ1Zy1wcmVmaXgtbWFwLWZyb20tY28ucGF0Y2ggYi9tZXRhL3JlY2lwZXMt
Y29ubmVjdGl2aXR5L29wZW5zc2wvb3BlbnNzbC8wMDAxLWJ1aWxkaW5mby1zdHJpcC1zeXNyb290
LWFuZC1kZWJ1Zy1wcmVmaXgtbWFwLWZyb20tY28ucGF0Y2gKaW5kZXggMDRmNDZhM2QzZS4uZjJh
MjU5ODc0ZiAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWNvbm5lY3Rpdml0eS9vcGVuc3NsL29w
ZW5zc2wvMDAwMS1idWlsZGluZm8tc3RyaXAtc3lzcm9vdC1hbmQtZGVidWctcHJlZml4LW1hcC1m
cm9tLWNvLnBhdGNoCisrKyBiL21ldGEvcmVjaXBlcy1jb25uZWN0aXZpdHkvb3BlbnNzbC9vcGVu
c3NsLzAwMDEtYnVpbGRpbmZvLXN0cmlwLXN5c3Jvb3QtYW5kLWRlYnVnLXByZWZpeC1tYXAtZnJv
bS1jby5wYXRjaApAQCAtMSw0ICsxLDQgQEAKLUZyb20gNGRmOTI0NjMyNTJmOGYwNjk1ZGIwMTQz
ZDNhMjY1NjZhMTczNmIyYyBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKK0Zyb20gNjI1ZjU4ZWJj
MmM4MWJlZTVmZDAxMTQ2MTU2ZjJlZTQ0Y2M3NGY3MiBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEK
IEZyb206ID0/VVRGLTg/cT9NYXJ0aW49MjBIdW5kZWI9QzM9QjhsbD89IDxtYXJ0aW5AZ2Vhbml4
LmNvbT4KIERhdGU6IFR1ZSwgNiBOb3YgMjAxOCAxNDo1MDo0NyArMDEwMAogU3ViamVjdDogW1BB
VENIXSBidWlsZGluZm86IHN0cmlwIHN5c3Jvb3QgYW5kIGRlYnVnLXByZWZpeC1tYXAgZnJvbSBj
b21waWxlcgpAQCAtMzQsMTAgKzM0LDEwIEBAIFNpZ25lZC1vZmYtYnk6IEtoZW0gUmFqIDxyYWou
a2hlbUBnbWFpbC5jb20+CiAgMiBmaWxlcyBjaGFuZ2VkLCAxNiBpbnNlcnRpb25zKCspLCAyIGRl
bGV0aW9ucygtKQogCiBkaWZmIC0tZ2l0IGEvQ29uZmlndXJhdGlvbnMvdW5peC1NYWtlZmlsZS50
bXBsIGIvQ29uZmlndXJhdGlvbnMvdW5peC1NYWtlZmlsZS50bXBsCi1pbmRleCBmOGE1YjE2Li44
MDc0MzlmIDEwMDY0NAoraW5kZXggZTEwZDQyNC4uOWQwOWViMCAxMDA2NDQKIC0tLSBhL0NvbmZp
Z3VyYXRpb25zL3VuaXgtTWFrZWZpbGUudG1wbAogKysrIGIvQ29uZmlndXJhdGlvbnMvdW5peC1N
YWtlZmlsZS50bXBsCi1AQCAtNTMyLDEzICs1MzIsMjcgQEAgQklOX0VYX0xJQlM9JChDTkZfRVhf
TElCUykgJChFWF9MSUJTKQorQEAgLTU2OCwxMyArNTY4LDI3IEBAIEJJTl9FWF9MSUJTPSQoQ05G
X0VYX0xJQlMpICQoRVhfTElCUykKICBDTU9DS0FfTElCUz17LSAkY29uZmlne2Ntb2NrYV9saWJz
fSAvLyAnJyAtfQogIERFVE9VUlNfTElCUz17LSAkY29uZmlne2RldG91cnNfbGlic30gLy8gJycg
LX0KICAKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1jb25uZWN0aXZpdHkvb3BlbnNzbC9vcGVu
c3NsXzQuMS4wLmJiIGIvbWV0YS9yZWNpcGVzLWNvbm5lY3Rpdml0eS9vcGVuc3NsL29wZW5zc2xf
NC4xLjEuYmIKc2ltaWxhcml0eSBpbmRleCA5OSUKcmVuYW1lIGZyb20gbWV0YS9yZWNpcGVzLWNv
bm5lY3Rpdml0eS9vcGVuc3NsL29wZW5zc2xfNC4xLjAuYmIKcmVuYW1lIHRvIG1ldGEvcmVjaXBl
cy1jb25uZWN0aXZpdHkvb3BlbnNzbC9vcGVuc3NsXzQuMS4xLmJiCmluZGV4IGE3YTRiZWM4NzQu
LjgwMjNkZGI1NDkgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1jb25uZWN0aXZpdHkvb3BlbnNz
bC9vcGVuc3NsXzQuMS4wLmJiCisrKyBiL21ldGEvcmVjaXBlcy1jb25uZWN0aXZpdHkvb3BlbnNz
bC9vcGVuc3NsXzQuMS4xLmJiCkBAIC0xNyw3ICsxNyw3IEBAIFNSQ19VUkk6YXBwZW5kOmNsYXNz
LW5hdGl2ZXNkayA9ICIgXAogICAgICAgICAgICBmaWxlOi8vZW52aXJvbm1lbnQuZC1vcGVuc3Ns
LnNoIFwKICAgICAgICAgICAgIgogCi1TUkNfVVJJW3NoYTI1NnN1bV0gPSAiNTBjMTdiYWY1NGNi
MDA4ZjZjZTQyZDUwZGViNGIyODA1MGExYWFkNzExNjM2Y2FiZDRiMjQxYzdlOTBjYzJmZCIKK1NS
Q19VUklbc2hhMjU2c3VtXSA9ICJjYjZhMTA4MGVkZDJmNzFmZDBjZjc4NWQ1N2RmNDc5ZmU2Nzk5
OGFhMTY2MTUxZjQwN2NiNTBlNTBkYjhmYzYyIgogCiBpbmhlcml0IGxpYl9wYWNrYWdlIG11bHRp
bGliX2hlYWRlciBwdGVzdCBwZXJsbmF0aXZlIG1hbnBhZ2VzCiAKLS0gCjIuNDcuMQoK

--===============7404195109922635234==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/openssl: PKGV changed from 4.1.0 [default] to 4.1.1 [default]
packages/x86-64-v3-poky-linux/openssl: SRC_URI changed from "http://www.openssl.org/source/openssl-4.1.0.tar.gz file://run-ptest file://0001-buildinfo-strip-sysroot-and-debug-prefix-map-from-co.patch file://0001-Configure-do-not-tweak-mips-cflags.patch" to "http://www.openssl.org/source/openssl-4.1.1.tar.gz file://run-ptest file://0001-buildinfo-strip-sysroot-and-debug-prefix-map-from-co.patch file://0001-Configure-do-not-tweak-mips-cflags.patch"
packages/x86-64-v3-poky-linux/openssl: PV changed from "4.1.0" to "4.1.1"
packages/x86-64-v3-poky-linux/openssl/libcrypto: PKGSIZE changed from 6498088 to 6502184 (+0%)
packages/x86-64-v3-poky-linux/openssl/libcrypto: PV changed from "4.1.0" to "4.1.1"
packages/x86-64-v3-poky-linux/openssl/libcrypto: PKGV changed from 4.1.0 [default] to 4.1.1 [default]
packages/x86-64-v3-poky-linux/openssl/libssl: PKGSIZE changed from 1261560 to 1269752 (+1%)
packages/x86-64-v3-poky-linux/openssl/libssl: PV changed from "4.1.0" to "4.1.1"
packages/x86-64-v3-poky-linux/openssl/libssl: PKGV changed from 4.1.0 [default] to 4.1.1 [default]
packages/x86-64-v3-poky-linux/openssl/openssl-bin: PV changed from "4.1.0" to "4.1.1"
packages/x86-64-v3-poky-linux/openssl/openssl-bin: PKGV changed from 4.1.0 [default] to 4.1.1 [default]
packages/x86-64-v3-poky-linux/openssl/openssl-conf: PV changed from "4.1.0" to "4.1.1"
packages/x86-64-v3-poky-linux/openssl/openssl-conf: PKGV changed from 4.1.0 [default] to 4.1.1 [default]
packages/x86-64-v3-poky-linux/openssl/openssl-dbg: PKGSIZE changed from 23516160 to 23552656 (+0%)
packages/x86-64-v3-poky-linux/openssl/openssl-dbg: PV changed from "4.1.0" to "4.1.1"
packages/x86-64-v3-poky-linux/openssl/openssl-dbg: PKGV changed from 4.1.0 [default] to 4.1.1 [default]
packages/x86-64-v3-poky-linux/openssl/openssl-dev: PKGSIZE changed from 2172765 to 2172766 (+0%)
packages/x86-64-v3-poky-linux/openssl/openssl-dev: PV changed from "4.1.0" to "4.1.1"
packages/x86-64-v3-poky-linux/openssl/openssl-dev: PKGV changed from 4.1.0 [default] to 4.1.1 [default]
packages/x86-64-v3-poky-linux/openssl/openssl-doc: PV changed from "4.1.0" to "4.1.1"
packages/x86-64-v3-poky-linux/openssl/openssl-doc: PKGV changed from 4.1.0 [default] to 4.1.1 [default]
packages/x86-64-v3-poky-linux/openssl/openssl-locale: PV changed from "4.1.0" to "4.1.1"
packages/x86-64-v3-poky-linux/openssl/openssl-locale: PKGV changed from 4.1.0 [default] to 4.1.1 [default]
packages/x86-64-v3-poky-linux/openssl/openssl-misc: PV changed from "4.1.0" to "4.1.1"
packages/x86-64-v3-poky-linux/openssl/openssl-misc: PKGV changed from 4.1.0 [default] to 4.1.1 [default]
packages/x86-64-v3-poky-linux/openssl/openssl-ossl-module-fips: PV changed from "4.1.0" to "4.1.1"
packages/x86-64-v3-poky-linux/openssl/openssl-ossl-module-fips: PKGV changed from 4.1.0 [default] to 4.1.1 [default]
packages/x86-64-v3-poky-linux/openssl/openssl-ossl-module-legacy: PV changed from "4.1.0" to "4.1.1"
packages/x86-64-v3-poky-linux/openssl/openssl-ossl-module-legacy: PKGV changed from 4.1.0 [default] to 4.1.1 [default]
packages/x86-64-v3-poky-linux/openssl/openssl-ptest: FILELIST: removed "/usr/lib/openssl/ptest/test/recipes/95-test_external_krb5_data/patches/0001-constify-X509_EXTENSION-return-values.patch /usr/lib/openssl/ptest/test/recipes/95-test_external_krb5_data/patches/0001-Fix-X509_NAME-const-issues-in-krb.patch /usr/lib/openssl/ptest/test/recipes/95-test_external_krb5_data/patches/0001-Cons-return-value-from-X509_STORE_CTX_get_current_ce.patch /usr/lib/openssl/ptest/test/recipes/95-test_external_krb5_data/patches/0001-Use-Accessors-for-ASN1_STRING-values-from-OpenSSL.patch", added "/usr/lib/openssl/ptest/test/recipes/02-test_safe_math.t /usr/lib/openssl/ptest/test/recipes/94-test_cmake_config_data/CMakeLists.txt /usr/lib/openssl/ptest/test/safe_math_test_no_builtin /usr/lib/openssl/ptest/test/certs/ext-subjectDirectoryAttributes-integer.pem /usr/lib/openssl/ptest/test/recipes/94-test_cmake_config.t /usr/lib/openssl/ptest/test/recipes/95-test_external_krb5_data/patches/0001-constify-k5tls-
 openssl-plugin.patch /usr/lib/openssl/ptest/test/recipes/94-test_cmake_config_data/dummy.c"
packages/x86-64-v3-poky-linux/openssl/openssl-ptest: PKGSIZE changed from 720827354 to 722037230 (+0%)
packages/x86-64-v3-poky-linux/openssl/openssl-ptest: PV changed from "4.1.0" to "4.1.1"
packages/x86-64-v3-poky-linux/openssl/openssl-ptest: PKGV changed from 4.1.0 [default] to 4.1.1 [default]
packages/x86-64-v3-poky-linux/openssl/openssl-src: FILELIST: directory renamed /usr/src/debug/openssl/4.1.0/ssl/rio -> /usr/src/debug/openssl/4.1.1/ssl/rio, directory renamed /usr/src/debug/openssl/4.1.0/crypto/property -> /usr/src/debug/openssl/4.1.1/crypto/property, directory renamed /usr/src/debug/openssl/4.1.0/crypto/encode_decode -> /usr/src/debug/openssl/4.1.1/crypto/encode_decode, directory renamed /usr/src/debug/openssl/4.1.0/crypto/cmp -> /usr/src/debug/openssl/4.1.1/crypto/cmp, directory renamed /usr/src/debug/openssl/4.1.0/crypto/cms -> /usr/src/debug/openssl/4.1.1/crypto/cms, directory renamed /usr/src/debug/openssl/4.1.0/crypto/dso -> /usr/src/debug/openssl/4.1.1/crypto/dso, directory renamed /usr/src/debug/openssl/4.1.0/crypto/ui -> /usr/src/debug/openssl/4.1.1/crypto/ui, directory renamed /usr/src/debug/openssl/4.1.0/providers/implementations/digests -> /usr/src/debug/openssl/4.1.1/providers/implementations/digests, directory renamed /usr/src/debug/openssl/4.1.0/crypto
 /dsa -> /usr/src/debug/openssl/4.1.1/crypto/dsa, directory renamed /usr/src/debug/openssl/4.1.0/providers/implementations/include/prov -> /usr/src/debug/openssl/4.1.1/providers/implementations/include/prov, directory renamed /usr/src/debug/openssl/4.1.0/ssl/statem -> /usr/src/debug/openssl/4.1.1/ssl/statem, directory renamed /usr/src/debug/openssl/4.1.0/crypto/ec/curve448/arch_64 -> /usr/src/debug/openssl/4.1.1/crypto/ec/curve448/arch_64, directory renamed /usr/src/debug/openssl/4.1.0/crypto/ec -> /usr/src/debug/openssl/4.1.1/crypto/ec, directory renamed /usr/src/debug/openssl/4.1.0/providers/implementations/kdfs -> /usr/src/debug/openssl/4.1.1/providers/implementations/kdfs, directory renamed /usr/src/debug/openssl/4.1.0/crypto/ml_dsa -> /usr/src/debug/openssl/4.1.1/crypto/ml_dsa, directory renamed /usr/src/debug/openssl/4.1.0/crypto/bn/asm -> /usr/src/debug/openssl/4.1.1/crypto/bn/asm, directory renamed /usr/src/debug/openssl/4.1.0/crypto/camellia -> /usr/src/debug/openssl/4.1.1/c
 rypto/camellia, directory renamed /usr/src/debug/openssl/4.1.0/crypto/hmac -> /usr/src/debug/openssl/4.1.1/crypto/hmac, directory renamed /usr/src/debug/openssl/4.1.0/crypto/thread -> /usr/src/debug/openssl/4.1.1/crypto/thread, directory renamed /usr/src/debug/openssl/4.1.0/ssl -> /usr/src/debug/openssl/4.1.1/ssl, directory renamed /usr/src/debug/openssl/4.1.0/providers/implementations/exchange -> /usr/src/debug/openssl/4.1.1/providers/implementations/exchange, directory renamed /usr/src/debug/openssl/4.1.0/crypto/bio -> /usr/src/debug/openssl/4.1.1/crypto/bio, directory renamed /usr/src/debug/openssl/4.1.0/crypto/sha -> /usr/src/debug/openssl/4.1.1/crypto/sha, directory renamed /usr/src/debug/openssl/4.1.0/crypto/bf -> /usr/src/debug/openssl/4.1.1/crypto/bf, directory renamed /usr/src/debug/openssl/4.1.0/crypto/chacha -> /usr/src/debug/openssl/4.1.1/crypto/chacha, directory renamed /usr/src/debug/openssl/4.1.0/crypto/bn -> /usr/src/debug/openssl/4.1.1/crypto/bn, directory renamed /
 usr/src/debug/openssl/4.1.0/providers/implementations/rands -> /usr/src/debug/openssl/4.1.1/providers/implementations/rands, directory renamed /usr/src/debug/openssl/4.1.0/crypto/pem -> /usr/src/debug/openssl/4.1.1/crypto/pem, directory renamed /usr/src/debug/openssl/4.1.0/crypto/ffc -> /usr/src/debug/openssl/4.1.1/crypto/ffc, directory renamed /usr/src/debug/openssl/4.1.0/crypto/x509 -> /usr/src/debug/openssl/4.1.1/crypto/x509, directory renamed /usr/src/debug/openssl/4.1.0/crypto/cast -> /usr/src/debug/openssl/4.1.1/crypto/cast, directory renamed /usr/src/debug/openssl/4.1.0/ssl/record/methods -> /usr/src/debug/openssl/4.1.1/ssl/record/methods, directory renamed /usr/src/debug/openssl/4.1.0/crypto/async/arch -> /usr/src/debug/openssl/4.1.1/crypto/async/arch, directory renamed /usr/src/debug/openssl/4.1.0/crypto/siphash -> /usr/src/debug/openssl/4.1.1/crypto/siphash, directory renamed /usr/src/debug/openssl/4.1.0/crypto/md4 -> /usr/src/debug/openssl/4.1.1/crypto/md4, directory rena
 med /usr/src/debug/openssl/4.1.0/crypto/md5 -> /usr/src/debug/openssl/4.1.1/crypto/md5, directory renamed /usr/src/debug/openssl/4.1.0/crypto/ct -> /usr/src/debug/openssl/4.1.1/crypto/ct, directory renamed /usr/src/debug/openssl/4.1.0/crypto/des -> /usr/src/debug/openssl/4.1.1/crypto/des, directory renamed /usr/src/debug/openssl/4.1.0/crypto/ec/curve448 -> /usr/src/debug/openssl/4.1.1/crypto/ec/curve448, directory renamed /usr/src/debug/openssl/4.1.0/crypto/whrlpool -> /usr/src/debug/openssl/4.1.1/crypto/whrlpool, directory renamed /usr/src/debug/openssl/4.1.0/providers -> /usr/src/debug/openssl/4.1.1/providers, directory renamed /usr/src/debug/openssl/4.1.0/providers/common/include/prov -> /usr/src/debug/openssl/4.1.1/providers/common/include/prov, directory renamed /usr/src/debug/openssl/4.1.0/crypto/comp -> /usr/src/debug/openssl/4.1.1/crypto/comp, directory renamed /usr/src/debug/openssl/4.1.0/crypto/evp -> /usr/src/debug/openssl/4.1.1/crypto/evp, directory renamed /usr/src/debu
 g/openssl/4.1.0/crypto/seed -> /usr/src/debug/openssl/4.1.1/crypto/seed, directory renamed /usr/src/debug/openssl/4.1.0/ssl/quic -> /usr/src/debug/openssl/4.1.1/ssl/quic, directory renamed /usr/src/debug/openssl/4.1.0/crypto/thread/arch -> /usr/src/debug/openssl/4.1.1/crypto/thread/arch, directory renamed /usr/src/debug/openssl/4.1.0/providers/implementations/rands/seeding -> /usr/src/debug/openssl/4.1.1/providers/implementations/rands/seeding, directory renamed /usr/src/debug/openssl/4.1.0/providers/implementations/storemgmt -> /usr/src/debug/openssl/4.1.1/providers/implementations/storemgmt, directory renamed /usr/src/debug/openssl/4.1.0/include/internal -> /usr/src/debug/openssl/4.1.1/include/internal, directory renamed /usr/src/debug/openssl/4.1.0/crypto/objects -> /usr/src/debug/openssl/4.1.1/crypto/objects, directory renamed /usr/src/debug/openssl/4.1.0/crypto/hashtable -> /usr/src/debug/openssl/4.1.1/crypto/hashtable, directory renamed /usr/src/debug/openssl/4.1.0/providers/i
 mplementations/asymciphers -> /usr/src/debug/openssl/4.1.1/providers/implementations/asymciphers, directory renamed /usr/src/debug/openssl/4.1.0/crypto/http -> /usr/src/debug/openssl/4.1.1/crypto/http, directory renamed /usr/src/debug/openssl/4.1.0/providers/implementations/encode_decode -> /usr/src/debug/openssl/4.1.1/providers/implementations/encode_decode, directory renamed /usr/src/debug/openssl/4.1.0/crypto/txt_db -> /usr/src/debug/openssl/4.1.1/crypto/txt_db, directory renamed /usr/src/debug/openssl/4.1.0/providers/implementations/ciphers -> /usr/src/debug/openssl/4.1.1/providers/implementations/ciphers, directory renamed /usr/src/debug/openssl/4.1.0/crypto/conf -> /usr/src/debug/openssl/4.1.1/crypto/conf, directory renamed /usr/src/debug/openssl/4.1.0/providers/common/der -> /usr/src/debug/openssl/4.1.1/providers/common/der, directory renamed /usr/src/debug/openssl/4.1.0/crypto/aes -> /usr/src/debug/openssl/4.1.1/crypto/aes, directory renamed /usr/src/debug/openssl/4.1.0/cryp
 to/cmac -> /usr/src/debug/openssl/4.1.1/crypto/cmac, directory renamed /usr/src/debug/openssl/4.1.0/crypto/srp -> /usr/src/debug/openssl/4.1.1/crypto/srp, directory renamed /usr/src/debug/openssl/4.1.0/crypto/mdc2 -> /usr/src/debug/openssl/4.1.1/crypto/mdc2, directory renamed /usr/src/debug/openssl/4.1.0/crypto/pkcs12 -> /usr/src/debug/openssl/4.1.1/crypto/pkcs12, directory renamed /usr/src/debug/openssl/4.1.0/crypto/pkcs7 -> /usr/src/debug/openssl/4.1.1/crypto/pkcs7, directory renamed /usr/src/debug/openssl/4.1.0/crypto/rand -> /usr/src/debug/openssl/4.1.1/crypto/rand, directory renamed /usr/src/debug/openssl/4.1.0/crypto/crmf -> /usr/src/debug/openssl/4.1.1/crypto/crmf, directory renamed /usr/src/debug/openssl/4.1.0/crypto/asn1 -> /usr/src/debug/openssl/4.1.1/crypto/asn1, directory renamed /usr/src/debug/openssl/4.1.0/crypto/sm4 -> /usr/src/debug/openssl/4.1.1/crypto/sm4, directory renamed /usr/src/debug/openssl/4.1.0/crypto/sm3 -> /usr/src/debug/openssl/4.1.1/crypto/sm3, director
 y renamed /usr/src/debug/openssl/4.1.0/crypto/sm2 -> /usr/src/debug/openssl/4.1.1/crypto/sm2, directory renamed /usr/src/debug/openssl/4.1.0/crypto/buffer -> /usr/src/debug/openssl/4.1.1/crypto/buffer, directory renamed /usr/src/debug/openssl/4.1.0/crypto -> /usr/src/debug/openssl/4.1.1/crypto, directory renamed /usr/src/debug/openssl/4.1.0/providers/implementations/keymgmt -> /usr/src/debug/openssl/4.1.1/providers/implementations/keymgmt, directory renamed /usr/src/debug/openssl/4.1.0/apps -> /usr/src/debug/openssl/4.1.1/apps, directory renamed /usr/src/debug/openssl/4.1.0/crypto/rbtree -> /usr/src/debug/openssl/4.1.1/crypto/rbtree, directory renamed /usr/src/debug/openssl/4.1.0/crypto/ocsp -> /usr/src/debug/openssl/4.1.1/crypto/ocsp, directory renamed /usr/src/debug/openssl/4.1.0/crypto/ml_kem -> /usr/src/debug/openssl/4.1.1/crypto/ml_kem, directory renamed /usr/src/debug/openssl/4.1.0/crypto/store -> /usr/src/debug/openssl/4.1.1/crypto/store, directory renamed /usr/src/debug/open
 ssl/4.1.0/crypto/async -> /usr/src/debug/openssl/4.1.1/crypto/async, directory renamed /usr/src/debug/openssl/4.1.0/include/crypto -> /usr/src/debug/openssl/4.1.1/include/crypto, directory renamed /usr/src/debug/openssl/4.1.0/crypto/stack -> /usr/src/debug/openssl/4.1.1/crypto/stack, directory renamed /usr/src/debug/openssl/4.1.0/crypto/lhash -> /usr/src/debug/openssl/4.1.1/crypto/lhash, directory renamed /usr/src/debug/openssl/4.1.0/providers/implementations/kem -> /usr/src/debug/openssl/4.1.1/providers/implementations/kem, directory renamed /usr/src/debug/openssl/4.1.0/crypto/idea -> /usr/src/debug/openssl/4.1.1/crypto/idea, directory renamed /usr/src/debug/openssl/4.1.0/crypto/modes -> /usr/src/debug/openssl/4.1.1/crypto/modes, directory renamed /usr/src/debug/openssl/4.1.0/crypto/rsa -> /usr/src/debug/openssl/4.1.1/crypto/rsa, directory renamed /usr/src/debug/openssl/4.1.0/apps/lib -> /usr/src/debug/openssl/4.1.1/apps/lib, directory renamed /usr/src/debug/openssl/4.1.0/include/o
 penssl -> /usr/src/debug/openssl/4.1.1/include/openssl, directory renamed /usr/src/debug/openssl/4.1.0/crypto/ess -> /usr/src/debug/openssl/4.1.1/crypto/ess, directory renamed /usr/src/debug/openssl/4.1.0/providers/common -> /usr/src/debug/openssl/4.1.1/providers/common, directory renamed /usr/src/debug/openssl/4.1.0/crypto/rc2 -> /usr/src/debug/openssl/4.1.1/crypto/rc2, directory renamed /usr/src/debug/openssl/4.1.0/providers/implementations/skeymgmt -> /usr/src/debug/openssl/4.1.1/providers/implementations/skeymgmt, directory renamed /usr/src/debug/openssl/4.1.0/ssl/record -> /usr/src/debug/openssl/4.1.1/ssl/record, directory renamed /usr/src/debug/openssl/4.1.0/crypto/rc4 -> /usr/src/debug/openssl/4.1.1/crypto/rc4, directory renamed /usr/src/debug/openssl/4.1.0/crypto/ripemd -> /usr/src/debug/openssl/4.1.1/crypto/ripemd, directory renamed /usr/src/debug/openssl/4.1.0/crypto/ts -> /usr/src/debug/openssl/4.1.1/crypto/ts, directory renamed /usr/src/debug/openssl/4.1.0/crypto/kdf -> 
 /usr/src/debug/openssl/4.1.1/crypto/kdf, directory renamed /usr/src/debug/openssl/4.1.0/crypto/err -> /usr/src/debug/openssl/4.1.1/crypto/err, directory renamed /usr/src/debug/openssl/4.1.0/crypto/poly1305 -> /usr/src/debug/openssl/4.1.1/crypto/poly1305, directory renamed /usr/src/debug/openssl/4.1.0/crypto/hpke -> /usr/src/debug/openssl/4.1.1/crypto/hpke, directory renamed /usr/src/debug/openssl/4.1.0/ssl/ech -> /usr/src/debug/openssl/4.1.1/ssl/ech, directory renamed /usr/src/debug/openssl/4.1.0/crypto/dh -> /usr/src/debug/openssl/4.1.1/crypto/dh, directory renamed /usr/src/debug/openssl/4.1.0/crypto/ec/curve448/arch_32 -> /usr/src/debug/openssl/4.1.1/crypto/ec/curve448/arch_32, directory renamed /usr/src/debug/openssl/4.1.0/providers/implementations/signature -> /usr/src/debug/openssl/4.1.1/providers/implementations/signature, directory renamed /usr/src/debug/openssl/4.1.0/crypto/aria -> /usr/src/debug/openssl/4.1.1/crypto/aria, directory renamed /usr/src/debug/openssl/4.1.0/crypt
 o/slh_dsa -> /usr/src/debug/openssl/4.1.1/crypto/slh_dsa, directory renamed /usr/src/debug/openssl/4.1.0/providers/implementations/macs -> /usr/src/debug/openssl/4.1.1/providers/implementations/macs, removed "/usr/src/debug/openssl/4.1.0/apps/include/app_params.h /usr/src/debug/openssl/4.1.0/apps/include/apps_ui.h /usr/src/debug/openssl/4.1.0/apps/include/cmp_mock_srv.h /usr/src/debug/openssl/4.1.0/apps/include/http_server.h /usr/src/debug/openssl/4.1.0/apps/include/apps.h /usr/src/debug/openssl/4.1.0/apps/include/function.h /usr/src/debug/openssl/4.1.0/apps/include/configuration.h /usr/src/debug/openssl/4.1.0/apps/include/opt.h /usr/src/debug/openssl/4.1.0/apps/include/fmt.h /usr/src/debug/openssl/4.1.0/apps/include/ec_common.h /usr/src/debug/openssl/4.1.0/apps/include/names.h /usr/src/debug/openssl/4.1.0/apps/include/app_libctx.h /usr/src/debug/openssl/4.1.0/apps/include/log.h /usr/src/debug/openssl/4.1.0/apps/include/s_apps.h", added "/usr/src/debug/openssl/4.1.1/apps/include/ec_
 common.h /usr/src/debug/openssl/4.1.1/apps/include/app_params.h /usr/src/debug/openssl/4.1.1/apps/include/apps_ui.h /usr/src/debug/openssl/4.1.1/apps/include/cmp_mock_srv.h /usr/src/debug/openssl/4.1.1/apps/include/http_server.h /usr/src/debug/openssl/4.1.1/apps/include/apps.h /usr/src/debug/openssl/4.1.1/apps/include/function.h /usr/src/debug/openssl/4.1.1/apps/include/opt.h /usr/src/debug/openssl/4.1.1/apps/include/fmt.h /usr/src/debug/openssl/4.1.1/apps/include/app_conf.h /usr/src/debug/openssl/4.1.1/apps/include/names.h /usr/src/debug/openssl/4.1.1/apps/include/app_libctx.h /usr/src/debug/openssl/4.1.1/apps/include/log.h /usr/src/debug/openssl/4.1.1/apps/include/s_apps.h"
packages/x86-64-v3-poky-linux/openssl/openssl-src: PKGSIZE changed from 28053766 to 28130917 (+0%)
packages/x86-64-v3-poky-linux/openssl/openssl-src: PV changed from "4.1.0" to "4.1.1"
packages/x86-64-v3-poky-linux/openssl/openssl-src: PKGV changed from 4.1.0 [default] to 4.1.1 [default]
packages/x86-64-v3-poky-linux/openssl/openssl-staticdev: PKGSIZE changed from 40701782 to 40773882 (+0%)
packages/x86-64-v3-poky-linux/openssl/openssl-staticdev: PV changed from "4.1.0" to "4.1.1"
packages/x86-64-v3-poky-linux/openssl/openssl-staticdev: PKGV changed from 4.1.0 [default] to 4.1.1 [default]
packages/x86-64-v3-poky-linux/openssl/openssl: PV changed from "4.1.0" to "4.1.1"
packages/x86-64-v3-poky-linux/openssl/openssl: PKGV changed from 4.1.0 [default] to 4.1.1 [default]

--===============7404195109922635234==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/openssl/openssl-ptest: FILELIST: removed "/usr/lib/openssl/ptest/test/recipes/95-test_external_krb5_data/patches/0001-constify-X509_EXTENSION-return-values.patch /usr/lib/openssl/ptest/test/recipes/95-test_external_krb5_data/patches/0001-Use-Accessors-for-ASN1_STRING-values-from-OpenSSL.patch /usr/lib/openssl/ptest/test/recipes/95-test_external_krb5_data/patches/0001-Fix-X509_NAME-const-issues-in-krb.patch /usr/lib/openssl/ptest/test/recipes/95-test_external_krb5_data/patches/0001-Cons-return-value-from-X509_STORE_CTX_get_current_ce.patch", added "/usr/lib/openssl/ptest/test/recipes/94-test_cmake_config.t /usr/lib/openssl/ptest/test/safe_math_test_no_builtin /usr/lib/openssl/ptest/test/recipes/02-test_safe_math.t /usr/lib/openssl/ptest/test/certs/ext-subjectDirectoryAttributes-integer.pem /usr/lib/openssl/ptest/test/recipes/94-test_cmake_config_data/CMakeLists.txt /usr/lib/openssl/ptest/test/recipes/94-test_cmake_config_data/dummy.c /usr/lib/openssl/ptes
 t/test/recipes/95-test_external_krb5_data/patches/0001-constify-k5tls-openssl-plugin.patch"

--===============7404195109922635234==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="openssl-changelog.txt"

IyMjIENoYW5nZXMgYmV0d2VlbiA0LjEuMCBhbmQgNC4xLjEgWzEgRGVjIDIwMjZdCiAgIFNldmVy
aXR5OiBNb2RlcmF0ZQoKICAgSXNzdWUgc3VtbWFyeTogQSBUTFMgY2xpZW50IHVzaW5nIEVuY3J5
cHRlZCBDbGllbnQgSGVsbG8gKEVDSCkgY2FuIGJlIG1hZGUKICAgdG8gYWNjZXB0IGEgY2VydGlm
aWNhdGUgZm9yIGEgZG9tYWluIGNob3NlbiBieSBhbiBhdHRhY2tlciBhcyB2YWxpZAogICBmb3Ig
dGhlIHNlcnZlciBuYW1lIHRoZSBhcHBsaWNhdGlvbiByZXF1ZXN0ZWQuCgogICBJbXBhY3Qgc3Vt
bWFyeTogQW4gYXR0YWNrZXIgd2hvIGNhbiBmb3JnZSBETlMgcmVzcG9uc2VzIHRvIGEgY2xpZW50
IGNhbgogICBpbXBlcnNvbmF0ZSBhbnkgc2VydmVyIHRoZSBjbGllbnQgY29ubmVjdHMgdG8gdXNp
bmcgRUNILiAgVGhlIGNsaWVudAogICB0aGVuIHNlbmRzIGl0cyBhcHBsaWNhdGlvbiBkYXRhIHRv
IHRoZSBhdHRhY2tlciBhbmQgYWNjZXB0cyB0aGUgYXR0YWNrZXIncwogICByZXNwb25zZXMgYXMg
Y29taW5nIGZyb20gdGhlIHJlcXVlc3RlZCBzZXJ2ZXIuCgogICBSZXBvcnRlZCBieTogQW50aHJv
cGljJ3MgT1NTIFNjYW5uZXIgKGZpbmRpbmcgQU5ULTIwMjYtQkc2TkpPNFUpLAogICBMYXVyZW50
IEdhZmZpZSAoc2Vjb3Jpem9uLmNvbSksIElnb3IgTW9yZ2Vuc3Rlcm5pIGFuZCBLaGFsZWQgU3Vs
aW1hbiAoQWlzbGUKICAgUmVzZWFyY2gpLCBTYWJpdGggU2FoZWIuCgogICAoW0NWRS0yMDI2LTEy
MDY2NV0pCiAgICpTYWJpdGggU2FoZWIqCiAgIFNldmVyaXR5OiBNb2RlcmF0ZQoKICAgSXNzdWUg
c3VtbWFyeTogQW4gYXBwbGljYXRpb24gdGhhdCBwYXJzZXMgYSBtYWxpY2lvdXNseSBjcmFmdGVk
IERFUiBDUkwsCiAgIGNlcnRpZmljYXRlIG9yIENTUiBmcm9tIGEgYnVmZmVyIGxhcmdlciB0aGFu
IDQgR2lCIG1heSB0cmlnZ2VyIGEgaGVhcCBidWZmZXIKICAgb3ZlcmZsb3cgd2hlbiBPcGVuU1NM
IHJlLWVuY29kZXMgdGhlIGl0ZW0ncyBjYWNoZWQgZW5jb2RpbmcuCgogICBJbXBhY3Qgc3VtbWFy
eTogQW4gYXR0YWNrZXIgd2hvIHN1cHBsaWVzIGEgY3JhZnRlZCBDUkwsIGNlcnRpZmljYXRlIG9y
IENTUgogICB0byBhbiBhcHBsaWNhdGlvbiB0aGF0IHBhcnNlcyB1bnRydXN0ZWQgREVSIGZyb20g
YSBidWZmZXIgbGFyZ2VyIHRoYW4gNCBHaUIKICAgY2F1c2VzIGEgaGVhcCBvdXQtb2YtYm91bmRz
IHdyaXRlIG9mIGF0dGFja2VyLWNvbnRyb2xsZWQgZGF0YSwgY3Jhc2hpbmcKICAgdGhlIHByb2Nl
c3MsIHJlc3VsdGluZyBpbiBEZW5pYWwgb2YgU2VydmljZS4KCiAgIFJlcG9ydGVkIGJ5OiBCaGFi
YW5pIFNhbmthciBEYXMuCiAgIChbQ1ZFLTIwMjYtMTIwNjY3XSkKICAgKk5pa29sYSBQYWprb3Zz
a8O9IGFuZCBCaGFiYW5pIFNhbmthciBEYXMqCiAgIFNldmVyaXR5OiBNb2RlcmF0ZQoKICAgSXNz
dWUgc3VtbWFyeTogQSBwZWVyIHRoYXQgY2FuIG1ha2UgYW4gT3BlblNTTCBUTFMgb3IgRFRMUyBz
ZXJ2ZXIgcHJvY2VzcwogICByZXBlYXRlZCBgQ2xpZW50SGVsbG9gcyBvbiB0aGUgc2FtZSBjb25u
ZWN0aW9uLCBjYXVzZXMgdGhlIHNlcnZlciB0byBhcHBlbmQKICAgZXZlcnkgbWVzc2FnZSB0byBh
IHBlci1jb25uZWN0aW9uIGJ1ZmZlciB3aXRob3V0IGFueSBsaW1pdC4gIFRoaXMgaGFwcGVucwog
ICBldmVuIGlmIHRoZSBzZXJ2ZXIgZG9lcyBub3QgdXNlIEVDSCAoRW5jcnlwdGVkIENsaWVudCBI
ZWxsbykgc3VwcG9ydC4KCiAgIEltcGFjdCBzdW1tYXJ5OiBBbiB1bmF1dGhlbnRpY2F0ZWQgcGVl
ciBjYW4gZXhoYXVzdCBhIHNlcnZlcidzIG1lbW9yeQogICBieSBzZW5kaW5nIGBDbGllbnRIZWxs
b2BzIHRoYXQgdGhlIHNlcnZlciByZXRhaW5zLCBjYXVzaW5nIERlbmlhbCBvZiBTZXJ2aWNlLgog
ICBTZXJ2ZXJzIGluIHRoZWlyIGRlZmF1bHQgY29uZmlndXJhdGlvbiBhcmUgYWZmZWN0ZWQsIGlu
Y2x1ZGluZyBUTFMtMS4yLW9ubHkKICAgc2VydmVycy4gIFRoZSBhdHRhY2tlciBtdXN0IHNlbmQg
YXMgbXVjaCBkYXRhIGFzIGlzIHJldGFpbmVkLCBhbmQgdGhlIG1lbW9yeQogICBpcyByZWxlYXNl
ZCB3aGVuIHRoZSBjb25uZWN0aW9uIGlzIGZyZWVkLgoKICAgUmVwb3J0ZWQtYnk6IEFudGhyb3Bp
YydzIE9TUyBTY2FubmVyIChmaW5kaW5nIEFOVC0yMDI2LThJVVBWOFNCKSwKICAgQXJlZyBHYXNw
YXJ5YW4uCgogICAoW0NWRS0yMDI2LTEyMzc4MF0pCiAgICpNYXR0IENhc3dlbGwqCiAgIFNldmVy
aXR5OiBMb3cKCiAgIElzc3VlIHN1bW1hcnk6IEEgc2VydmVyIGNvbmZpZ3VyZWQgd2l0aCB0aGUg
U3VpdGUgQiBjZXJ0aWZpY2F0ZSBmbGFnIHRocm91Z2gKICAgYFNTTF9DVFhfc2V0X2NlcnRfZmxh
Z3MoKWAgYW5kIHdpdGggVExTIDEuMyBlbmFibGVkIG1heSByZWFkIHBhc3QgdGhlIGVuZCBvZgog
ICBhIGZpeGVkIGdyb3VwIGxpc3Qgd2hlbiBpdCBwcm9jZXNzZXMgYSBgQ2xpZW50SGVsbG9gIHdo
b3NlIGBzdXBwb3J0ZWRfZ3JvdXBzYAogICBhbmQgYGtleV9zaGFyZWAgY29udGFpbiBubyBTdWl0
ZSBCIGdyb3VwLgoKICAgSW1wYWN0IHN1bW1hcnk6IEEgcmVtb3RlIGNsaWVudCBjYW4gc2VuZCBh
IGBDbGllbnRIZWxsb2AgdGhhdCBtYWtlcwogICB0aGUgc2VydmVyIHJlYWQgcGFzdCB0aGUgZW5k
IG9mIGEgc3RhdGljIGFycmF5LiAgVGhlIHZhbHVlcyByZWFkIGFyZSBuZXZlcgogICByZXR1cm5l
ZCB0byB0aGUgY2xpZW50LCBzbyBubyBtZW1vcnkgaXMgZGlzY2xvc2VkOyAgb24gYnVpbGRzIHdp
dGggc2FuaXRpemVycwogICBvciBoYXJkZW5lZCBhbGxvY2F0b3JzIHRoZSByZWFkIG1heSBjcmFz
aCB0aGUgcHJvY2VzcywgY2F1c2luZyBEZW5pYWwKICAgb2YgU2VydmljZS4KCiAgIFJlcG9ydGVk
IGJ5OiBMYXVyZW50IEdhZmZpZSAoc2Vjb3Jpem9uLmNvbSkuCgogICAoW0NWRS0yMDI2LTM1MTkw
XSkKICAgPCEtLSAtLT4KCiAgICpEYW5pZWwgS3ViZWMqCiAgIFNldmVyaXR5OiBMb3cKCiAgIElz
c3VlIHN1bW1hcnk6IEEgUVVJQyBwZWVyIHRoYXQgc2VuZHMgbWFueSBzbWFsbCBvdXQtb2Ytb3Jk
ZXIgYFNUUkVBTWAKICAgZnJhZ21lbnRzIHdoaWxlIHdpdGhob2xkaW5nIHRoZSBmaXJzdCBieXRl
IG9mIHRoZSBzdHJlYW0gbWF5IGNhdXNlIE9wZW5TU0wKICAgUVVJQyBzdGFjayB0byBidWZmZXIg
YSBsYXJnZSBudW1iZXIgb2YgcmVhc3NlbWJseSBub2RlcyBvY2N1cHlpbmcgbXVjaAogICBsYXJn
ZXIgbWVtb3J5IHRoYW4gdGhlIGFjdHVhbCBkYXRhIHNlbnQuCgogICBJbXBhY3Qgc3VtbWFyeTog
QSByZW1vdGUgcGVlciBjYW4gcGluIGxhcmdlIGFtb3VudHMgb2YgbWVtb3J5IG9uIGEgc2VydmVy
CiAgIHRoYXQgYWNjZXB0cyBpbmNvbWluZyBRVUlDIHN0cmVhbXMsIHBvdGVudGlhbGx5IGV4aGF1
c3RpbmcgbWVtb3J5IGFuZAogICBjYXVzaW5nIERlbmlhbCBvZiBTZXJ2aWNlLgoKICAgQSByZWNl
aXZlciBub3cgYnVmZmVycyBhdCBtb3N0IDEwMjQgZGlzam9pbnQgcmFuZ2VzIG9mIG91dC1vZi1v
cmRlcgogICBkYXRhIHBlciBzdHJlYW0uICBBIHBlZXIgdGhhdCBleGNlZWRzIHRoZSBsaW1pdCBp
cyB0cmVhdGVkIGFzIHZpb2xhdGluZwogICBmbG93IGNvbnRyb2wgYW5kIHRoZSBjb25uZWN0aW9u
IGlzIGNsb3NlZCB3aXRoIGBGTE9XX0NPTlRST0xfRVJST1JgLgoKICAgUmVwb3J0ZWQgYnk6IER1
YyBBbmggTHV1IChVbml2ZXJzaXR5IG9mIE1lbGJvdXJuZSkgYW5kIEppd29vIEtpbSAoQXJwZSku
CgogICAoW0NWRS0yMDI2LTg0Nzg1XSkKICAgPCEtLSAtLT4KCiAgICpEdWMgQW5oIEx1dSoKICAg
U2V2ZXJpdHk6IExvdwoKICAgSXNzdWUgc3VtbWFyeTogQSBEQU5FLWVuYWJsZWQgVExTIGNsaWVu
dCBtYXkgY3Jhc2ggYnkgZGVyZWZlcmVuY2luZyBhIE5VTEwKICAgcG9pbnRlciB3aGVuIHByb2Nl
c3NpbmcgYW4gdW51c3VhbCBjb21iaW5hdGlvbiBvZiBjZXJ0aWZpY2F0ZSBhbmQgVExTQQogICBy
ZWNvcmRzLgoKICAgSW1wYWN0IHN1bW1hcnk6IFRoZSBpbXBhY3QgaXMgbGltaXRlZCB0byBhIGNs
aWVudCBjcmFzaCAocG90ZW50aWFsIERlbmlhbAogICBvZiBTZXJ2aWNlKS4KCiAgIFJlcG9ydGVk
IGJ5OiBTYW5qYXkgUmF3YXQgYW5kIE1vaGFtbWVkIEFscXVyYWluaSAoSFVNQUlOKS4KCiAgIChb
Q1ZFLTIwMjYtODQ3ODZdKQogICA8IS0tIC0tPgoKICAgKlZpa3RvciBEdWtob3ZuaSoKICAgU2V2
ZXJpdHk6IExvdwoKICAgSXNzdWUgc3VtbWFyeTogYEJJT19kZ3JhbV9kZXRlY3RfcGVlcl9hZGRy
KClgIHJldHVybnMgdW5pbml0aWFsaXNlZCBzdGFjawogICBkYXRhIGFzIHBhcnQgb2YgYW4gYWRk
cmVzcyBmb3Igbm9uLUlQdjQgc29ja2V0cywgdGhhdCBpcyB0aGVuIHVzZWQgaW4gUVVJQwogICBh
dXRvbWF0aWMgcGVlciBkZXRlY3Rpb24gY29kZSBhcyB0aGUgZGVzdGluYXRpb24gZm9yIG91dGdv
aW5nIHBhY2tldHMuCgogICBJbXBhY3Qgc3VtbWFyeTogQXBwbGljYXRpb25zIHVzaW5nIFFVSUMn
cyBhdXRvbWF0ZWQgcGVlciBkZXRlY3Rpb24gbWVjaGFuaXNtCiAgIG1heSByZWNlaXZlIGFuIGlu
dmFsaWQgYWRkcmVzcywgbGVhZGluZyB0byBjb25uZWN0aW9uIGxvc3MgYW5kIGRpc2Nsb3N1cmUg
b2YKICAgdW5pbml0aWFsaXplZCBzdGFjayBkYXRhIHRvIGFuIGF0dGFja2VyIG9ic2VydmluZyB0
aGUgb3V0Z29pbmcgbmV0d29yawogICB0cmFmZmljLgoKICAgUmVwb3J0ZWQgYnk6IEphZWh1biBM
ZWUuCgogICAoW0NWRS0yMDI2LTg4ODIyXSkKICAgPCEtLSAtLT4KCiAgICpOZWlsIEhvcm1hbioK
ICAgU2V2ZXJpdHk6IExvdwoKICAgSXNzdWUgc3VtbWFyeTogVGhlIEFFUy1HQ00tU0lWIGltcGxl
bWVudGF0aW9uIHRyZWF0cyBhIHplcm8tbGVuZ3RoCiAgIEFkZGl0aW9uYWwgQXV0aGVudGljYXRl
ZCBEYXRhIChBQUQpIHVwZGF0ZSBhcyBhIHJlc2V0IG9mIGFsbCB0aGUgQUFECiAgIHN1cHBsaWVk
IHNvIGZhciwgaW5zdGVhZCBvZiBsZWF2aW5nIHRoZSBBQUQgdW5jaGFuZ2VkLiBBbiBhcHBsaWNh
dGlvbiB0aGF0CiAgIHN1cHBsaWVzIGl0cyBBQUQgaW4gc2V2ZXJhbCBmcmFnbWVudHMsIG9uZSBv
ZiB3aGljaCBpcyBlbXB0eSwgdGhlcmVmb3JlCiAgIHByb2R1Y2VzIG9yIHZlcmlmaWVzIG1lc3Nh
Z2VzIHdob3NlIGF1dGhlbnRpY2F0aW9uIHRhZyBkb2VzIG5vdCBjb3ZlcgogICB0aGUgQUFEIHN1
cHBsaWVkIGJlZm9yZSB0aGUgZW1wdHkgZnJhZ21lbnQuCgogICBJbXBhY3Qgc3VtbWFyeTogRGF0
YSBhbiBhcHBsaWNhdGlvbiBpbnRlbmRlZCB0byBhdXRoZW50aWNhdGUgYWxvbmdzaWRlCiAgIGEg
bWVzc2FnZSBpcyBzaWxlbnRseSBsZWZ0IHVuYXV0aGVudGljYXRlZC4gQW4gYXR0YWNrZXIgY2Fu
IGZvcmdlIHRoZSBBQUQKICAgb2Ygc3VjaCBhIG1lc3NhZ2UuCgogICBSZXBvcnRlZCBieTogSsOp
csOpbXkgSmVhbiAoQU5TU0kpLCBCaGFyZ2F2YSBTaGFzdHJ5LCBhbmQgSm9uYXRoYW4gQmF0ZW1h
bgogICAoUm9jaGVzdGVyIEluc3RpdHV0ZSBvZiBUZWNobm9sb2d5KS4KCiAgIChbQ1ZFLTIwMjYt
ODg4MjNdKQogICA8IS0tIC0tPgoKICAgKkRhbmllbCBLdWJlYyoKICAgU2V2ZXJpdHk6IExvdwoK
ICAgSXNzdWUgc3VtbWFyeTogQSByZXRyYW5zbWl0dGVkIFFVSUMgYENSWVBUT2AgZnJhbWUgY2Fu
IHJlbGVhc2UgcGFja2V0IHN0b3JhZ2UKICAgd2hpbGUgdGhlIFRMUyByZWNvcmQgbGF5ZXIgcmV0
YWlucyBhIGRpcmVjdCBwb2ludGVyIGludG8gdGhhdCBzdG9yYWdlCiAgIGNhdXNpbmcgdXNlIGFm
dGVyIGZyZWUuCgogICBJbXBhY3Qgc3VtbWFyeTogQSBtYWxpY2lvdXMgUVVJQyBzZXJ2ZXIgY2Fu
IGNhdXNlIGEgaGVhcC11c2UtYWZ0ZXItZnJlZSByZWFkCiAgIGluIHRoZSBPcGVuU1NMIFFVSUMg
Y2xpZW50LiBUaGUgc2VydmVyIGNhbiBhbHNvIGlkZW50aWZ5IG9uZQogICBhbGxvY2F0b3ItYWRq
YWNlbnQgYnl0ZSB0aHJvdWdoIHRoZSBjbGllbnQncyBwcm90ZWN0ZWQgSGFuZHNoYWtlIHJlc3Bv
bnNlLgoKICAgUmVwb3J0ZWQgYnk6IEZpbGlwZSBDYXNhbCAoVHJhaWwgb2YgQml0cykuCgogICAo
W0NWRS0yMDI2LTk1NjkxXSkKICAgPCEtLSAtLT4KCiAgICpGaWxpcGUgQ2FzYWwqCiAgIFNldmVy
aXR5OiBMb3cKCiAgIElzc3VlIHN1bW1hcnk6IFNldHRpbmcgYW4gQUVTLUdDTS1TSVYgSVYgc2hv
cnRlciB0aGFuIHRoZSBleHBlY3RlZCBub25jZQogICBsZW5ndGggdmlhIGBFVlBfQ2lwaGVySW5p
dF9leCgpYCBtYXkgdHJpZ2dlciBhIGhlYXAgb3V0LW9mLWJvdW5kcyByZWFkLgogICBTdXBwbHlp
bmcgYSBsb25nZXIgSVYgaXMgc2lsZW50bHkgdHJ1bmNhdGVkIGluc3RlYWQgb2YgcmVqZWN0ZWQu
CgogICBJbXBhY3Qgc3VtbWFyeTogQW4gYXBwbGljYXRpb24gcGFzc2luZyBhIGNhbGxlci1zdXBw
bGllZCBJViBvZiB0aGUgd3JvbmcKICAgbGVuZ3RoIG1heSBjcmFzaCBvciByZWFkIGJleW9uZCBp
dHMgYnVmZmVyLiBCZWNhdXNlIHRyYWlsaW5nIElWIGJ5dGVzIGFyZQogICBpZ25vcmVkLCBhbiBh
dHRhY2tlciB3aG8ga25vd3Mgb25lIG1lc3NhZ2UgYW5kIHRhZyBtYXkgZm9yZ2UgbWVzc2FnZXMg
dW5kZXIKICAgYSBkaWZmZXJlbnQgSVYuCgogICBSZXBvcnRlZCBieTogQmlsbHkgQnJ1bWxleSAo
Um9jaGVzdGVyIEluc3RpdHV0ZSBvZiBUZWNobm9sb2d5KS4KCiAgIChbQ1ZFLTIwMjYtOTU2OTJd
KQogICA8IS0tIC0tPgoKICAgKkJpbGx5IEJvYiBCcnVtbGV5KgogICBTZXZlcml0eTogTG93Cgog
ICBJc3N1ZSBzdW1tYXJ5OiBXaGVuIGFuIGFwcGxpY2F0aW9uIHBhc3NlcyBhIHN0YWNrIHRvCiAg
IGBQRU1fWDUwOV9JTkZPX3JlYWRfYmlvX2V4KClgIHRvIGFkZCBlbnRyaWVzIHRvLCBhbmQgcmVh
ZGluZyBmYWlscywgT3BlblNTTAogICBmcmVlcyBldmVyeSBlbnRyeSBpbiB0aGUgc3RhY2ssIGJv
dGggdGhlIG9sZCBvbmVzIGFuZCBhbnkgbmV3IG9uZXMsIGJ1dAogICBsZWF2ZXMgdGhlbSBpbiB0
aGUgc3RhY2suCgogICBJbXBhY3Qgc3VtbWFyeTogQW4gYXBwbGljYXRpb24gdGhhdCBwYXNzZXMg
YW4gZXhpc3Rpbmcgc3RhY2sgdG8KICAgYFBFTV9YNTA5X0lORk9fcmVhZF9iaW9fZXgoKWAgYW5k
IGtlZXBzIHVzaW5nIGl0IGFmdGVyIGEgZmFpbGVkIHJlYWQgbWF5IHVzZQogICBtZW1vcnkgdGhh
dCB3YXMgYWxyZWFkeSBmcmVlZC4gIFRoaXMgY2FuIGNhdXNlIGEgY3Jhc2ggb3IsIGluIHByaW5j
aXBsZSwKICAgbWVtb3J5IGNvcnJ1cHRpb24uICBNYWxmb3JtZWQgUEVNIGRhdGEgY2FuIG1ha2Ug
dGhlIHJlYWQgZmFpbCwgYnV0IG9ubHkKICAgYXBwbGljYXRpb25zIHRoYXQgcGFzcyBhbiBleGlz
dGluZyBzdGFjayBhcmUgYWZmZWN0ZWQsIGFuZCBPcGVuU1NMIGl0c2VsZgogICBkb2VzIG5vdCBk
byB0aGlzLgoKICAgUmVwb3J0ZWQgYnk6IEZpbGlwZSBDYXNhbCAoVHJhaWwgb2YgQml0cykuCgog
ICAoW0NWRS0yMDI2LTEwNzQ5M10pCiAgIDwhLS0gLS0+CgogICAqVmlrdG9yIER1a2hvdm5pKgog
ICBTZXZlcml0eTogTG93CgogICBJc3N1ZSBzdW1tYXJ5OiBUaGUgUVVJQyBzdGFjayBxdWV1ZXMg
YSBgUkVUSVJFX0NPTk5FQ1RJT05fSURgIGZyYW1lIGFsc28KICAgZm9yIHJldHJhbnNtaXR0ZWQg
YE5FV19DT05ORUNUSU9OX0lEYCBmcmFtZXMuICBUaGlzIGFsbG93cyBhIHJlbW90ZSBtYWxpY2lv
dXMKICAgUVVJQyBzdGFjayB0byBxdWV1ZSBhbiB1bmxpbWl0ZWQgbnVtYmVyIG9mIGBSRVRJUkVf
Q09OTkVDVElPTl9JRGAgZnJhbWVzLgoKICAgSW1wYWN0IHN1bW1hcnk6IEEgbWFsaWNpb3VzIHJl
bW90ZSBRVUlDIHBlZXIgY2FuIHRyaWdnZXIgYW4gb3V0LW9mLW1lbW9yeQogICBjb25kaXRpb24g
Y2F1c2luZyBhIERlbmlhbCBvZiBTZXJ2aWNlLgoKICAgUmVwb3J0ZWQgYnk6IG1vbHRlbmJpdCwg
RHVjIEFuaCBMdXUgKFVuaXZlcnNpdHkgb2YgTWVsYm91cm5lKSwgYW5kIGhhdGFlaG9vbi4KCiAg
IChbQ1ZFLTIwMjYtMTA3NDk0XSkKICAgPCEtLSAtLT4KCiAgICpBbGV4YW5kciBOZWR2xJtkaWNr
w70qCiAgIFNldmVyaXR5OiBMb3cKCiAgIElzc3VlIHN1bW1hcnk6IEVuY3J5cHRpbmcgYSBDTVMg
bWVzc2FnZSB0byBhbiBFQyBjZXJ0aWZpY2F0ZSB3aG9zZSBncm91cAogICBvcmRlciBpcyAxIG1h
eSBjYXVzZSBgQ01TX2VuY3J5cHQoKWAgb3IgYENNU19lbmNyeXB0X2V4KClgIHRvIGxvb3AKICAg
aW5kZWZpbml0ZWx5LgoKICAgSW1wYWN0IHN1bW1hcnk6IEFuIGF0dGFja2VyIGFibGUgdG8gc3Vw
cGx5IHRoZSByZWNpcGllbnQgY2VydGlmaWNhdGUgdG8gYW4KICAgYXBwbGljYXRpb24gcGVyZm9y
bWluZyBDTVMgZW5jcnlwdGlvbiBjYW4gY2F1c2UgdGhhdCBhcHBsaWNhdGlvbiB0byBsb29wCiAg
IGluZGVmaW5pdGVseSwgY29uc3VtaW5nIENQVSBhbmQgcmVzdWx0aW5nIGluIERlbmlhbCBvZiBT
ZXJ2aWNlLgoKICAgUmVwb3J0ZWQgYnk6IFlpbnhpIExpdS4KCiAgIChbQ1ZFLTIwMjYtMTA3NDk2
XSkKICAgPCEtLSAtLT4KCiAgICpKYWt1YiBaZWxlbmthKgogICBTZXZlcml0eTogTG93CgogICBJ
c3N1ZSBzdW1tYXJ5OiBBbiBhcHBsaWNhdGlvbiB0aGF0IHBhc3NlcyBhZGRpdGlvbmFsIGF1dGhl
bnRpY2F0ZWQgZGF0YQogICB0byBgRVZQX0VuY3J5cHRVcGRhdGUoKWAgb3IgYEVWUF9EZWNyeXB0
VXBkYXRlKClgIGFmdGVyIHRoZSBwbGFpbnRleHQKICAgd2hlbiB1c2luZyBBRVMtU0lWIG1heSBo
YXZlIHRoYXQgZGF0YSBleGNsdWRlZCBmcm9tIGF1dGhlbnRpY2F0aW9uLAogICB3aGlsZSB0aGUg
Y2FsbCBzdGlsbCByZXBvcnRzIHN1Y2Nlc3MuCgogICBJbXBhY3Qgc3VtbWFyeTogRGF0YSBhbiBh
cHBsaWNhdGlvbiBpbnRlbmRlZCB0byBhdXRoZW50aWNhdGUgd2l0aGluIGEgbWVzc2FnZQogICBp
cyBzaWxlbnRseSBsZWZ0IHVuYXV0aGVudGljYXRlZC4gIEFuIGF0dGFja2VyIGNhbiBmb3JnZSB0
aGUgQUFEIGluIG1lc3NhZ2VzCiAgIHNlbnQgb3IgcmVjZWl2ZWQgYnkgc3VjaCBhbiBhcHBsaWNh
dGlvbi4KCiAgIFJlcG9ydGVkIGJ5OiBKb25hdGhhbiBCYXRlbWFuIChSb2NoZXN0ZXIgSW5zdGl0
dXRlIG9mIFRlY2hub2xvZ3kpLgoKICAgKFtDVkUtMjAyNi0xMjA2NjZdKQogICA8IS0tIC0tPgoK
ICAgKkpvbmF0aGFuIEJhdGVtYW4qCiAgIFNldmVyaXR5OiBMb3cKCiAgIElzc3VlIHN1bW1hcnk6
IFZlcmlmeWluZyBhIG1hbGljaW91c2x5IGNyYWZ0ZWQgQ01TIG9yIFBLQ1MjNyBgU2lnbmVkRGF0
YWAKICAgbWVzc2FnZSB3aXRoIENSTCBjaGVja2luZyBlbmFibGVkIG1heSBjb25zdW1lIGV4Y2Vz
c2l2ZSBDUFUgdGltZSwgZ3Jvd2luZwogICB3aXRoIHRoZSBzcXVhcmUgb2YgdGhlIG1lc3NhZ2Ug
c2l6ZS4KCiAgIEltcGFjdCBzdW1tYXJ5OiBBbiBhdHRhY2tlciB3aG8gY2FuIHN1Ym1pdCBhIENN
UyBvciBQS0NTIzcgYFNpZ25lZERhdGFgCiAgIG1lc3NhZ2UgdG8gYW4gYXBwbGljYXRpb24gdGhh
dCB2ZXJpZmllcyBpdCB3aXRoIENSTCBjaGVja2luZyBlbmFibGVkIGNhbgogICBvY2N1cHkgYSBD
UFUgY29yZSBmb3Igc2Vjb25kcyB0byBtaW51dGVzLCBjYXVzaW5nIERlbmlhbCBvZiBTZXJ2aWNl
LgogICBBcHBsaWNhdGlvbnMgdGhhdCBsZWF2ZSBDUkwgY2hlY2tpbmcgZGlzYWJsZWQgYXJlIG5v
dCBhZmZlY3RlZC4KCiAgIFJlcG9ydGVkIGJ5OiBBbGV4IEdheW5vciAoQW50aHJvcGljKS4KCiAg
IChbQ1ZFLTIwMjYtMTIxNDgyXSkKICAgPCEtLSAtLT4KCiAgICpOZWlsIEhvcm1hbioKICAgU2V2
ZXJpdHk6IExvdwoKICAgSXNzdWUgc3VtbWFyeTogQSBRVUlDIHNlcnZlciB0aGF0IHJlamVjdHMg
YSBzdHJlYW0gb3BlbmVkIGJ5IHRoZSBwZWVyIG1heQogICByZXRhaW4gdGhhdCBzdHJlYW0ncyBz
dGF0ZSBmb3IgdGhlIGxpZmV0aW1lIG9mIHRoZSBjb25uZWN0aW9uIGlmIHRoZSBwZWVyCiAgIHJl
c2V0cyB0aGUgc3RyZWFtIGJlZm9yZSB0aGUgcmVqZWN0aW9uIGlzIHNpZ25hbGxlZCwgZXZlbiB0
aG91Z2ggdGhlIHBlZXIncwogICBzdHJlYW0gY3JlZGl0IGlzIHJldHVybmVkLgoKICAgSW1wYWN0
IHN1bW1hcnk6IEEgcmVtb3RlIGNsaWVudCB0aGF0IGNvbXBsZXRlcyBhIFFVSUMgaGFuZHNoYWtl
IGNhbgogICByZXBlYXRlZGx5IG9wZW4gYW5kIHJlc2V0IHN0cmVhbXMsIGNhdXNpbmcgc2VydmVy
IG1lbW9yeSB0byBncm93IHdpdGhvdXQKICAgYm91bmQgdW50aWwgdGhlIHByb2Nlc3MgcnVucyBv
dXQgb2YgbWVtb3J5IGFuZCBldmVyeSBjb25uZWN0aW9uIG9uIGl0IGlzCiAgIGxvc3QuIFRoaXMg
aXMgYSBEZW5pYWwgb2YgU2VydmljZS4KCiAgIFJlcG9ydGVkIGJ5OiBCaGFiYW5pIFNhbmthciBE
YXMuCgogICAoW0NWRS0yMDI2LTEyNDcwOV0pCiAgIDwhLS0gLS0+CgogICAqQmhhYmFuaSBTYW5r
YXIgRGFzKgogICAqUnlhbiBIb29wZXIqCiAgICpSeWFuIEhvb3BlcioKICAgKktyb24gS2FzdHJh
dGkqCgpbQ1ZFLTIwMjYtMzUxOTBdOiBodHRwczovL29wZW5zc2wtCmxpYnJhcnkub3JnL25ld3Mv
dnVsbmVyYWJpbGl0aWVzLyNDVkUtMjAyNi0zNTE5MApbQ1ZFLTIwMjYtODQ3ODVdOiBodHRwczov
L29wZW5zc2wtCmxpYnJhcnkub3JnL25ld3MvdnVsbmVyYWJpbGl0aWVzLyNDVkUtMjAyNi04NDc4
NQpbQ1ZFLTIwMjYtODQ3ODZdOiBodHRwczovL29wZW5zc2wtCmxpYnJhcnkub3JnL25ld3MvdnVs
bmVyYWJpbGl0aWVzLyNDVkUtMjAyNi04NDc4NgpbQ1ZFLTIwMjYtODg4MjJdOiBodHRwczovL29w
ZW5zc2wtCmxpYnJhcnkub3JnL25ld3MvdnVsbmVyYWJpbGl0aWVzLyNDVkUtMjAyNi04ODgyMgpb
Q1ZFLTIwMjYtODg4MjNdOiBodHRwczovL29wZW5zc2wtCmxpYnJhcnkub3JnL25ld3MvdnVsbmVy
YWJpbGl0aWVzLyNDVkUtMjAyNi04ODgyMwpbQ1ZFLTIwMjYtOTU2OTFdOiBodHRwczovL29wZW5z
c2wtCmxpYnJhcnkub3JnL25ld3MvdnVsbmVyYWJpbGl0aWVzLyNDVkUtMjAyNi05NTY5MQpbQ1ZF
LTIwMjYtOTU2OTJdOiBodHRwczovL29wZW5zc2wtCmxpYnJhcnkub3JnL25ld3MvdnVsbmVyYWJp
bGl0aWVzLyNDVkUtMjAyNi05NTY5MgpbQ1ZFLTIwMjYtMTA3NDkzXTogaHR0cHM6Ly9vcGVuc3Ns
LQpsaWJyYXJ5Lm9yZy9uZXdzL3Z1bG5lcmFiaWxpdGllcy8jQ1ZFLTIwMjYtMTA3NDkzCltDVkUt
MjAyNi0xMDc0OTRdOiBodHRwczovL29wZW5zc2wtCmxpYnJhcnkub3JnL25ld3MvdnVsbmVyYWJp
bGl0aWVzLyNDVkUtMjAyNi0xMDc0OTQKW0NWRS0yMDI2LTEwNzQ5Nl06IGh0dHBzOi8vb3BlbnNz
bC0KbGlicmFyeS5vcmcvbmV3cy92dWxuZXJhYmlsaXRpZXMvI0NWRS0yMDI2LTEwNzQ5NgpbQ1ZF
LTIwMjYtMTIwNjY1XTogaHR0cHM6Ly9vcGVuc3NsLQpsaWJyYXJ5Lm9yZy9uZXdzL3Z1bG5lcmFi
aWxpdGllcy8jQ1ZFLTIwMjYtMTIwNjY1CltDVkUtMjAyNi0xMjA2NjZdOiBodHRwczovL29wZW5z
c2wtCmxpYnJhcnkub3JnL25ld3MvdnVsbmVyYWJpbGl0aWVzLyNDVkUtMjAyNi0xMjA2NjYKW0NW
RS0yMDI2LTEyMDY2N106IGh0dHBzOi8vb3BlbnNzbC0KbGlicmFyeS5vcmcvbmV3cy92dWxuZXJh
YmlsaXRpZXMvI0NWRS0yMDI2LTEyMDY2NwpbQ1ZFLTIwMjYtMTIxNDgyXTogaHR0cHM6Ly9vcGVu
c3NsLQpsaWJyYXJ5Lm9yZy9uZXdzL3Z1bG5lcmFiaWxpdGllcy8jQ1ZFLTIwMjYtMTIxNDgyCltD
VkUtMjAyNi0xMjM3ODBdOiBodHRwczovL29wZW5zc2wtCmxpYnJhcnkub3JnL25ld3MvdnVsbmVy
YWJpbGl0aWVzLyNDVkUtMjAyNi0xMjM3ODAKW0NWRS0yMDI2LTEyNDcwOV06IGh0dHBzOi8vb3Bl
bnNzbC0KbGlicmFyeS5vcmcvbmV3cy92dWxuZXJhYmlsaXRpZXMvI0NWRS0yMDI2LTEyNDcwOQo=

--===============7404195109922635234==--
