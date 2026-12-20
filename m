Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797756163;
	b=DZBxvfJNj3tzUmJK7AlZaUbBwXey5cZ01tLQWk9QukUCqoiGV6rrVVzqcg3GM3/GW/ZA
	 AVHOjodh4BoHUIaAL5VB2ZnE3HAkBjrGTyTandHxfx3vL8ZL3dd7TbPbDDSOVC7y0YxkY
	 KO2QYKcs1/tumwuDATCbDuXRLoNU9bAgUcYEqMsS4pKT7sWyC6bF0GJe5VYp1uhpsqWac
	 vjhqLAy70Q7b1eGUaKewE5QmdRrKPsBRQjBKJU7AwMTAQMsluqBsrCergjGmMKalYL/NX
	 b389mwngdu0jSh0+OqhuCsxEwbXk761GSfQjYPCTjeV6uBv1cLdTPAg0trCFamzgmdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797756163;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=whq964dmU+MbKkdEUayOsZwDT5F0l+/1w0jlaxKy5H4=;
	b=KBdWbODtBYn9xKzl6FGLfwYSfHtTQEbomI0W9qgzoUtwUn9G/cNR574qT0ZOyonSJf+m
	 RW3JxhYqy+lxuhbJImbLqONfiaw18WwO/d1RjjVvYp9EuFVbvIBHumRIkYUoePaIQrXEJ
	 ydGJFsp9sGhDT/IdTY8X/E8TLfsP1oLjnM5tu1a3QfQV6o4Vz3wDtiiNhDq8FwnPKHZb7
	 AbGkIX/F/OFvh4lPywzCtI8Xfh2lUHrnXngN5tUOkSVbR1BPRxvVkLJlq5vzV0ShG16/K
	 gEGg+2nLhmeqHJ0Pc0sOb4DVFCeMed5XOWwEVv2mj/A7Y/RZhBjBkWV0OshOl6OXe/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sakamocchi.jp;
	spf=pass smtp.mailfrom=sakamocchi.jp;
	dkim=pass header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=jBWnWJ9k;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Nl92yHyK;
	arc=none smtp.remote-ip=103.168.172.148
Received: from fout-a5-smtp.messagingengine.com (fout-a5-smtp.messagingengine.com [103.168.172.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FD1E606A31A
	for <linux1394@lists.linux.dev>; Sun, 20 Dec 2026 08:42:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FD1E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=jBWnWJ9k;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Nl92yHyK
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.phl.internal (Postfix) with ESMTP id 87A0DEC01A4
	for <linux1394@lists.linux.dev>; Sun, 20 Dec 2026 03:42:41 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Sun, 20 Dec 2026 03:42:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sakamocchi.jp;
	 h=cc:cc:content-type:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1797756161; x=
	1797842561; bh=whq964dmU+MbKkdEUayOsZwDT5F0l+/1w0jlaxKy5H4=; b=j
	BWnWJ9kzv7wRuAbLjUq9fVSsnyLhCznFsCkvpZ43amcP6gf7CzATAA5LhxE1F9Ug
	5dBXlun8SNxU6bwHT62GxP+K3dE+YUKMh7oddR2t6/+1NlENvc0Y5vx+JrvZvDcK
	CdBepspQypskc5K/4mgNoajf9j7GpdO7JyimPkeD/qeM1ctFbP1Z8Za+LcfH4Vg7
	G48Vq72co+qKs6WHJwuBRb6T+4mVJVh5S8i4SqpWKX7X4AI/q9qk4zXT5PXxB+KL
	dqPy+fDvv85JqV2wX9oSIz5XWE5s+Z5oXJSzSxsynM6/Dlkxie1/xsxWNV8rax7y
	8h8kGS8kv4XQ4T9ovu1cg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797756161; x=1797842561; bh=whq964dmU+MbKkdEUayOsZwDT5F0l+/1w0j
	laxKy5H4=; b=Nl92yHyKRJKdS1niQmahkoJ/nh8rfIm0etpmpnL//ES0KLgqqq5
	zwKbmB1LR/RDdwEzQMeP7NddQFg/dnhfMdvx0qyWR/PgGtUTQSG3uZJFPJdsdMFv
	9MZJukQkgTyQX8CN35WNBnVTpenRRKuihoTau3ZQbCTPLBp6cWl8l2csi9Cuc5+N
	Z9tP0MjoMR2jBvvBSJOXl1YytoDcymf7K64h38FIevIlJVm4LOG2sR1NmNu+kY9C
	7plZDxscb46jOff6GlnL1kOEcOSpQ4JgHtxe7NySe0i49cWnxSYWJSOn17d3fWfm
	NHFexOK/dyPJkvLwqwEGt8T8vAQPgH6gLqw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=sakamocchi.jp a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797756161; d=sakamocchi.jp;
	mf=PG8tdGFrYXNoaUBzYWthbW9jY2hpLmpwPg==;
	rt=PGxpbnV4MTM5NEBsaXN0cy5saW51eC5kZXY+;
	s=fm1:rsa-sha256:OvFP1QOfStGtr+p1c0eS88vqZn9DhlQ9VKMnnu7reRaW0Xn
	c58DPquIbb6ftWsSFgYtsOSRPYdhNxfDm6l6qmKF/QgQSRyPf9Lcla/qdmQ8JQmv
	Gnm4Ztn6yCrflF9dIWAqayArZ925Z42V/SkZ5ZdwGvGHSLM0Wvo/nYlq2ffnZg9d
	5FOnaEJx7E5aG2gDZiLlGKmOGXIJrrWVqGoPI2eosY2RjFNMDrPAnejW6xMrnLsC
	ExvOZBcCOmfwL1Y9kajl3NIT+Uv4yGhnAQZlmbZpRo01kvMx4pH+pDwuPqUj4ePp
	G3JRP/0U2LpxJ1+GkAFIsVqVk7xsr+Nm+qfP6kQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,mail-followup-to,message-id,mime-version,references,
	subject,to;
Message-Instance: m=1; h=sha256:5MsSjWXwPqgQwzqjdqCeebuU0RFLU7jvm6fqdrI1fho=:VxAWD58zwKxc+XXRVdMGci6npn8tfbcnzMBnveul2gU=;
X-ME-Sender: <xms:AZUna09tHB8jWVnGcElHct4p6GukIMDJINwJz48NcQmIu_2_pyI0wA>
    <xme:AZUna4LSuV4BViDmZlc1wdQlPyeutG0BYh2UG89nsK_NPi6j4iA7CA9kRmRH0fmLK
    gOX8jgHBLm_v4zISneCSj2DOu-UjlkBB14GHoWOJJqEtVPX6XcNVBQ>
X-ME-Received: <xmr:AZUna9iAApwgIMlkmpMqxBnbG-STZqrA5oaXza6_ikqw6GhgRNXkdtfl86vdNw5fPYWi3WOuzQ3-TZPjqVkxSrE2aqwZoWI>
X-ME-Proxy-Cause: dmFkZTE4MSoNoPKZjC7hjFneueJmqVa3SZE2tk5zwyiLwCfrjB7oCY+y5mX1FjJoPRMy/J
    6ae5qgu58giWjaBL4SkOWxXIeFf0T7zwGZmb0/TbGwmSWpFFfur7T28ZPCaUdi3OyV+97b
    9M8fOKD5yn32scku/C4x6s6qxdc1/kHQrBo0ir+xfr2KDzYdxrp9yW7FKb7ISw2KsXUtiY
    bL/SphnTmSkHdt9k+GvMdNb0w3yAdR8dowpEfqh/14ON9luJPrS/IpiX306nI/gW5cuyU3
    Q4XBdRMv/fWYU/40GeczUXmfXQuMvs0mCEPavfZSC/LLS4Yv9+vEbBRRBAMmMMnw4404Kt
    voi77q+ZFH6jgntoFyF57pdch9PWYOv+RlXN2ncZJMoHZIOJF7kRns2oy86GEaPEYPlEt3
    ffpEfy37JYk7e9aqs7PR98k9gMAWzXYNK2E3XCzOpKbAFKYXdD7j497I9mU4nX9kY3vNCf
    rF8jsMNN6EHlE7v7n8ZX03rjoThVO1Fg8VQzMyhbnir9VKCCUIW3zXkz0W40MAs+s/NYTJ
    RdTpBfA3v+wd8zPHqPFuMVOo8zj3RuR5n+1P9jXkNULiRHO1TgOVPi/JMlTGGE4ctTarya
    XR/+J0zVF4LtUlPPYk9iZDFTZSlLfklp5fcTJR0kDNzisBbwlNkhk+6DY1OA
X-ME-Proxy: <xmx:AZUna47SH9--B_yzBCNeOEWcV1sfBMEMzytE3EZdrctv-dldz4n1pw>
    <xmx:AZUna1bNsnkiYlU-EC9u8hPE9COLibSRy52j3tvWVWwV2qCpvRoV9w>
    <xmx:AZUna97bhdpnZp3nEBRejHTxT_rVELPYwb2G_1w2qOQPfcwjnHqbCw>
    <xmx:AZUna4DORbhgpH0QvYMrptqSdBVJP8OYZC5Gx33AozGYxTwm8l_1Rw>
    <xmx:AZUna8a3djEg9U6Khn-ylhvQ3ZkuOkHQK70Feh2qE3B8CiUaZAxwr7rZ>
Feedback-ID: ie8e14432:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 20 Dec 2026 03:42:40 -0500 (EST)
Date: Sun, 20 Dec 2026 17:42:37 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
To: Daniel von Mitschke <hello@danielvonmitschke.com>
Cc: linux1394@lists.linux.dev, linux1394-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] firewire: sbp2: use coherent DMA for the management
 ORB login response
Message-ID: <20261220084237.GA311788@sakamocchi.jp>
Mail-Followup-To: Daniel von Mitschke <hello@danielvonmitschke.com>,
	linux1394@lists.linux.dev, linux1394-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org
References: <20261218125708.GA218384@sakamocchi.jp>
 <20261219083029.57895-1-hello@danielvonmitschke.com>
X-Mailing-List: linux1394@lists.linux.dev
List-Id: <linux1394.lists.linux.dev>
List-Post: <mailto:linux1394@lists.linux.dev>
List-Help: <mailto:linux1394+help@lists.linux.dev>
List-Subscribe: <mailto:linux1394+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux1394+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux1394+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261219083029.57895-1-hello@danielvonmitschke.com>

Hi,

On Sat, Dec 19, 2026 at 09:30:29AM +0100, Daniel von Mitschke wrote:
> Hi Takashi,
> 
> On Fri, Dec 18, 2026 at 09:57:08PM +0900, Takashi Sakamoto wrote:
> > Applied to for-linus branch.
> 
> Thank you. As promised, the v2 test on the Flextight X1 (Raspberry Pi 5,
> BCM2712, TI XIO2213 PCIe FireWire controller, 6.18 kernel with the same
> change using kzalloc()), same procedure as for v1:
> 
> - insmod (login): logged in to LUN 0000 (0 retries), INQUIRY ok
> - three bus resets via FW_CDEV_IOC_INITIATE_BUS_RESET (short, long,
>   short): each time "ORB reply timed out, rcode 0x11" and "failed to
>   reconnect", then the fallback login succeeds (0 retries), INQUIRY ok
> - rmmod and insmod again (logout, login): ok, INQUIRY ok
> 
> No warnings in the kernel log.
> 
> This also answers the open question from my v1 test: the X1 does not
> answer the reconnect ORB even a few minutes after a power cycle, without
> any prior activity, so that behaviour is the device's and older than the
> patch.
> 
> I have not tested your core-transaction.c patch; I can build firewire-core
> with it and run the same procedure if that is useful to you.
> 
> Thanks,
> Daniel

Thank you for functional testing. Your fix will be included in the v7.4
kernel.

By the way, let us recall your comment on the v1 patch:

> On a non-coherent platform this is unsafe: &orb->response is not a
> cache-line exclusive buffer, so the required cache maintenance can
> corrupt the DMA'd-in response.

If the cache-line sharing is the cause of CPU read corruption, the
following approach may be worth evaluating. Could you test it on your
hardware instead and report the results?

```
From 05af2afabefcffbc22783e060080a4ab066d1157 Mon Sep 17 00:00:00 2001
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Date: Sun, 20 Dec 2026 16:42:55 +0900
Subject: [PATCH] firewire: sbp2: fix cache alignment of management ORB
 response buffer

The sbp2_management_orb structure contains buffers used for different
purposes: DMA_TO_DEVICE, DMA_FROM_DEVICE, and CPU-only accesses. Mixing
buffers with different DMA directions causes cache coherency issues,
corrupting CPU reads from the DMA_FROM_DEVICE buffer on non-coherent DMA
platforms.

As kmalloc() is known to return a pointer to a memory object aligned to
ARCH_KMALLOC_MINALIGN, an appropriate structure layout can prevent this
CPU read corruption.

Linux kernel v7.0 and later provides utility macros for this purpose,
introduced by commit ca085faabb42 ("dma-mapping: add
__dma_from_device_group_begin()/end()"). These macros align the
DMA_FOR_DEVICE buffer and the following member to ARCH_DMA_MINALIGN
boundaries.

Use these macros to prevent cache coherency issues.

Fixes: 9ba136d0fe5a ("firewire: Add SBP-2 protocol driver for storage devices.")
Reported-by: Daniel von Mitschke <hello@danielvonmitschke.com>
Closes: https://patch.msgid.link/20261207194510.2318-1-hello@danielvonmitschke.com/
Signed-off-by: Takashi Sakamoto <o-takashi@sakamocchi.jp>
---
 drivers/firewire/sbp2.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/firewire/sbp2.c b/drivers/firewire/sbp2.c
index 31ee94ecb892..4badabe0d95a 100644
--- a/drivers/firewire/sbp2.c
+++ b/drivers/firewire/sbp2.c
@@ -281,7 +281,9 @@ struct sbp2_management_orb {
 		__be32 length;
 		struct sbp2_pointer status_fifo;
 	} request;
+	__dma_from_device_group_begin();
 	__be32 response[4];
+	__dma_from_device_group_end();
 	dma_addr_t response_bus;
 	struct completion done;
 	struct sbp2_status status;

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.55.0
```


Thanks

Takashi Sakamoto
