Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009114;
	b=NQAxBtAQbWcW+sfRzZwlb2tdCn7aDL0eliZIlJdlM9pe5OFLihUDBU4+/ii8cKPlgYnb
	 sePnF9GSkkJGrA5Tm/QLnI7xw/YUAm3ZkueSkxj95VvBIva7xjS5ZLQ0m1U/ieS66osVI
	 HCDSkgX7kQ2MWd58QGB1RlHlv4WsWJb/x/nITd2mgxQTXsTdDWSWgHHMK2AqWJnYPXSS5
	 UPF74N5s6kLRS6rkxlq0qQvkLfJ5cXFVZsMzpStm6rE6gL64//x9034tzn3/lcI84468r
	 cwRUdLwt5N598dBwXatbUTxTA9cXzsoaTJ+bWizau9OZP0RzPK6dtzIwp0pFiXNwGnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009114;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HNmL1vUX765tY+QfT0Kp+IKQp8xWK6fo2iQYDH1WMf4=;
	b=xauSdMQdfjfSAW8t53OqDDZ018X7EWc3Lio9ltg+hd1rX/F0BUurenuP0MKfWBFfW+LR
	 OkhpNoDxVRHnIQJKp0gDfTckRt3ecdnMDelpf525U26B/cvBMGS6ycoTENtPU8etUILnZ
	 tHCOib+sV2ZDwFrSeYM+T9b46VeZygll8AyJrO0sSy02Cgyh+jhKVry8CELFwUyNYxpR3
	 5EqzyvtRKKGKWvNiOW5kewOP8WQ6hv/gpdGsQnxmb8KYFyDpHYN4iffXFQJrF9+lrpRAV
	 +hInkMflJHz57u6VRrPUw5/BQ0noL0PEGpOPsG5N/EcYQh5F/lPcx8cS9DVGPsAuQ/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=open-hieco.net;
	spf=pass smtp.mailfrom=open-hieco.net;
	arc=none smtp.remote-ip=115.124.28.101
Received: from out28-101.mail.aliyun.com (out28-101.mail.aliyun.com [115.124.28.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AAD660A263D
	for <linux1394@lists.linux.dev>; Wed, 23 Dec 2026 06:58:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AAD660A263D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=open-hieco.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=open-hieco.net
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.1358069|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_alarm|0.00721247-0.011205-0.981582;FP=4740715962830490091|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam011083006203;MF=wanglin@open-hieco.net;NM=1;PH=DS;RN=21;RT=21;SR=0;TI=SMTPD_---.kU9uP5A_1798009101;
Received: from localhost.localdomain(mailfrom:wanglin@open-hieco.net fp:SMTPD_---.kU9uP5A_1798009101 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 23 Dec 2026 14:58:22 +0800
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
Subject: [PATCH 09/11] x86/amd_nb: Restrict the northbridge framework to AMD CPUs
Date: Wed, 23 Dec 2026 14:57:58 +0800
Message-ID: <20261223065800.470334-10-wanglin@open-hieco.net>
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

Clearing X86_FEATURE_ZEN on Hygon does not prevent AMD northbridge
initialization. It also allows early_is_amd_nb() to reach the legacy
AMD PCI ID lookup on Hygon.

Restrict both paths to AMD CPUs now that amd64_edac and ATL no
longer match Hygon.

Keep amd_get_mmconfig_range() available on Hygon. It reads the
MMCONFIG MSR independently of the northbridge cache.

Signed-off-by: Lin Wang <wanglin@open-hieco.net>
Reviewed-by: Yazen Ghannam <yazen.ghannam@amd.com>
---
 arch/x86/kernel/amd_nb.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/arch/x86/kernel/amd_nb.c b/arch/x86/kernel/amd_nb.c
index 11fc164cba21..e23230bfc44c 100644
--- a/arch/x86/kernel/amd_nb.c
+++ b/arch/x86/kernel/amd_nb.c
@@ -125,8 +125,7 @@ bool __init early_is_amd_nb(u32 device)
 	const struct pci_device_id *id;
 	u32 vendor = device & 0xffff;
 
-	if (boot_cpu_data.x86_vendor != X86_VENDOR_AMD &&
-	    boot_cpu_data.x86_vendor != X86_VENDOR_HYGON)
+	if (boot_cpu_data.x86_vendor != X86_VENDOR_AMD)
 		return false;
 
 	if (cpu_feature_enabled(X86_FEATURE_ZEN))
@@ -315,8 +314,7 @@ static __init void fix_erratum_688(void)
 
 static __init int init_amd_nbs(void)
 {
-	if (boot_cpu_data.x86_vendor != X86_VENDOR_AMD &&
-	    boot_cpu_data.x86_vendor != X86_VENDOR_HYGON)
+	if (boot_cpu_data.x86_vendor != X86_VENDOR_AMD)
 		return 0;
 
 	amd_cache_northbridges();
-- 
2.43.0

