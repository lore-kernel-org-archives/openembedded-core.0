Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6811.1797412108970872107
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 01:08:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=PWpmx0iy;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: qualcomm.com, ip: 205.220.168.131, mailfrom: wenwfu@qualcomm.com)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BBHB1861048
	for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 08:52:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=3nDGzeWFqurE4GJ4hiMSPz00MRh80ocT5D+
	FSGplBvk=; b=PWpmx0iykG1U2UtqUdGULacbmHcL7mIzMTgEz6osgv56ibojPJD
	XfGmswjWa8/siRPF3cNAldmavWW7k5JTA+XW+MlSjGaY3sEnO2y9oJrPUhGEY7yc
	ieO9EhYjmihz7GO8LVDU4vimUiT4yxG2Xd4mwq+KxWmR2DCxSSsbCOXbL9zMh2rH
	6LWasaWef866D+zCtjPD0JtH0jQMRi5CmGVqrLJs04D5P51yCzKVAgQP/nI6wvF1
	pHNJz7anE9eWmxUxAh21Q3NALNqBX/JxAXwSIvZXRndZagxSP1RmfcNH/WS9f+DS
	6iQODjo8mYRwEq1l+RrNjAFkCWdHClFYIyw==
Received: from aptaippmta01.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com [103.229.16.4])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn52qp9-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 08:52:55 +0000 (GMT)
Received: from pps.filterd (aptaippmta01.qualcomm.com [127.0.0.1])
	by APTAIPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8qqHH3805413;
	Wed, 16 Dec 2026 08:52:52 GMT
Received: from wenwfu2-gv.qualcomm.com (smtphost-taiwan.qualcomm.com [10.249.136.33])
	by APTAIPPMTA01.qualcomm.com (PPS) with ESMTPS id 6BG8qqIU3805391
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 08:52:52 +0000 (GMT)
Received: by wenwfu2-gv.qualcomm.com (Postfix, from userid 3975139)
	id 4D84B3F2; Wed, 16 Dec 2026 16:52:52 +0800 (CST)
From: Wenwen Fu <wenwfu@qti.qualcomm.com>
To: openembedded-core@lists.openembedded.org
Cc: Wenwen Fu <wenwfu@qti.qualcomm.com>
Subject: [PATCH] weston-init: add PACKAGECONFIG to skip the per-user service manager
Date: Wed, 16 Dec 2026 16:52:50 +0800
Message-ID: <20261216085250.3766207-1-wenwfu@qti.qualcomm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-GUID: OBka0ZINn35_3x8X7hhZI1aW475QBaFp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzNSBTYWx0ZWRfX76IGr3xM/Hdl
 ffGewl+ieiOyELa1rIugjp7jnZ1XoRBWblNFzL4WS//9MowHTEJ77i84tpmYYKRl66bXtwQpbnw
 CPHuNCmFS68/mLseqJDIiDz2oCwb7Xg=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b225167 cx=c_pps
 a=nuhDOHQX5FNHPW3J6Bj6AA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8 a=3pTifkiFmJNNpz3OspoA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzNSBTYWx0ZWRfXy8S1WebEkbml
 9oYIwYYTeUIgsgkSniLLTRdmzU5TUgyxIetE9CX28nOvcEOa2LS406Z9N6fBlC2D4bZo6ndsWbB
 2wlT+K9gmMxR6iZWLnAk6xHj7kCHpUFg85hlcyXTwN9tNAu+duGRrR9KYnO3xk/i+IwICFRl01u
 2B2f9/Hd7qbVxGp4jIeO9wiOnUEshysyN+12RVSWxHSkk1kHpw5TeGLll/MUbK4Byv8OBCM7fhn
 uJvfnXHMCb+8zhMI1ccfbzV9DbARbK1SEKA+fHk9FTB8d9189PI5JHl+3uB3NWatL2uZipJtF9K
 /e7vCj192GqkZzSc908h24OvrOvoNUCkmSPo32+gflqCDWi/3BTefCvaqaSddnQu6R637gQ6Xjb
 DsGvxEIG85a3VAs1abIKZlxoat/svS+r50+vdr0XMMdDZb8iM7Nfprqij9AjD2wA9WgXi9StK1x
 X6Btb9coVcvgpxHrvYg==
X-Proofpoint-ORIG-GUID: OBka0ZINn35_3x8X7hhZI1aW475QBaFp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160035
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 09:57:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253074
Content-Type: text/plain; charset="utf-8"

weston-autologin opens a logind session of class "user", so
pam_systemd starts user@.service for the weston user and does not
return until that service manager is up. Weston is only executed
after that, which delays the compositor by several hundred
milliseconds at boot. Systems that do not run anything in the
weston user's service manager pay for it on every boot.

Add a no-user-manager PACKAGECONFIG that selects the "user-light"
session class (systemd 256 and later). logind still creates the
session and /run/user/<uid>, but does not start user@.service.

On an RB3 Gen 2 board, this reduced the time from the start of
weston.service to its readiness from 1408 ms to 756 ms (median of
6 boots each).

Signed-off-by: Wenwen Fu <wenwfu@qti.qualcomm.com>
---
 meta/recipes-graphics/wayland/weston-init.bb | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/meta/recipes-graphics/wayland/weston-init.bb b/meta/recipes-graphics/wayland/weston-init.bb
index 29cfba0833..b7e4e3e535 100644
--- a/meta/recipes-graphics/wayland/weston-init.bb
+++ b/meta/recipes-graphics/wayland/weston-init.bb
@@ -22,6 +22,7 @@ PACKAGECONFIG:append:qemuppc64 = " use-pixman"
 
 PACKAGECONFIG[xwayland] = ",,"
 PACKAGECONFIG[no-idle-timeout] = ",,"
+PACKAGECONFIG[no-user-manager] = ",,"
 PACKAGECONFIG[use-pixman] = ",,"
 
 DEFAULTBACKEND ??= ""
@@ -57,6 +58,9 @@ do_install() {
 
 	if [ "${@bb.utils.filter('DISTRO_FEATURES', 'pam', d)}" ]; then
 		install -D -p -m0644 ${S}/weston-autologin ${D}${sysconfdir}/pam.d/weston-autologin
+		if [ "${@bb.utils.contains('PACKAGECONFIG', 'no-user-manager', 'yes', 'no', d)}" = "yes" ]; then
+			sed -i -e 's/class=user /class=user-light /' ${D}${sysconfdir}/pam.d/weston-autologin
+		fi
 	fi
 
 	install -D -p -m0644 ${S}/weston.ini ${D}${sysconfdir}/xdg/weston/weston.ini
-- 
2.43.0

