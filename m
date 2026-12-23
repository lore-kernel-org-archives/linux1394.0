Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009110;
	b=ZQub2+kW+YkHAV68K4cFPDWBzlnhOahcOgz71PBlU9PtAYIUWvZ5H/1Y6ZXaqYpKjy5l
	 mxYcKRjP4w43dU+H7Xt3/e2bGQp2kt468JPGovjwi2Kzl7wDaBWgrESNHddcukib3Pc28
	 Y2GhgYQ/r2irU8VxyuUG3f6YHglHqIRmhublybKq/4ni6JWB0QU5epkJfxU5622nQd6HP
	 2Uuz4PN3dMvBWDQMKex6nH/FYAKekXU8Y8gLCaej79UeZjz9NJLz0ZAmr88AASVnzYLn8
	 DF+Uj49SipXBgZPIjwIEdfXb3mG1LowaIKE7cuUh1xH1Y3RWCX/QO8APLCpHeEadLmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009110;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IyJUZLMNKdmav31uMkCnfpwbtK2x679DyPO7HIN1yj0=;
	b=p985pY4fBye30cD/uDkbZh7d0OiAAmbZSbwPYcGdejJXk6iVmj6feSbwuFDsqIIcL7Gz
	 sUcSX+2tpxOWtWp7IjJBiqyI2U2jWJrQVJu8whvtIIL6+YKJQNIjF8JPBd2TVc2I5Q/JC
	 cIo4fshLXde6P+39/wCK4YlmtndnDCmZapWYPiKx3y1Mz7WpZyZ5q9dx/dHcgq9IcZ4nk
	 OhHjiZ/ljrw86f+Q7fEvUNhGkwfDyKz86fXgqlGo+HXYep/KqfwF9nmSs109sYDF7OK2q
	 oWAF/GRBbvDDt5+HvPQTPb3EgtxEL6y5r+6I7rfqbUtNs244gkqmKMXwBuF4oPKwRrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=open-hieco.net;
	spf=pass smtp.mailfrom=open-hieco.net;
	arc=none smtp.remote-ip=115.124.28.52
Received: from out28-52.mail.aliyun.com (out28-52.mail.aliyun.com [115.124.28.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 163F4606A6BD
	for <linux1394@lists.linux.dev>; Wed, 23 Dec 2026 06:58:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 163F4606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=open-hieco.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=open-hieco.net
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07436836|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0111283-0.000878232-0.987993;FP=9477095580964031755|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037028158;MF=wanglin@open-hieco.net;NM=1;PH=DS;RN=21;RT=21;SR=0;TI=SMTPD_---.kU9uP1a_1798009097;
Received: from localhost.localdomain(mailfrom:wanglin@open-hieco.net fp:SMTPD_---.kU9uP1a_1798009097 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 23 Dec 2026 14:58:19 +0800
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
Subject: [PATCH 06/11] x86/cpu/hygon: Report the previous reset reason
Date: Wed, 23 Dec 2026 14:57:55 +0800
Message-ID: <20261223065800.470334-7-wanglin@open-hieco.net>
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

From: Mouse Zhang <zhangzihao@hieco.com.cn>

Hygon and AMD report reset causes at PMx0C0, but the bits do not all
have the same meaning. Bit 28 records HangReset on Hygon and has no
entry in the AMD reason table.

Both decoders clear latched status by writing back the value read.
Select the Hygon decoder with X86_FEATURE_HYGON so it takes over when
Hygon stops setting X86_FEATURE_ZEN.

Report the raw register value even if no reason bit is set. Ignore
an all-ones read and skip guests.

Signed-off-by: Mouse Zhang <zhangzihao@hieco.com.cn>
Signed-off-by: Lin Wang <wanglin@open-hieco.net>
---
 arch/x86/kernel/cpu/hygon.c | 70 +++++++++++++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)

diff --git a/arch/x86/kernel/cpu/hygon.c b/arch/x86/kernel/cpu/hygon.c
index 71ead3a408f2..0e0ada26947f 100644
--- a/arch/x86/kernel/cpu/hygon.c
+++ b/arch/x86/kernel/cpu/hygon.c
@@ -6,7 +6,9 @@
  *
  * Author: Pu Wen <puwen@hygon.cn>
  */
+#include <linux/bitops.h>
 #include <linux/io.h>
+#include <linux/platform_data/x86/amd-fch.h>
 
 #include <asm/apic.h>
 #include <asm/cpu.h>
@@ -21,6 +23,8 @@
 
 #include "cpu.h"
 
+#define S5_RESET_STATUS_MASK	0x176f03ff
+
 #ifdef CONFIG_NUMA
 /*
  * To workaround broken NUMA config.  Read the comment in
@@ -291,6 +295,72 @@ static void cpu_detect_tlb_hygon(struct cpuinfo_x86 *c)
 	tlb_lli_4m = tlb_lli_2m >> 1;
 }
 
+static const char * const s5_reset_reason_txt[] __initconst = {
+	[0]	= "ThermalTrip event occurred",
+	[1]	= "power button was pressed for 4 seconds",
+	[2]	= "shutdown event occurred",
+	[3]	= "ThermalTripFromTemp event occurred",
+	[4]	= "remote ASF power off command was received",
+	[5]	= "ShutDownFan0 event occurred",
+	[6]	= "ShutDownFan1 event occurred",
+	[7]	= "ShutDownFan2 event occurred",
+	[8]	= "ShutDownFan3 event occurred",
+	[9]	= "internal ThermalTrip event occurred",
+	[16]	= "user reset event occurred",
+	[17]	= "software issued PCI reset",
+	[18]	= "INIT event from reset control register 0xCF9",
+	[19]	= "PCI reset from reset control register 0xCF9",
+	[21]	= "ACPI power state transition occurred",
+	[22]	= "keyboard reset pin KB_RST_L was tripped",
+	[24]	= "system failed to boot before failed boot timer expired",
+	[25]	= "hardware watchdog timer expired",
+	[26]	= "remote ASF reset command was received",
+	[28]	= "HangReset event occurred",
+};
+
+static int __init print_s5_reset_status(void)
+{
+	void __iomem *addr;
+	u32 value, status;
+	int i;
+
+	if (!cpu_feature_enabled(X86_FEATURE_HYGON) ||
+	    cpu_feature_enabled(X86_FEATURE_HYPERVISOR))
+		return 0;
+
+	addr = ioremap(FCH_PM_BASE + FCH_PM_S5_RESET_STATUS, sizeof(value));
+	if (!addr)
+		return 0;
+
+	value = ioread32(addr);
+	if (value == U32_MAX) {
+		iounmap(addr);
+		return 0;
+	}
+
+	/* Write back the value read to clear the latched status bits. */
+	iowrite32(value, addr);
+	iounmap(addr);
+
+	pr_info("x86/hygon: PMx0C0 [S5/Reset Status] (S5ResetStat): 0x%08x\n",
+		value);
+
+	status = value & S5_RESET_STATUS_MASK;
+	if (!status)
+		return 0;
+
+	for (i = 0; i < ARRAY_SIZE(s5_reset_reason_txt); i++) {
+		if (!(status & BIT(i)) || !s5_reset_reason_txt[i])
+			continue;
+
+		pr_info("x86/hygon: Previous system reset reason [0x%08x]: %s\n",
+			value, s5_reset_reason_txt[i]);
+	}
+
+	return 0;
+}
+late_initcall(print_s5_reset_status);
+
 static const struct cpu_dev hygon_cpu_dev = {
 	.c_vendor	= "Hygon",
 	.c_ident	= { "HygonGenuine" },
-- 
2.43.0

