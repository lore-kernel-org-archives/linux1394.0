Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.103
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009101;
	b=KhFep9xKi8pJtKP7D9bkxXfkyPDaWmdC44m1HNNyLjzt9LfPciGj/7gxq5nKFZbxnEof
	 PeNgw6RTKib+/9IAyTRwMvUGMfXHdkEBy59t0LzTK2QwoOHFQ2wGxfMmpxlqZlNvoeeln
	 2i9F0C2jkyjqfjfZLSXIEEoDj4J38Vqrv7erlEwGBDTAA6NNCC9dYtJdlto0UAHzOQbW0
	 Tu039h50JxfG3RHhraqAhWIQQ2yYXcQSVfd1fl2rbO0yYJ0OmCvIEz+nd++GUH/Bo33rq
	 tAHFHwF0JN0GGq+XTpXZq8U0R8SiixUMYogLJCu5q85yrS7pQfrGaY0tC+axMDUKUbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009101;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=gT3iSROczVDjTjYy1Up4Fbhov1FN9vwV03aAwaJyJKw=;
	b=hv17XMGu2MM+qTUI8rCt+ios3p3NgeeFYaVxTWoQtUbuBUuSCVU9ruWR8HU1WdtX48Tb
	 CzRv1DNNRcm3T8qjZAMb2nlt7wBP9CJHU6NPBO9javbSWeMZektJbpYAMMGjeKBZ+/4jB
	 oMAja4CVQMIJtA3vApjPjf87ZXiDgGe8RvunqlDT8GxGIh5nvz/g3L8mfGq2CQ6f6mhwp
	 5gHHlCwCqdAQfImhu5Xhb00mEioW8rHvvA9ZuiX2EXQ4Vo5zzi2yfpjLGChWL9KnOxIvZ
	 RCHFnxJ7EQE1UtfV5srUkWaHnAbT64LfP5GHwIYgfu4hJQmEAkz5D0e9nTA/BfUR43w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=open-hieco.net;
	spf=pass smtp.mailfrom=open-hieco.net;
	arc=none smtp.remote-ip=115.124.28.103
Received: from out28-103.mail.aliyun.com (out28-103.mail.aliyun.com [115.124.28.103])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01559606A68A
	for <linux1394@lists.linux.dev>; Wed, 23 Dec 2026 06:58:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01559606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=open-hieco.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=open-hieco.net
X-Alimail-AntiSpam:AC=SUSPECT;BC=0.6081725|-1;BR=01201311R541b1;CH=blue;DM=|SUSPECT|false|;DS=CONTINUE|ham_system_inform|0.00355165-0.000568858-0.995879;FP=6993079186503853520|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037033194;MF=wanglin@open-hieco.net;NM=1;PH=DS;RN=21;RT=21;SR=0;TI=SMTPD_---.kU9uOps_1798009084;
Received: from localhost.localdomain(mailfrom:wanglin@open-hieco.net fp:SMTPD_---.kU9uOps_1798009084 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 23 Dec 2026 14:58:10 +0800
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
Subject: [PATCH 00/11] x86/cpu: Replace X86_FEATURE_ZEN with X86_FEATURE_HYGON on Hygon
Date: Wed, 23 Dec 2026 14:57:49 +0800
Message-ID: <20261223065800.470334-1-wanglin@open-hieco.net>
X-Mailer: git-send-email 2.43.0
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

The kernel has set X86_FEATURE_ZEN on Hygon since Hygon CPU support
was first added. This lets Hygon share code with AMD Zen CPUs, but
it also selects AMD platform code such as SMN initialization.

Switch Hygon to X86_FEATURE_HYGON while preserving the existing SSBD
handling, ACPI policies and device workarounds. Use a Hygon-specific
decoder for the S5 reset status register.

Clearing X86_FEATURE_ZEN alone prevents AMD SMN initialization on
Hygon, but amd64_edac and AMD ATL can still match Hygon CPUs. This
series therefore includes the EDAC, ATL, northbridge and SMN changes
from the Hygon node series [1].

On older Hygon systems with an AMD-compatible DF layout, amd64_edac
and AMD ATL no longer initialize. This series does not provide a
replacement for either.

[1] https://lore.kernel.org/20261029053313.46323-1-wanglin@open-hieco.net
Link: https://lore.kernel.org/20261113050924.GDavabhDniAGJMUgtH@fat_crate.local

Lin Wang (10):
  x86/cpufeatures: Define X86_FEATURE_HYGON
  x86/bugs: Preserve shared-core SSBD handling on Hygon
  ACPI: Preserve existing policies on Hygon
  Bluetooth: btusb: Preserve the wakeup workaround on Hygon
  firewire: ohci: Preserve the cycle-timer workaround on Hygon
  EDAC/amd64: Stop matching Hygon CPUs
  RAS/AMD/ATL: Match AMD CPUs only
  x86/amd_nb: Restrict the northbridge framework to AMD CPUs
  x86/cpu/hygon: Use X86_FEATURE_HYGON instead of X86_FEATURE_ZEN
  x86/amd_node: Limit SMN root discovery to AMD devices

Mouse Zhang (1):
  x86/cpu/hygon: Report the previous reset reason

 arch/x86/include/asm/cpufeatures.h |  1 +
 arch/x86/kernel/acpi/cstate.c      |  3 +-
 arch/x86/kernel/amd_nb.c           |  6 +--
 arch/x86/kernel/amd_node.c         |  3 +-
 arch/x86/kernel/cpu/hygon.c        | 72 +++++++++++++++++++++++++++++-
 arch/x86/kernel/process.c          |  3 +-
 drivers/acpi/resource.c            |  2 +-
 drivers/acpi/x86/utils.c           |  3 +-
 drivers/bluetooth/btusb_main.c     | 10 ++---
 drivers/edac/amd64_edac.c          |  4 --
 drivers/firewire/ohci.c            | 13 +++---
 drivers/ras/amd/atl/core.c         |  9 ++--
 12 files changed, 99 insertions(+), 30 deletions(-)

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.43.0

