Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009107;
	b=qaH4ep7l6CuJEL9T9I7xRKmIVBjl8OzHkeGviZqSALmLNJlBiG5XLPSm7tMmADBhE00L
	 hjokkrPsd79AxNTD6KOuQrFeO39k//jLDuEr05lGmCM4Ka1wyIuZDHr0ZQK22mV59udeI
	 wqsXlq8Ur+glOgZgV5i/8mLPoOeJzXcVi4eIZFkBbfjAid46EkCdE3hQSHVp2Zg0xlAcE
	 brw18U5qCJoM3qo0o2n6/IrlHzlFmdmdH3G08D92YoW/KDPJStTjpUUS3LO0CDIs96aV8
	 3+E1gbKQFE3VQbrmGlakx2vgwmHXray8WUKACH5/sz93rwdG5wdk5dTjRCtRx6LcMBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009107;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QcpPwN3U/Q//znO5VeGZSSNHtSNd6xY3MD0SivDBijU=;
	b=DHSVT1KsvXEpLtKnS/reCU7S0ITtI4WaaeRBC/s42ecORGsBs9KmVPVCi42LoNX1/q5H
	 49XkCEWsovhErT1iQ8l+aamnx0EhtvdHlfyT9GTr9zakeC6ABktNBe9W3ktrZYHBrfelA
	 H4LcvcVgF4cPDZwMaMODgP42+Fnap57hqk1pqU2haFji7iJqgrBnEnDB+93dGdREDg2fI
	 DDn+IyMvOEyj7+ZcqC1dWK/twAKgr8aRgRtHmLA+LnWZkYMLDV8R+DxGHFNmfvGqQVDsp
	 tn5H9eNqTon6DS8SVLsWY9SqWAJKLZI2k/8QamWHvi95YynNH0zL2qnh7OcwOt7YmPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=open-hieco.net;
	spf=pass smtp.mailfrom=open-hieco.net;
	arc=none smtp.remote-ip=115.124.28.50
Received: from out28-50.mail.aliyun.com (out28-50.mail.aliyun.com [115.124.28.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D3D3606A680
	for <linux1394@lists.linux.dev>; Wed, 23 Dec 2026 06:58:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D3D3606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=open-hieco.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=open-hieco.net
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.409682|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.00323995-0.00153095-0.995229;FP=2849780470243755067|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037071049;MF=wanglin@open-hieco.net;NM=1;PH=DS;RN=21;RT=21;SR=0;TI=SMTPD_---.kU9uOzY_1798009094;
Received: from localhost.localdomain(mailfrom:wanglin@open-hieco.net fp:SMTPD_---.kU9uOzY_1798009094 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 23 Dec 2026 14:58:15 +0800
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
Subject: [PATCH 03/11] ACPI: Preserve existing policies on Hygon
Date: Wed, 23 Dec 2026 14:57:52 +0800
Message-ID: <20261223065800.470334-4-wanglin@open-hieco.net>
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

On Hygon, ACPI uses the Zen flag to select C3 bus-master handling and
the PS/2 IRQ override policy. It also uses the flag to force storage D3
when the FADT advertises low-power S0 idle.

Match Hygon explicitly so these policies no longer depend on Hygon
setting the Zen flag.

Signed-off-by: Lin Wang <wanglin@open-hieco.net>
---
 arch/x86/kernel/acpi/cstate.c | 3 ++-
 drivers/acpi/resource.c       | 2 +-
 drivers/acpi/x86/utils.c      | 3 ++-
 3 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/arch/x86/kernel/acpi/cstate.c b/arch/x86/kernel/acpi/cstate.c
index 0281703da5e2..99d8ac5c31f3 100644
--- a/arch/x86/kernel/acpi/cstate.c
+++ b/arch/x86/kernel/acpi/cstate.c
@@ -89,7 +89,8 @@ void acpi_processor_power_init_bm_check(struct acpi_processor_flags *flags,
 		 */
 		flags->bm_control = 0;
 	}
-	if (cpu_feature_enabled(X86_FEATURE_ZEN)) {
+	if (cpu_feature_enabled(X86_FEATURE_ZEN) ||
+	    cpu_feature_enabled(X86_FEATURE_HYGON)) {
 		/*
 		 * For all AMD Zen or newer CPUs that support C3, caches
 		 * should not be flushed by software while entering C3
diff --git a/drivers/acpi/resource.c b/drivers/acpi/resource.c
index 2df99406a420..f6a61b003719 100644
--- a/drivers/acpi/resource.c
+++ b/drivers/acpi/resource.c
@@ -770,7 +770,7 @@ static bool acpi_dev_irq_override(u32 gsi, u8 triggering, u8 polarity,
 	 * this override breaks active low IRQs on AMD Ryzen 6000 and
 	 * newer systems. Skip it.
 	 */
-	if (boot_cpu_has(X86_FEATURE_ZEN))
+	if (boot_cpu_has(X86_FEATURE_ZEN) || boot_cpu_has(X86_FEATURE_HYGON))
 		return false;
 #endif
 
diff --git a/drivers/acpi/x86/utils.c b/drivers/acpi/x86/utils.c
index b6ef5dfb662a..56350ae0cf11 100644
--- a/drivers/acpi/x86/utils.c
+++ b/drivers/acpi/x86/utils.c
@@ -247,7 +247,8 @@ bool acpi_device_override_status(struct acpi_device *adev, unsigned long long *s
  */
 bool force_storage_d3(void)
 {
-	if (!cpu_feature_enabled(X86_FEATURE_ZEN))
+	if (!cpu_feature_enabled(X86_FEATURE_ZEN) &&
+	    !cpu_feature_enabled(X86_FEATURE_HYGON))
 		return false;
 	return acpi_gbl_FADT.flags & ACPI_FADT_LOW_POWER_S0;
 }
-- 
2.43.0

