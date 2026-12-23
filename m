Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009107;
	b=XXds+zF1GiNPJsn8Nn4+jBb5XvZ7qOrEPFASPLJVhLo657WBxewKY2sNULqZb95uOSEp
	 JCrTlVby/X6vpYaSZg992nh58slqC0u+AbA94Xo2AVSa7bCeG20+wn3nt6NQqO89NJrmt
	 vfNaiyC3wDb4tFV4HlL8QJPVjph9Oes4K1l9XfHa+AJ1AXBEyRVKKGSojSolJZhRoko0f
	 Lz/m14sCb/3NOG3buK+Y+cwWvuVnk2D+mC6vyYZ4ZULpTYnaDyEm5ny0811vYXgdi6F3R
	 nhLkI3PjI6M2Zhn8KTalhpVvzOfA2GG96YscnZcMKXshN5l3Rey/mAIyQqSFHwq9r5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009107;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XSSYrFStnTFIE6g5lXfJeAdBBol8WtbeT2EiYWoMtlY=;
	b=pZY/TNNrifG6e5WlrVyqllFd+MqhGa7Xgm+qjJEf/SqwXCxpjOtrthupkxzYM9kOHkv0
	 dajpeBXuOiXRh5paMUbf6p8BQTXMgrC0sv0sAlq2SOortbHl0kBv63FMNbpCtSqHMLpWC
	 0bQ4faDrg5s/QivPD1fR7/IX1f7earcBgf0CNAS0esSqotvbbWeCPKo8xm6XnFglTNA3o
	 K/c+4uSgtgxInwLQEkiPiNx0OKbavn6Gv0Z4BkXjTiEX96DarjcnVkhNnfZnov6Qdm2ah
	 6NmFPuOjELbs9aMXiPmQlr0l6E/l6BWU0R3xKaf7goJPbrE6mHJjW1PQldly1SCIlIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=open-hieco.net;
	spf=pass smtp.mailfrom=open-hieco.net;
	arc=none smtp.remote-ip=115.124.28.74
Received: from out28-74.mail.aliyun.com (out28-74.mail.aliyun.com [115.124.28.74])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B121A606A69C
	for <linux1394@lists.linux.dev>; Wed, 23 Dec 2026 06:58:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B121A606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=open-hieco.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=open-hieco.net
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.2321715|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0222462-0.182102-0.795652;FP=3290154595661729665|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033068002237;MF=wanglin@open-hieco.net;NM=1;PH=DS;RN=21;RT=21;SR=0;TI=SMTPD_---.kU9uP40_1798009100;
Received: from localhost.localdomain(mailfrom:wanglin@open-hieco.net fp:SMTPD_---.kU9uP40_1798009100 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 23 Dec 2026 14:58:21 +0800
From: Lin Wang <wanglin@open-hieco.net>
To: Borislav Petkov <bp@alien8.de>,
	Yazen Ghannam <yazen.ghannam@amd.com>,
	Mario Limonciello <mario.limonciello@amd.com>
Cc: Pu Wen <puwen@hygon.cn>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>,
	Tony Luck <tony.luck@intel.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Mouse Zhang <zhangzihao@hieco.com.cn>,
	x86@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-bluetooth@vger.kernel.org,
	linux1394@lists.linux.dev,
	linux-edac@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 08/11] RAS/AMD/ATL: Match AMD CPUs only
Date: Wed, 23 Dec 2026 14:57:57 +0800
Message-ID: <20261223065800.470334-9-wanglin@open-hieco.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223065800.470334-1-wanglin@open-hieco.net>
References: <20261223065800.470334-1-wanglin@open-hieco.net>
X-Mailing-List: linux1394@lists.linux.dev
List-Id: <linux1394.lists.linux.dev>
List-Post: <mailto:linux1394@lists.linux.dev>
List-Help: <mailto:linux1394+help@lists.linux.dev>
List-Subscribe: <mailto:linux1394+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux1394+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux1394+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

ATL matches CPUs with either X86_FEATURE_SMCA or X86_FEATURE_ZEN.
Clearing the Zen flag on Hygon would still leave the SMCA match.

Restrict both entries to AMD CPUs. ATL depends on the AMD northbridge
cache, which will no longer be initialized on Hygon.

Older Hygon systems with an AMD-compatible DF layout lose UMC address
translation through ATL.

Signed-off-by: Lin Wang <wanglin@open-hieco.net>
Reviewed-by: Yazen Ghannam <yazen.ghannam@amd.com>
---
 drivers/ras/amd/atl/core.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/drivers/ras/amd/atl/core.c b/drivers/ras/amd/atl/core.c
index d77dacdd4f56..e116c9d61030 100644
--- a/drivers/ras/amd/atl/core.c
+++ b/drivers/ras/amd/atl/core.c
@@ -176,18 +176,17 @@ static void check_for_legacy_df_access(void)
 }
 
 /*
- * This library provides functionality for AMD-based systems with a Data Fabric.
+ * This library provides functionality for AMD systems with a Data Fabric.
  * The set of systems with a Data Fabric is equivalent to the set of Zen-based systems
  * and the set of systems with the Scalable MCA feature at this time. However, these
  * are technically independent things.
  *
  * It's possible to match on the PCI IDs of the Data Fabric devices, but this will be
- * an ever expanding list. Instead, match on the SMCA and Zen features to cover all
- * relevant systems.
+ * an ever expanding list. Instead, match AMD CPUs with either SMCA or Zen.
  */
 static const struct x86_cpu_id amd_atl_cpuids[] = {
-	X86_MATCH_FEATURE(X86_FEATURE_SMCA, NULL),
-	X86_MATCH_FEATURE(X86_FEATURE_ZEN, NULL),
+	X86_MATCH_VENDOR_FEATURE(AMD, X86_FEATURE_SMCA, NULL),
+	X86_MATCH_VENDOR_FEATURE(AMD, X86_FEATURE_ZEN, NULL),
 	{ }
 };
 
-- 
2.43.0

