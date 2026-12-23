Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009099;
	b=fHvn5kL0fg2W6Pu1r1hOfmOU92ZvumXuR/UAtY7mMEetQRr8wZ37/0rIPE4rXl2TBB76
	 48FLlriyTbMXe8XiEYm3lJ5DAD9++QjFZjxsoSfEJCKvJSySkwrLcCYLZCWXPzKDANYO5
	 QE1RFwy7ie/1pCUa4ECjNLKqPsB621QbCumuRRVS5yKT87XbNpyzbYw9kVOZVNjnpojhi
	 eLTOCASnuJQ+mOwJLLoxggmMJjgUdGparXs0B41wPwouoSCOFSvOMGwP85ZTiMNW4oUZi
	 KSAIJQnNZhEIAZG7Vi5veuSnYOgy+v+Ut/hwDU3L6u/KQLW5/9DJ6SMRyD5YcEcJo9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009099;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DkJucOUjOhEJ8hL+VbeEK1BxE8MQj5VmB/727TvF07I=;
	b=pqbownrhAgex3zVaytTrnGg+NxpFC9mclvqfi7ezorTB4awU/L23epTBoWxTIwjhWLik
	 0oKIAL3K4zYNVmRMG8mQpMwq1cwMyJuVfNuXGA4EjpX7KkrzopjofRRUxinvfpCr1FSoz
	 JwVgV+RAjOsw6xtP6Pyvtzy2t4DF1DjlRv7MBT9rNlO/ANU3SGDhwhYMksBoCNhZXfvNZ
	 N6F+2za9vb2dVIxEcehsdig70FmANQun78/P95MAf2EBJCX8iRQN8IOzHH8jE8v83Qg7h
	 IwSlmsjI5wvXDgWD4appZY0X+jo5RO80jqBtateqMy3xkwJ7PN3YJdifBiePKCWjSkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=open-hieco.net;
	spf=pass smtp.mailfrom=open-hieco.net;
	arc=none smtp.remote-ip=115.124.28.193
Received: from out28-193.mail.aliyun.com (out28-193.mail.aliyun.com [115.124.28.193])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7B6A606A31A
	for <linux1394@lists.linux.dev>; Wed, 23 Dec 2026 06:58:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7B6A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=open-hieco.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=open-hieco.net
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.3265696|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0784222-0.00544362-0.916134;FP=2561323680004573641|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045139068;MF=wanglin@open-hieco.net;NM=1;PH=DS;RN=21;RT=21;SR=0;TI=SMTPD_---.kU9uOx-_1798009091;
Received: from localhost.localdomain(mailfrom:wanglin@open-hieco.net fp:SMTPD_---.kU9uOx-_1798009091 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 23 Dec 2026 14:58:12 +0800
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
Subject: [PATCH 01/11] x86/cpufeatures: Define X86_FEATURE_HYGON
Date: Wed, 23 Dec 2026 14:57:50 +0800
Message-ID: <20261223065800.470334-2-wanglin@open-hieco.net>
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

Hygon CPUs share the Zen flag with AMD CPUs. Some users of that flag
rely on CPU behavior common to both vendors, while others assume an
AMD platform.

Define a separate CPU flag so the shared code can identify Hygon
before init_hygon() stops setting X86_FEATURE_ZEN.

Signed-off-by: Lin Wang <wanglin@open-hieco.net>
---
 arch/x86/include/asm/cpufeatures.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/x86/include/asm/cpufeatures.h b/arch/x86/include/asm/cpufeatures.h
index 303467a498b8..e087823f01c1 100644
--- a/arch/x86/include/asm/cpufeatures.h
+++ b/arch/x86/include/asm/cpufeatures.h
@@ -212,6 +212,7 @@
 #define X86_FEATURE_MBA			( 7*32+18) /* "mba" Memory Bandwidth Allocation */
 #define X86_FEATURE_RSB_CTXSW		( 7*32+19) /* Fill RSB on context switches */
 #define X86_FEATURE_PERFMON_V2		( 7*32+20) /* "perfmon_v2" AMD Performance Monitoring Version 2 */
+#define X86_FEATURE_HYGON		( 7*32+21) /* Hygon processor */
 #define X86_FEATURE_USE_IBRS_FW		( 7*32+22) /* Use IBRS during runtime firmware calls */
 #define X86_FEATURE_SPEC_STORE_BYPASS_DISABLE	( 7*32+23) /* Disable Speculative Store Bypass. */
 #define X86_FEATURE_LS_CFG_SSBD		( 7*32+24)  /* AMD SSBD implementation via LS_CFG MSR */
-- 
2.43.0

