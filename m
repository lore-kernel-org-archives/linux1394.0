Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603971;
	b=zYUrA0+xQvNmzLYZRgfRmtN9R52JtmlulRTJDKMAE4znNJtxZU/VhAlBePJbhENouMBL
	 TFeQuqPsDm5TOK+7XaJ5LFPx2S3s5HusV9emmw3pHNdHLPi+nJ/QxGONn7tM3BEJELfNk
	 4QfvjH03a28DbS2rTq8kcjT6RmE2MYb5VgKL+7XtZPDMe3ANGQA8EuRtc+tYUNrbJqI1L
	 adlrkxTLYW/HUf7u0d0zjq4CI4MzOwQb7x/uXR3ptcaTHMZAO89V8ZrnZbvooVsb9XDIq
	 ggbDEI92NoUUFs22c87xi/6vHYA8uspcG6f2/Er+W+lSOq8xzRbf1UZchxMSQQz9U6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603971;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Jb6v5T2Vf3SZhPex8PN3ZYBWnX4JOUxWJsreAgeNhLw=;
	b=3AK6eNy7zfprjD6CwTDG183WMrNeoj6318PnA2fW/y96M+ufSOujeO9oV5zaRu7OxvxW
	 ofjVJNA0JLzSVDw+5itxdfjGx45vCYnIUOoFUD6yTzWBJU3ylUxaC96q7G41nzoxW4+WZ
	 Pye1K+5DBNdZccGeLsQWrFD8og02xk7TeXPKRVdsMsqb3bpbBazCuIGCa0uPH9/A9KlCW
	 s7Q2XRlSBhv754/FF9ZCA0uZPLgi015kAHenJZ1PA7/664ojID2qbqpxyEfgQt8aNCajz
	 DWCUMsaem1pI3oCYKihDIXHoQcdrMElrG54w82sBBBR7ZJb31D1jHZGTDiWwmZkuWwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rt1OXJ2V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7994606A32D
	for <linux1394@lists.linux.dev>; Fri, 18 Dec 2026 14:26:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rt1OXJ2V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51C421F000DB;
	Fri, 18 Dec 2026 14:26:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797603971;
	bh=Jb6v5T2Vf3SZhPex8PN3ZYBWnX4JOUxWJsreAgeNhLw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Rt1OXJ2VWc8B3VU7uszWotLg/nJTZ/FBwDeNBW9/OENo/LihHk2+vPuKyBtxWdH7w
	 1HfA9yr29MO//bT2tl3OnREC1/ddpp8AKoV0MFWR2WJ15Vk2YYdbqiNit5eHgQU63W
	 4GdjPBBO59ij+FkdbZGFcIpQrRi/v4jL7AvzBFMAF0t6iFZDsG4D6HeiR5ZRpeOyqf
	 z9YZnowDL+Ii+pQ1PXCDcm/X8XTgizVRnU42PlOkJMOMzchmkRpQPPdZqW4Te8eP59
	 eFnp7JbM+9KoOSaqFXxUm96b4x1dS8B+DJLe38ZLd074ttzpaoBb8gNnjX3Ot5Y0Z7
	 kQBDTOrPAqbDQ==
Message-ID: <sashiko-outbox-277916@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] firewire: core: use NOIO section in inbound transaction
 handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Takashi Sakamoto" <o-takashi@sakamocchi.jp>, linux1394@lists.linux.dev
In-Reply-To: <20261218141152.228888-1-o-takashi@sakamocchi.jp>
References: <20261218141152.228888-1-o-takashi@sakamocchi.jp>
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
Date: Fri, 18 Dec 2026 14:26:10 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] firewire: narrow NOIO scope leaves AR request paths doing
  GFP_KERNEL
- [Low] firewire: missing direct linux/sched/mm.h include in
  core-transaction.c
- [Low] firewire: missing Fixes trailer for allocate_request()
  GFP_KERNEL regression
--

commit 10b8da47a6eb00c5af210d19d636cf62d4cc62f1
Author: Takashi Sakamoto <o-takashi@sakamocchi.jp>

> firewire: core: use NOIO section in inbound transaction handling
>
> The SBP-2 driver can issue asynchronous transactions during memory
> reclaim, so their response handlers may also run during reclaim.
>
> Use a NOIO section when handling inbound transactions to prevent
> recursive memory reclaim and allow the driver to safely complete
> outstanding transactions.
>
> Also document that transaction handlers must account for memory
> reclaim and apply appropriate memory allocation constraints if
> necessary.
>
> Signed-off-by: Takashi Sakamoto <o-takashi@sakamocchi.jp>

[Severity: Low]
This fixes a reclaim recursion regression in allocate_request(), where
commit 8fa3077dff05 ("firewire: core: use kzalloc_flex() to allocate
structure with quadlet array") replaced GFP_ATOMIC with default
GFP_KERNEL.  Should this include:

  Fixes: 8fa3077dff05 ("firewire: core: use kzalloc_flex() to allocate stru=
cture with quadlet array")

> diff --git a/drivers/firewire/core-transaction.c b/drivers/firewire/core-=
transaction.c
> index 0ebe70a4d4408..f8cd60c3f598c 100644
> --- a/drivers/firewire/core-transaction.c
> +++ b/drivers/firewire/core-transaction.c
> @@ -935,7 +935,11 @@ __must_not_hold(&card->split_timeout.lock)
>  		return NULL;
>  	}
> =20
> +	// Allow the SCSI over IEEE 1394 (SBP-2) driver to complete outstanding=
 transactions
> +	// safely during memory reclaim.
> +	int flags =3D memalloc_noio_save();
>  	request =3D kzalloc_flex(*request, data, DIV_ROUND_UP(length, sizeof(u3=
2)));
> +	memalloc_noio_restore(flags);

[Severity: High]
Does limiting the NOIO section to kzalloc_flex() leave other inbound
request paths on ohci->ar_request_ctx.work doing GFP_KERNEL allocations?

All inbound requests on a card share ohci->ar_request_ctx.work on the
WQ_MEM_RECLAIM card->async_wq.  Two paths in firewire-core still run
outside this NOIO scope with __GFP_IO enabled:

- Inbound PHY packets bypass allocate_request() in
  fw_core_handle_request() and call fw_cdev_handle_phy_packet(), which
  calls kzalloc_flex() with default GFP_KERNEL.
- Address callbacks run after allocate_request() restores flags, and
  firewire-core's own core-cdev.c:handle_request() still calls
  kmalloc_obj() and add_client_resource() (xa_alloc() with GFP_KERNEL)
  without NOIO, violating the new fw_address_callback_t contract.

During memory reclaim writing back to an SBP-2 disk, if either path runs
ahead of an SBP-2 status write on ohci->ar_request_ctx.work, direct
reclaim can wait on SBP-2 writeback while blocking the worker needed to
deliver that status write, causing a deadlock.

Wrapping fw_core_handle_request() with memalloc_noio_save() and
memalloc_noio_restore() instead would cover allocate_request(),
fw_cdev_handle_phy_packet(), and all address callbacks together.

[Severity: Low]
Should drivers/firewire/core-transaction.c include <linux/sched/mm.h>
directly for memalloc_noio_save() and memalloc_noio_restore()?  Right now
it only compiles via transitive includes, unlike drivers/firewire/sbp2.c.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218141152.2288=
88-1-o-takashi@sakamocchi.jp?part=3D1
