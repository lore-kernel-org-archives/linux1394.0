Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009104;
	b=MGQHgJk74vPnlg8JelP/u3L8W8pHZgxtaDvhWbuo0nq2/b/KhDxPYSr5xfwr/RGQ8k7+
	 MVmfdY+77/jiqvjq1i0leBssmkn3Q+mbLP3bSAecoWOOx9GO9mvrgK7MKngWcuOOnH1Jq
	 x6aHl+ZkBYvPU3JrkD14XFSY2X8sPD7sn5QB5eJ8uYYZIfzv3vfG+BVdiWTuvejjZZt7O
	 0D94/pqz5drAt0GjhrEtDWPXHJa2U3ivh/UiUaRbbwod6M23lHcwuifhJoLcrlzF+FzTA
	 69p47T9uv1CCy5xOCM3Ca/DsRxNnvvF16aHgq4ioUsIj6o7ODRaxRTEOfawnCIFgbAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009104;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=f+mx8bCIIkcG0TaaywfHwz0xKvZCYwA4aurG1cFzJcs=;
	b=HvDS6OsRdE+VYwB7ar0JjLFxk7SmbhOKy2hz1fYG8S/VL3JyYXd+ldIBxrr1VSYcmybc
	 QKtmUOa6PESM7hSUfoq9zzq1ws79r6BdlN9X0BUbHM5CPnm2hnTbHYP1si2aEfDkwvEuQ
	 cY/9TT3tRN1N/+qhF1f7Z8oLtW+P67jVL8blpKH5+4ziuzJomC6qaWzieiEJ4fzROnt8e
	 XBVR8eB0ybOVSDcg5v7SS70hNOQNipSzA15+DTxFeqwJ+Fa3w3G1hbgP0YmI/CUq6i441
	 /bnaZCR3GgIGBYwHohHe72AGRBqNTP52GXwuqB/cKP5HllwRJmLK+CkmwqZcmc+9fpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=open-hieco.net;
	spf=pass smtp.mailfrom=open-hieco.net;
	arc=none smtp.remote-ip=115.124.28.2
Received: from out28-2.mail.aliyun.com (out28-2.mail.aliyun.com [115.124.28.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D512F606A6A7
	for <linux1394@lists.linux.dev>; Wed, 23 Dec 2026 06:58:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D512F606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=open-hieco.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=open-hieco.net
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.1624288|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0178137-0.055241-0.926945;FP=3447617373796386515|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045038069;MF=wanglin@open-hieco.net;NM=1;PH=DS;RN=21;RT=21;SR=0;TI=SMTPD_---.kU9uP2g_1798009099;
Received: from localhost.localdomain(mailfrom:wanglin@open-hieco.net fp:SMTPD_---.kU9uP2g_1798009099 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 23 Dec 2026 14:58:20 +0800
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
Subject: [PATCH 07/11] EDAC/amd64: Stop matching Hygon CPUs
Date: Wed, 23 Dec 2026 14:57:56 +0800
Message-ID: <20261223065800.470334-8-wanglin@open-hieco.net>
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

amd64_edac depends on the AMD northbridge cache for its node count and
DF devices. That cache cannot represent the PCI layout and node IDs of
the Hygon models supported by the new node layer.

Remove the Hygon CPU match before restricting AMD northbridge
initialization to AMD CPUs.

This also removes DRAM ECC reporting through amd64_edac on older
Hygon systems with an AMD-compatible DF layout. Restoring that support
will require the Hygon node interfaces.

Signed-off-by: Lin Wang <wanglin@open-hieco.net>
Reviewed-by: Yazen Ghannam <yazen.ghannam@amd.com>
---
 drivers/edac/amd64_edac.c | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/drivers/edac/amd64_edac.c b/drivers/edac/amd64_edac.c
index 46398be43ac8..962da39615ad 100644
--- a/drivers/edac/amd64_edac.c
+++ b/drivers/edac/amd64_edac.c
@@ -3837,9 +3837,6 @@ static int per_family_init(struct amd64_pvt *pvt)
 		}
 		break;
 
-	case 0x18:
-		break;
-
 	case 0x19:
 		switch (pvt->model) {
 		case 0x00 ... 0x0f:
@@ -4101,7 +4098,6 @@ static const struct x86_cpu_id amd64_cpuids[] = {
 	X86_MATCH_VENDOR_FAM(AMD,	0x15, NULL),
 	X86_MATCH_VENDOR_FAM(AMD,	0x16, NULL),
 	X86_MATCH_VENDOR_FAM(AMD,	0x17, NULL),
-	X86_MATCH_VENDOR_FAM(HYGON,	0x18, NULL),
 	X86_MATCH_VENDOR_FAM(AMD,	0x19, NULL),
 	X86_MATCH_VENDOR_FAM(AMD,	0x1A, NULL),
 	{ }
-- 
2.43.0

