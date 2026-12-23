Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009115;
	b=CS6+whv2Wsbcz1+t1AaBRAyhd9Rg0C6jrextYR3BHSFJOovHFxlk2+hN8nF7C6+O+2ef
	 RDPUA+qK+Y9ATkmX5llTk6FKAcPyodvZ0dl6qRxU+n3m4dniQbVkg4E2MBe0Opre1IbWR
	 qMWdqlS7HXi9qwCJDsL2AhvK9jOQYeopYjvT1oqVHxf5tEMyY3X48w2KE881OAefjuGkh
	 uf1ybfJWfp8fuM+Wcg4W1nkH6RvTn/cz/bqTNL0xo4hLbwSgUUfalcv/lDpBhP3jEftxg
	 p97ppK8pzmKVe2NCNDIctjVFeXBrnyicnbh++odBwjIKNNnGEGzHBSh+UM4jrS+9kTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009115;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0cfpKDg8+vBi7WdSakTpIJDTFzc9bQL3xBYLmZgtLKE=;
	b=u+JhY+PF0fGxJFOyyQu9h5pG28wmKJZd4uKrt2Kuc6PDD45bI5RXhG8IeZ7cU49fj3Nr
	 NHfQYgQeV94lM+DQ8k7fuvUHBvtkOgqsZDP84Gkxt+SyVTKWwoYrOvpiAUy/XZ64brAkv
	 eQZTnca7/n6IWh9H1lAqU+ZkE2pn8Gkdac03a6M6FM82zd416clfcBSa15bBKwPU64ZsF
	 y5jJv7OH8WJN5wrBQ4ZOGwuNC3L8W3IOkzRP4Hx46gH3Nv/MsxcGUoD1TXfAHQ4GTz1uz
	 uh6rCoivS7ip7CDmQXyGdIULmHQtcF/3T57yiZgsfQS2u8v6fWoK0uf6LEiCpX046+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=open-hieco.net;
	spf=pass smtp.mailfrom=open-hieco.net;
	arc=none smtp.remote-ip=115.124.28.49
Received: from out28-49.mail.aliyun.com (out28-49.mail.aliyun.com [115.124.28.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A28A1606A6A2
	for <linux1394@lists.linux.dev>; Wed, 23 Dec 2026 06:58:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A28A1606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=open-hieco.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=open-hieco.net
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.2349804|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0123915-0.00104607-0.986562;FP=7046805533467951310|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037033194;MF=wanglin@open-hieco.net;NM=1;PH=DS;RN=21;RT=21;SR=0;TI=SMTPD_---.kU9uP7X_1798009104;
Received: from localhost.localdomain(mailfrom:wanglin@open-hieco.net fp:SMTPD_---.kU9uP7X_1798009104 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 23 Dec 2026 14:58:25 +0800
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
Subject: [PATCH 11/11] x86/amd_node: Limit SMN root discovery to AMD devices
Date: Wed, 23 Dec 2026 14:58:00 +0800
Message-ID: <20261223065800.470334-12-wanglin@open-hieco.net>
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

Hygon CPUs no longer set X86_FEATURE_ZEN, so amd_smn_init() skips
them. There is no reason for the AMD root search to claim Hygon
host bridges.

Signed-off-by: Lin Wang <wanglin@open-hieco.net>
---
 arch/x86/kernel/amd_node.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/arch/x86/kernel/amd_node.c b/arch/x86/kernel/amd_node.c
index b7926ba3610a..cb171a7e69e3 100644
--- a/arch/x86/kernel/amd_node.c
+++ b/arch/x86/kernel/amd_node.c
@@ -229,8 +229,7 @@ static struct pci_dev *get_next_root(struct pci_dev *root)
 		if (root->devfn)
 			continue;
 
-		if (root->vendor != PCI_VENDOR_ID_AMD &&
-		    root->vendor != PCI_VENDOR_ID_HYGON)
+		if (root->vendor != PCI_VENDOR_ID_AMD)
 			continue;
 
 		break;
-- 
2.43.0

