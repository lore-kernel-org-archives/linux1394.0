Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009102;
	b=faBvr/FxMKvhAvOTch9xFTyJ4qu/c8P/SzZEVX3QQvBCfIjCULwSlghuqTX1XHbuFG6Q
	 RG23U7no0ygxTDo3dExkh2SlvMvuMbvHNMFEt/4v9YbfBMpvB2RFAZ7yOAz8crlCj3h7+
	 gRwtENhlWR/VwYolxbJ+G3icLabEFV7BxaUnjDR4ek0sHG4qH1HaGrDwmbIDyA4YH0urn
	 MnM/xYhp8ARKjW/oxp2kS/A7TrA6NBeBD4S5fgJhBvn7HfV1kqjOO2UUbS0hHpZd5kR6e
	 KGTRrRycSB8sMmeeNyqCFclRrXkgTf/F0rr+TWctdWuZ7vycKCGLNY3D47EF1mOoS7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009102;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qqsZa95cFRk6YoAdJbEIF0MUU6jfJYWl5gA530F3E7U=;
	b=ZSO+dGX+Q6iqHi4M/bgjEP0KXLdUb5eRtxkGAOXn/W2uVf1FCU2nTaWn0b8B0gTjTMnb
	 CkouFqQbxoKeeCKz4RF2tn8HAMUh/Qdf8Bx+PkKMIJ2nG0j4tsGidKRwHES8D9uscwE6B
	 KovS8SBIRvvGa/YM5T7nsGHc9DpTfBP4VDcUAERIgasSAyeBLd4nthzx+qAECvsITA734
	 afB3uUq5O3k09TM2hrFVba6HjfoSEAADpGYMrbF7nk9dLloh9gyuz8QVfcW/w7sd0unCf
	 DLzWe0/698RIKmhXbJrqC+/a8Br8Z4loNZJ0nqK6Nk6rN88eiv4c0ZMI5FeEQRRII0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=open-hieco.net;
	spf=pass smtp.mailfrom=open-hieco.net;
	arc=none smtp.remote-ip=115.124.28.51
Received: from out28-51.mail.aliyun.com (out28-51.mail.aliyun.com [115.124.28.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81175606A33A
	for <linux1394@lists.linux.dev>; Wed, 23 Dec 2026 06:58:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81175606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=open-hieco.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=open-hieco.net
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.1748756|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.0219156-0.000968455-0.977116;FP=2945197403885022851|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034254;MF=wanglin@open-hieco.net;NM=1;PH=DS;RN=21;RT=21;SR=0;TI=SMTPD_---.kU9uP0K_1798009096;
Received: from localhost.localdomain(mailfrom:wanglin@open-hieco.net fp:SMTPD_---.kU9uP0K_1798009096 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 23 Dec 2026 14:58:17 +0800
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
Subject: [PATCH 05/11] firewire: ohci: Preserve the cycle-timer workaround on Hygon
Date: Wed, 23 Dec 2026 14:57:54 +0800
Message-ID: <20261223065800.470334-6-wanglin@open-hieco.net>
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

Reading the cycle timer on VIA VT630x controllers behind ASMedia
ASM1083/1085 bridges can cause unexpected reboots on some AMD
Ryzen systems. The Zen flag extends this workaround to Hygon.

Keep the workaround on Hygon when it stops setting the Zen flag.

Signed-off-by: Lin Wang <wanglin@open-hieco.net>
---
 drivers/firewire/ohci.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/drivers/firewire/ohci.c b/drivers/firewire/ohci.c
index 2b4452b3ac70..c6f1649797ea 100644
--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -311,12 +311,12 @@ static bool has_reboot_by_cycle_timer_read_quirk(const struct fw_ohci *ohci)
 
 #define PCI_DEVICE_ID_ASMEDIA_ASM108X	0x1080
 
-static bool detect_vt630x_with_asm1083_on_amd_ryzen_machine(const struct pci_dev *pdev)
+static bool detect_vt630x_with_asm1083_quirk(const struct pci_dev *pdev)
 {
 	const struct pci_dev *pcie_to_pci_bridge;
 
-	// Detect any type of AMD Ryzen machine.
-	if (!cpu_feature_enabled(X86_FEATURE_ZEN))
+	if (!cpu_feature_enabled(X86_FEATURE_ZEN) &&
+	    !cpu_feature_enabled(X86_FEATURE_HYGON))
 		return false;
 
 	// Detect VIA VT6306/6307/6308.
@@ -337,7 +337,10 @@ static bool detect_vt630x_with_asm1083_on_amd_ryzen_machine(const struct pci_dev
 
 #else
 #define has_reboot_by_cycle_timer_read_quirk(ohci) false
-#define detect_vt630x_with_asm1083_on_amd_ryzen_machine(pdev)	false
+static inline bool detect_vt630x_with_asm1083_quirk(const struct pci_dev *pdev)
+{
+	return false;
+}
 #endif
 
 /* In case of multiple matches in ohci_quirks[], only the first one is used. */
@@ -3752,7 +3755,7 @@ static int pci_probe(struct pci_dev *dev,
 	if (param_quirks)
 		ohci->quirks = param_quirks;
 
-	if (detect_vt630x_with_asm1083_on_amd_ryzen_machine(dev))
+	if (detect_vt630x_with_asm1083_quirk(dev))
 		ohci->quirks |= QUIRK_REBOOT_BY_CYCLE_TIMER_READ;
 
 	/*
-- 
2.43.0

