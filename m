Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009102;
	b=g+fcvz5F4iKquY6rQoxBQYjh0n4tAkS8q+jSyNQNPTZQlCGlMStnA4d3OGcNwsicx2XD
	 WeSMNjK3sJDL1VQuQSNrYrUdP7diU9xbaC3bLzwo9MkPS0s4+Jab1tiNRwykNNzaTQId6
	 rQfcDweWA1U5jbfme6oKyPtL3E6A3u6LAYio1R57onsWMmegeKPPW9B3pZv5H8peNVL9r
	 3355mqTch9wjfZRa6HZ8CmVeIY4fQcV6mOymaQPQhxb9PGTeMKgpa2HzTJ8ldY16xSb6R
	 0EqGUjVw1Hl691OxgLThJN/ikeP4q5FoCMcQwGTLWhEmxIyCEsOuARrGO1lJsEsdu8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009102;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2ygy7cb1gPLuopP6KMBPo9GHcWCZhgldAAVm5tSPqAs=;
	b=4kgzES2BliAb9egF3V+oaL2PVInXCTW7e5qjWuOVGa5VueRgOql5SqLkWpgbyoOFFQ91
	 pKiIkO1haLxiJJwEDUqzxzfN0tlo0iZrZJXDtL7POyoqHAk7Lo8F75iKSJ4svsXSJ0m74
	 O0m3qhPUe9wLaC4pF/xXXAkpwwqAhrnlS1mHWmim49tXPcf+n2sMphLxr5jH8fVhh0IIE
	 wQXQ9MPsoZDOUSo57Qh9BITerSx+qG6FZkf16JvQ+nTx8+/l6wwyeobTphB7Ya3K+jed8
	 /7hWA1WDgQNo6Fet/7yJ8t2BXhTX8f4kcZvLha5plMAi8nptgBA+auy0JZuVQQsxmtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=open-hieco.net;
	spf=pass smtp.mailfrom=open-hieco.net;
	arc=none smtp.remote-ip=115.124.28.148
Received: from out28-148.mail.aliyun.com (out28-148.mail.aliyun.com [115.124.28.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54F98606A31A
	for <linux1394@lists.linux.dev>; Wed, 23 Dec 2026 06:58:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54F98606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=open-hieco.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=open-hieco.net
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.1546244|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.00974713-0.0108375-0.979415;FP=2652306596636077187|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045023102;MF=wanglin@open-hieco.net;NM=1;PH=DS;RN=21;RT=21;SR=0;TI=SMTPD_---.kU9uP.7_1798009095;
Received: from localhost.localdomain(mailfrom:wanglin@open-hieco.net fp:SMTPD_---.kU9uP.7_1798009095 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 23 Dec 2026 14:58:16 +0800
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
Subject: [PATCH 04/11] Bluetooth: btusb: Preserve the wakeup workaround on Hygon
Date: Wed, 23 Dec 2026 14:57:53 +0800
Message-ID: <20261223065800.470334-5-wanglin@open-hieco.net>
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

On Hygon, the Zen flag enables the wakeup quirk for MT7922 and
MT7925 devices connected directly to a USB root hub. The quirk
prevents autosuspend when remote wakeup is required.

Match Hygon explicitly to retain this behavior when Hygon stops
setting the Zen flag.

Signed-off-by: Lin Wang <wanglin@open-hieco.net>
---
 drivers/bluetooth/btusb_main.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_main.c
index 3da24026a4c2..24d4f7f819f3 100644
--- a/drivers/bluetooth/btusb_main.c
+++ b/drivers/bluetooth/btusb_main.c
@@ -3159,10 +3159,10 @@ static int btusb_send_frame_mtk(struct hci_dev *hdev, struct sk_buff *skb)
 	}
 }
 
-static inline bool platform_is_ryzen(void)
+static inline bool platform_has_wakeup_quirk(void)
 {
 #ifdef CONFIG_X86
-	return boot_cpu_has(X86_FEATURE_ZEN);
+	return boot_cpu_has(X86_FEATURE_ZEN) || boot_cpu_has(X86_FEATURE_HYGON);
 #else
 	return false;
 #endif
@@ -3208,8 +3208,8 @@ static int btusb_mtk_setup(struct hci_dev *hdev)
 		 *
 		 * Their popularity on other platforms is unclear. While there
 		 * is still a chance that the quirk may exist on other
-		 * platforms, be cautious and only apply the quirk to direct
-		 * children of Ryzen platforms's root hubs for the time being.
+		 * platforms, limit the quirk to devices attached directly to a
+		 * root hub on AMD Zen or Hygon systems.
 		 *
 		 * In most cases the root hub is on the SoC or PCH, which needs
 		 * the quirk. Unfortunately, this can't distinguish root hubs on
@@ -3222,7 +3222,7 @@ static int btusb_mtk_setup(struct hci_dev *hdev)
 		 * Theoretically, we could retrieve the root hub's PCI vendor ID
 		 * with some hierarchy magic, but that's too intrusive...
 		 */
-		if (platform_is_ryzen() && is_direct_child_of_root_hub(data->udev))
+		if (platform_has_wakeup_quirk() && is_direct_child_of_root_hub(data->udev))
 			set_bit(BTUSB_WAKEUP_BROKEN, &data->flags);
 		break;
 	case 0x7663:
-- 
2.43.0

