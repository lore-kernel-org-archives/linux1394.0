Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009544;
	b=Qtc6GIB8jDeszcQS2+iJ48HWIiADuVTLGkCfgS+B0wOLale+hE+lA6IeHxu3lY5ZofQF
	 vv4hfoa8pP1wfihKveaD+LFFcS33N26CKUl6ziHOFsR6GtlRap1sXCiGIfjeO0Bv2/WPE
	 Y9xTqP6teU4lhx0eyoGzlxVXrZfSvw8jM2Ag8Q6BcmMDjeaHW0kZA9tJ35GQujmgF9U18
	 6o2bwqoQCNi6F+SOVyOw6Pq/ZbsNKzbuN7eKWQPFP/iWnjajUHgHzpdlqzf9x5v+6KbDE
	 +Dyz65SFEEue9xa1L0WeJFeDuup4+gHtTDsC5ObAkxdbXsWZylGQ0wGNtDbIm5igKPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009544;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=G2RxQH01lg7n73NgUqYBHClUCVVBqYWbGMw5i5w8ECU=;
	b=EGw3hHSIni1jc8hQ4HykeCkCHQf+6vb6mr4jQKeyhssobdFR6PwYvckDwc2DsJhIgOZU
	 r593kbO1ctw4m+jx1AJDnFug5Vl/3NDTPeLfvFGKvGzO/3kUPHo7Sj5DvDqO5KvGsKvtX
	 Wy+DblbMFG+Cn1W4tsalKw/TijMBPp8Jv2oZIy6w9xZMLjtRUqrxDDIkT/IlYAdDsGpk3
	 2UevWJIw/sTpgSX+EvG7nm1nlXVuqwmfBXSwkspzqNGTGsxRfu21fF2sHtmet7WPJzH6J
	 QAZB7c9lj2ptcVURxugEfzsR44MvMFtimJpbed888Ra7MxdPJKcnPdo/FlfbSfuXETQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J0FPjcm9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5D34606A690
	for <linux1394@lists.linux.dev>; Wed, 23 Dec 2026 07:05:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J0FPjcm9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 416471F000DA;
	Wed, 23 Dec 2026 07:05:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798009544;
	bh=G2RxQH01lg7n73NgUqYBHClUCVVBqYWbGMw5i5w8ECU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=J0FPjcm9zPQIDAFP0wktQOEX36IzS7HNomgp1knd/YNk5sbR2r02Ciw7Yse81HU9D
	 ldIHUYPLwVDu75HFdLl10KQjVJpoNb3WJHMIfvKN3OhTzbeumqCvIkaplvxgfKtfFb
	 CB0WGD9wl2murweSB2XKL6864pxt3bY6GXFwpl2Q+SfT1a6FBjA+/Tr/tqCLsIxHJp
	 vdUlVuPJ9V8rmnzIYMIecIZqHeJMqyslyGBjws0yKaEtLYK4ykwTt+slknNJKdnNS5
	 p8Ta1ypTvQLJg79sdvqdRafsjd0lai7DqPAIB3ibMqbXGeTgdnEMu6k8LQENtm1wL5
	 EGaqvEeJ8UAkA==
Message-ID: <sashiko-outbox-285688@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 01/11] x86/cpufeatures: Define X86_FEATURE_HYGON
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lin Wang" <wanglin@open-hieco.net>
Cc: linux1394@lists.linux.dev
In-Reply-To: <20261223065800.470334-2-wanglin@open-hieco.net>
References: <20261223065800.470334-1-wanglin@open-hieco.net>
 <20261223065800.470334-2-wanglin@open-hieco.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux1394@lists.linux.dev
List-Id: <linux1394.lists.linux.dev>
List-Post: <mailto:linux1394@lists.linux.dev>
List-Help: <mailto:linux1394+help@lists.linux.dev>
List-Subscribe: <mailto:linux1394+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux1394+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux1394+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 07:05:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] x86/cpufeatures: X86_FEATURE_HYGON duplicates X86_VENDOR_HYGON
--

commit 140eca11fb269ed2d1f8114d9d39d3b1544ded5a
Author: Lin Wang <wanglin@open-hieco.net>

x86/cpufeatures: Define X86_FEATURE_HYGON

This commit adds a synthetic X86_FEATURE_HYGON flag in word 7 of
arch/x86/include/asm/cpufeatures.h to identify Hygon processors.

> diff --git a/arch/x86/include/asm/cpufeatures.h b/arch/x86/include/asm/cp=
ufeatures.h
> index 303467a498b8d..e087823f01c1a 100644
> --- a/arch/x86/include/asm/cpufeatures.h
> +++ b/arch/x86/include/asm/cpufeatures.h
> @@ -212,6 +212,7 @@
>  #define X86_FEATURE_MBA			( 7*32+18) /* "mba" Memory Bandwidth Allocatio=
n */
>  #define X86_FEATURE_RSB_CTXSW		( 7*32+19) /* Fill RSB on context switche=
s */
>  #define X86_FEATURE_PERFMON_V2		( 7*32+20) /* "perfmon_v2" AMD Performan=
ce Monitoring Version 2 */
> +#define X86_FEATURE_HYGON		( 7*32+21) /* Hygon processor */
>  #define X86_FEATURE_USE_IBRS_FW		( 7*32+22) /* Use IBRS during runtime f=
irmware calls */
>  #define X86_FEATURE_SPEC_STORE_BYPASS_DISABLE	( 7*32+23) /* Disable Spec=
ulative Store Bypass. */
>  #define X86_FEATURE_LS_CFG_SSBD		( 7*32+24)  /* AMD SSBD implementation =
via LS_CFG MSR */

[Severity: Low]
Does Hygon need a vendor-wide X86_FEATURE_HYGON flag when X86_VENDOR_HYGON
already exists?

No other x86 CPU vendor has a vendor-level feature bit in cpufeatures.h;
synthetic flags such as X86_FEATURE_ZEN describe microarchitectures, while
vendor identity is checked via x86_vendor.  Defining X86_FEATURE_HYGON
consumes the last free bit in word 7 and duplicates X86_VENDOR_HYGON.

Most callers in this series are cold init or quirk paths like
acpi_processor_power_init_bm_check(), which already checks c->x86_vendor.
The only hot-path user, amd_set_core_ssb_state(), relies on per-core
MSR_AMD64_LS_CFG sharing, a Zen1-era quirk rather than a vendor property.

Cold paths could test X86_VENDOR_HYGON directly, using a behavior-specific
flag only if the context-switch path needs a fast check.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223065800.4703=
34-1-wanglin@open-hieco.net?part=3D1
