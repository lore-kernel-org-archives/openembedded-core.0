Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3916.1797969335955887054
 for <openembedded-core@lists.openembedded.org>;
 Tue, 22 Dec 2026 11:55:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=ilkNqWxW;
 spf=none, err=permanent DNS error (domain: ala-lpggp3.wrs.com, ip: 205.220.166.238, mailfrom: prvs=681654c308=sgavini@ala-lpggp3.wrs.com)
Received: from pps.filterd (m0250809.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMIO3QM1832367
	for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 11:55:35 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=PPS06212021; bh=PG1IRoPwM
	8eozu11phVRM+R5NtNsuA1Z1qgvH1Mkkvo=; b=ilkNqWxWgj3eUG/zuRC2OqA0p
	9Xnc0i+OuW5DYhWI7C8GZmxrhT1rH3CY4JD98Xdd8qLFCyBdktksB9soJCu3gu2b
	bsdm6SfogAWe9AN0ZvaXo8jZ7nkni8EIdrohCqLqeBya3OBnM2J2nd4sVEXWI1Qa
	pSczdnFta9h2r+0drCe7iS5kG7fQAPpLFVxn17H14HwyMFeN1mx/NxjOHWtLHYQb
	rK4ncDpXx6fMj09pyplHv04hcpn7iQc+tiF9uTrO9jdtBghgz8iKdwmtrSBGN0UZ
	YFLUSQ244Ex0MEIJKQdZjrS/bmkKrCmSQsJqgz0QjYQqCA/kgTH/iN/AefQng==
Received: from ala-exchng01.corp.ad.wrs.com (ala-exchng01.wrs.com [128.224.246.36])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jntajkggn-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 11:55:35 -0800 (PST)
Received: from ala-exchng01.corp.ad.wrs.com (10.11.224.121) by
 ala-exchng01.corp.ad.wrs.com (10.11.224.121) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.1.2507.61; Tue, 22 Dec 2026 11:55:34 -0800
Received: from ala-lpggp3.wrs.com (10.11.232.110) by
 ala-exchng01.corp.ad.wrs.com (10.11.224.121) with Microsoft SMTP Server id
 15.1.2507.61 via Frontend Transport; Tue, 22 Dec 2026 11:55:34 -0800
Received: by ala-lpggp3.wrs.com (Postfix, from userid 1762445539)
	id 90CF59000D7; Tue, 22 Dec 2026 11:55:34 -0800 (PST)
From: Sumanth Gavini <sumanth.gavini@windriver.com>
To: <openembedded-core@lists.openembedded.org>
CC: <sumanth.gavini@windriver.com>, <randy.macleod@windriver.com>
Subject: [PATCH] man-pages: upgrade 6.20 -> 6.21
Date: Tue, 22 Dec 2026 11:55:34 -0800
Message-ID: <20261222195534.3398468-1-sumanth.gavini@windriver.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: K0yjFZR3wRVfoWWGrvFq-QtVMWhbvId4
X-Proofpoint-ORIG-GUID: K0yjFZR3wRVfoWWGrvFq-QtVMWhbvId4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA2MyBTYWx0ZWRfX/Fen2irxN3pP
 WMgspyqL+OQkARybNnxse0ZcxzmJmlq2CGUxWWVI0y7Tj+VTUyxRBml/ggYyhNB6AerzRrFFnH7
 tFbMju1cOVhCDdXChr/Mv3qzDgcqx1kS2C47H/SsM+7de4SLVzwMbkaq1F6DXNZjWPxJ9wtPWpm
 TbFPh9JlOc7S38XirtcNUowup6/V1GKAdcg2mhPqA+gaTC6hddt/AGV9xsBVlxsHipYHVAarGpD
 v7f3Q33WDOxEfanZSVLhUVuzXb2KDvYvLcPEHQGp6gAq6KXmDIbld2xHVzjvwR3FsMRC1NY7w8D
 Zclb50n69oKTCr3Ztnt4f7s32vA5LDwBIzUsC8kkOtFy3iFutMQYakIqqFiQyd7xW8LTUTYu/xR
 j8kHFad0laP8m5wkK7b2uUIVCoghnTF0PAVLNbAR4jd3MdN1jEXuM7pT+gTYNE5BvqbUXpxqH+N
 QQPn9WS6sjeN6qijKnQ==
X-Authority-Analysis: v=2.4 cv=e9aT2qp/ c=1 sm=1 tr=0 ts=6b2ad5b7 cx=c_pps
 a=AbJuCvi4Y3V6hpbCNWx0WA==:117 a=AbJuCvi4Y3V6hpbCNWx0WA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=bi6dqmuHe4P4UrxVR6um:22
 a=iKiJcTA2PjBS6x5JeXcw:22 a=t7CeM3EgAAAA:8 a=4z6OAqKvQRRSfaB4vKMA:9
 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA2MyBTYWx0ZWRfX9A3Op9IatQiM
 WQll1BZk8tCWQMyUiZyeS66ThBDNoLivPT/A1WmzHZLjytrxouIO+8KKECwYbdt9Eawx1/S5GFf
 eDeASMx38SN4rfgooRMDbPpDrMMO3QyJoNpNQbDOyOlAFTIkRvU4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_06,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 suspectscore=0 bulkscore=0 spamscore=0
 malwarescore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220063
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 19:55:44 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253574
Content-Type: text/plain; charset="utf-8"

==================== Changes in man-pages-6.21 ====================
Released: 2026-12-20, Aldaya
lman.1
man2/
file_getattr.2
file_setattr.2
man2const/
F_CREATED_QUERY.2const
F_DUPFD_QUERY.2const
git-bisect-rebase.1
--onto=
   -  Swap effects of the 'build' and 'build-all' targets.
   -  Add target 'dist-sign' (part of 'dist').
   -  Add target 'dist-push'.
-  man/
   -  Address copyright issues reported by Fedora.
   -  Prepare for migration to MR macro.
-  scripts/
   -  Add colorful_papers.

Signed-off-by: Sumanth Gavini <sumanth.gavini@windriver.com>
---
 .../man-pages/{man-pages_6.20.bb => man-pages_6.21.bb}          | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-extended/man-pages/{man-pages_6.20.bb => man-pages_6.21.bb} (96%)

diff --git a/meta/recipes-extended/man-pages/man-pages_6.20.bb b/meta/recipes-extended/man-pages/man-pages_6.21.bb
similarity index 96%
rename from meta/recipes-extended/man-pages/man-pages_6.20.bb
rename to meta/recipes-extended/man-pages/man-pages_6.21.bb
index c506a650a3..7c5d58939c 100644
--- a/meta/recipes-extended/man-pages/man-pages_6.20.bb
+++ b/meta/recipes-extended/man-pages/man-pages_6.21.bb
@@ -20,7 +20,7 @@ LIC_FILES_CHKSUM = "file://README;md5=494f3aa5d486baf2068b41eb1eec4570 \
 SRC_URI = "${KERNELORG_MIRROR}/linux/docs/${BPN}/${BP}.tar.gz \
            "
 
-SRC_URI[sha256sum] = "46f325713f2fd75c8d1f4fa42748153526a44846806d37028fab85cd0143de46"
+SRC_URI[sha256sum] = "3f6861ca2474b8e06264f3c9474a6bf06f6a8e55e3d95ac1227ce7d00cf3aa82"
 
 inherit manpages lib_package
 
