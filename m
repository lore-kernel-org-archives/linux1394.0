Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598635;
	b=Uc4ZTqBlcxrc90pF034We2XU1x02bN81pi0zfEcmU6iXL8terxTlbD5xbKZ9I/LEbGrK
	 /tvdWBSaX1elOZhSFQWZJ5kErRai+8YgVIQk6rWG0cwQ9M3v+hN6OsqfFrGbAIj86IeTY
	 03VPUkNs1t3mwYk92wc0bZshNB1+wiIKsUEILBMXqK6/Dai4G3EffZXi2K42V2rUB6Bav
	 J9kDzN8N/mar2KDS9gTotRFO2wdP/X2w3qXmrzBLGfTu6Y3zMoOy9yNyzugog1LnhOepG
	 i0c6g9AmKkTszaZwK8uW3+SUGvahqruBHAFBgkhS/PKYi/1uQbSjbM8RuyPYkjOoj0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598635;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=WYNGS/747fxNPcgEJTupENZqp5NGTDV/PHc6LnLIaC0=;
	b=ZxVvL96yNKV33h8gNBqiJ8h8SvKCkjKGfJt1uJ2EWidv3QdfL4W3TtG/q8smveTzaKxS
	 xwUuIAlS4eySlPmYOp63zwHuFFlS6uiHYoUz7wdH2Ihz2CXlu2vl6iTCVe3G4czAdkGaO
	 2m1d8cM/hNIA+dquDI+23/QSVvlmSq5borS19m764q7shIlgYd+U/KBdP4U/TjWoNhmwx
	 o9f4QSFnl7Lm/Y5tt781FND5A9doxzYL9UB2xlbOIKskQTif3WVTv9ZOSYUIIP5Hx8a+w
	 YiSmJAgVKrrXWSGHEdJJmHruA04szqKJ9sXMho6Ef2NqKM6/qStWxDmkbKerkC8o+Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sakamocchi.jp;
	spf=pass smtp.mailfrom=sakamocchi.jp;
	dkim=pass header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=DgJMVs31;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ZhuG8aWu;
	arc=none smtp.remote-ip=202.12.124.151
Received: from fout-b8-smtp.messagingengine.com (fout-b8-smtp.messagingengine.com [202.12.124.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93AB8606A33B
	for <linux1394@lists.linux.dev>; Fri, 18 Dec 2026 12:57:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93AB8606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=DgJMVs31;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ZhuG8aWu
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.stl.internal (Postfix) with ESMTP id A21601D00100
	for <linux1394@lists.linux.dev>; Fri, 18 Dec 2026 07:57:12 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Fri, 18 Dec 2026 07:57:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sakamocchi.jp;
	 h=cc:cc:content-type:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1797598632; x=
	1797685032; bh=WYNGS/747fxNPcgEJTupENZqp5NGTDV/PHc6LnLIaC0=; b=D
	gJMVs31haoO8NM713aDuprOzmmwiV1kCi6IHRxhvFERQYavDH4mv02Kq04fudhIV
	oXHlKt3uPnQtLjDFnGITnhHkhXJDkVAc9TqnadmBLAebJY6lqlYvubKj6OGpIcHO
	2D8yY8H8jHuEo9H6YIgT0byev+krSTdMCKBnRXJRUK7DI0vbByKA8RhjfVHIUgs8
	ghjwVjW1AgpsEaME4FpTXllTjM0qhYn7z6zSogRP9mx5BZnZOf6nM8JvW3XaNO3U
	j5lC6ZXxVB2WEw/l7zYQYR35dOqhQ1sY6ZpawsRRTzWkQDZ8uY2N64jg0jZumczD
	yk9zTaqO/jrqsGpgRqi0A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797598632; x=1797685032; bh=WYNGS/747fxNPcgEJTupENZqp5NGTDV/PHc
	6LnLIaC0=; b=ZhuG8aWuxOOqB6YkazWMPn27GBmKcj1VRo9dN78Sv6+oJBB2Sag
	B1ogZAj+U16paQi9ZdM2pAPqELHUAlxSXnhND6AuWxgcGTF8Ae8C+h+bNuUCIsaK
	dXjWjSLgEhjPYZSQWGyhYMHvx0/oSTNT5SSeSSpF5Fwkj1XnENRYCQ/NBWpL8Yw7
	2PKwvVKq1fuM7ziCSrmU51zB+xdpqrKLyYWMwBSdg7XEfoG9SoHjCgDVdTZ1gH4+
	vSEMlmfaKQCq456SuI0nMoU3NP+AWGwkbyC8WShRrVYEVuVoAf+AXH9vU/Sp7/ZI
	xA2tvkxkH6XIuf79iJ44haxhAPe3ZIta/BQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=sakamocchi.jp a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797598632; d=sakamocchi.jp;
	mf=PG8tdGFrYXNoaUBzYWthbW9jY2hpLmpwPg==;
	rt=PGxpbnV4MTM5NEBsaXN0cy5saW51eC5kZXY+;
	s=fm1:rsa-sha256:PpjyYt2IXuBYApnhRtAjyiuIK1/sDUZC0mbOaxe11Vewh+m
	SP8Oo3jWGGI21XAuDRiei9qT/ggBEG+TH11n0K1PqH/4ug6GqTcSHwsObYvSzA/+
	aerbB9YP244X1VBhwzhN2QFMD4zyNTJyo/EQoyQtxNxWtCbnVNGoNKD6yRu1BRy5
	938tvwjhDmAxqdI1BhBsdsAAXIV5rVBQInwpUuHHDbVjaff7qLyUwMNw8gwDUZZq
	FDPGixncT+gwUE+m6k0O2t+fb486nmqjGESEXBS6ciuspqjbgRfN8qy0m781XoKj
	JjSiN7ID3Adl+zeStH9YEdn1aLg42Ep1GH14njQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,mail-followup-to,message-id,mime-version,references,
	subject,to;
Message-Instance: m=1; h=sha256:Q+mFBMrJ4UD8X99sEmT83ph7MO9BOObPy5W2p236Nlw=:gFwzgce2QllRU0ujPCZRyYbG8/DgO+BVBKngU9TMrHs=;
X-ME-Sender: <xms:py0layWqIU19X_xu4zEKsUP8xb0jWpxvzzlxNvZhEF29BusZ1lbuLA>
    <xme:py0la3gJSwo3rWp2BEi1K-0k8HwX0CvGxYRp39hiIg3JL1UJuvKcT1C9Y76qxXoXX
    oZ_c2hH4Ng8kxoZ3pKigN3aA3pg0Y5y0gMeBp9feyoYld_YmvWGU5DW>
X-ME-Received: <xmr:py0lax8gTu3NafePBorjC7NQxsSz3jsfCfmoVFsyRTcBYMddwQvYQWTnkHLv7BawSzqN3elGWHFUM_rQyL1AoAdwwcrV>
X-ME-Proxy-Cause: dmFkZTF/wnJIFXSHBrGZcsrTPV43GGYczwySWOAy4mx07L+jOUa0Vi3EF2/mcX97XMl5Cm
    d1k6xqVlqnieHAYU4B0hk6UxgVNN8ehBOqYIY5XUC+MBE7dF7aR8OFRqON4zwf8j8sGRTY
    WhGNY1QfI4qR7+VF9fZ3kmLtj6pCxHqAkm3afwaeII3r8eohZlb9DUlm5ue5B1oFEcRmc4
    F0zwzFzhFwpg2Y93EMEyJ6RyJCdvsYM8kylf8ZfENjPGTBjpTM1CzpMkQkOcKBtoxMdedp
    pjH/FARW+XS+hRbCSfkO3H29Gvpmclfe4lwz2Xd/E1JcMrZyqybXuGokxCjqW4U2h7HLXL
    9Z8FIwd0gKRl3/r6HJe2Ac7SpDkXk861Rrga5wSIba/lzuBZVrmp57SKgvlajesC3sjXeY
    5j+JhDqQS6r9sJphdw+B/EanQWwJQd9JnaA/hlrIKWQGs2LZZ3kXWZ6oGRL/b6slG+HH2/
    BnTedFs8ql8X8JN3QRWEUaDj+HhpHVmvGfjatMk5p90Cvyr3fVRsk+DmEGwtqpzxO3wPPn
    Fu0Hu5ERqUfI1y2+VpMWVUn4HXR3pvwsv1LvPvg/7su7cY4Hae/hHuMoezybMfp7f8pucT
    0jHwkuJb6/wQ5zgUaJdnA/c5CJuGdJRKuODW9XDLvSW58wU55NJIjg6hHoKA
X-ME-Proxy: <xmx:py0la5bIJLHGpcJvE2UoZOigJ_2_Uyfw7GR1yN24AUc11kbeyLy1cw>
    <xmx:py0la42G679Wj11GM0fEnuQHaEHK8AMWxX96krFQGi_bFfZwr_2eDQ>
    <xmx:py0la8ZnFIY2LQgiwoZ1gN6ySewelSUP2bJdv0YzNc661Ig4AUwROA>
    <xmx:py0la4Li6TBUa0kmxC_U3W_cHUtVOhZXxUxTJICKWHpB-FQPfqEeKg>
    <xmx:qC0lawxonsxdKs3DYbaow4rsMVUIk7T2viirM_QeEfwjzHrhQ7U9vQYX>
Feedback-ID: ie8e14432:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 07:57:10 -0500 (EST)
Date: Fri, 18 Dec 2026 21:57:08 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
To: Daniel von Mitschke <hello@danielvonmitschke.com>
Cc: Takashi Sakamoto <takaswie@kernel.org>, linux1394@lists.linux.dev,
	linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] firewire: sbp2: use coherent DMA for the management
 ORB login response
Message-ID: <20261218125708.GA218384@sakamocchi.jp>
Mail-Followup-To: Daniel von Mitschke <hello@danielvonmitschke.com>,
	Takashi Sakamoto <takaswie@kernel.org>, linux1394@lists.linux.dev,
	linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org
References: <20261218001133.GA184862@sakamocchi.jp>
 <20261218085740.86012-1-hello@danielvonmitschke.com>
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
In-Reply-To: <20261218085740.86012-1-hello@danielvonmitschke.com>

Hi,

Thank you for your quick work.

On Fri, Dec 18, 2026 at 09:57:40AM +0100, Daniel von Mitschke wrote:
> On systems where DMA is not cache-coherent, logging in to an SBP-2 device
> over a PCIe FireWire controller (observed on the Raspberry Pi 5, BCM2712)
> fails: the management ORB for the login completes, but the login response
> read back by the driver is corrupted. The response carries the command
> block agent base address and the login ID, so with a bad response no
> further ORBs can be sent and the device never becomes usable.
> 
> sbp2_send_management_orb() obtains the response buffer by calling
> dma_map_single() on &orb->response, a field embedded in the larger
> kmalloc()'d struct sbp2_management_orb that the CPU accesses while the
> DMA is in flight. On a non-coherent platform this is unsafe:
> &orb->response is not a cache-line exclusive buffer, so the required
> cache maintenance can corrupt the DMA'd-in response.
> 
> Allocate the response buffer with dma_alloc_coherent() instead, copy it
> into orb->response once the ORB has completed, and free it. This makes
> login reliable on non-coherent platforms; on cache-coherent platforms
> the behaviour is unchanged.
> 
> The function also runs for a reconnect, while I/O to the device is
> stalled, so memory reclaim must not issue I/O from it. The ORB was
> therefore allocated with GFP_NOIO. On arm64 with non-coherent DMA,
> dma_alloc_coherent() remaps the buffer with vmap(), which allocates
> internally with GFP_KERNEL regardless of the caller's flags. Enter a
> memalloc_noio_save() scope for the whole function instead, which also
> covers such nested allocations, and allocate both the ORB and the
> response buffer with GFP_KERNEL inside it.
> 
> Signed-off-by: Daniel von Mitschke <hello@danielvonmitschke.com>
> ---
> Changes in v2:
> - Enter a memalloc_noio_save() scope for the whole function and
>   allocate both the ORB (kzalloc_obj()) and the response buffer with
>   GFP_KERNEL inside it, instead of passing GFP_NOIO, so that the
>   allocation nested in dma_alloc_coherent() (vmap() on non-coherent
>   arm64) is covered as well (Takashi Sakamoto).
> - Rebased onto for-linus.
> 
> Tested on a Raspberry Pi 5 (6.18 kernel, same change with kzalloc()):
> v2 builds without warnings and the module loads and unloads cleanly.
> No SBP-2 device was within reach today; I will repeat the v1 test
> (bus resets, unload and reload, INQUIRY) on the Flextight X1 tonight
> and report the result in this thread.
> 
> v1: https://lore.kernel.org/linux1394/20261207194510.2318-1-hello@danielvonmitschke.com/
> 
>  drivers/firewire/sbp2.c | 34 +++++++++++++++++++++++-----------
>  1 file changed, 23 insertions(+), 11 deletions(-)

Applied to for-linus branch.

> diff --git a/drivers/firewire/sbp2.c b/drivers/firewire/sbp2.c
> index 47dc3d8da8..d4ac9d0a86 100644
> --- a/drivers/firewire/sbp2.c
> +++ b/drivers/firewire/sbp2.c
> @@ -31,6 +31,7 @@
>  #include <linux/module.h>
>  #include <linux/moduleparam.h>
>  #include <linux/scatterlist.h>
> +#include <linux/sched/mm.h>
>  #include <linux/slab.h>
>  #include <linux/spinlock.h>
>  #include <linux/string.h>
> @@ -551,22 +552,30 @@ static int sbp2_send_management_orb(struct sbp2_logical_unit *lu, int node_id,
>  {
>  	struct fw_device *device = target_parent_device(lu->tgt);
>  	struct sbp2_management_orb *orb;
> -	unsigned int timeout;
> +	unsigned int timeout, noio_flags;
> +	__be32 *response_buf;
>  	int retval = -ENOMEM;
>  
>  	if (function == SBP2_LOGOUT_REQUEST && fw_device_is_shutdown(device))
>  		return 0;
>  
> -	orb = kzalloc_obj(*orb, GFP_NOIO);
> +	/*
> +	 * A reconnect runs while I/O to the device is stalled, so memory
> +	 * reclaim must not issue I/O here. A scope also covers allocations
> +	 * nested in dma_alloc_coherent().
> +	 */
> +	noio_flags = memalloc_noio_save();
> +
> +	orb = kzalloc_obj(*orb, GFP_KERNEL);
>  	if (orb == NULL)
> -		return -ENOMEM;
> +		goto fail_alloc_orb;
>  
>  	kref_init(&orb->base.kref);
> -	orb->response_bus =
> -		dma_map_single(device->card->device, &orb->response,
> -			       sizeof(orb->response), DMA_FROM_DEVICE);
> -	if (dma_mapping_error(device->card->device, orb->response_bus))
> -		goto fail_mapping_response;
> +	response_buf = dma_alloc_coherent(device->card->device,
> +					  sizeof(orb->response),
> +					  &orb->response_bus, GFP_KERNEL);
> +	if (!response_buf)
> +		goto fail_alloc_response;
>  
>  	orb->request.response.high = 0;
>  	orb->request.response.low  = cpu_to_be32(orb->response_bus);
> @@ -633,12 +642,15 @@ static int sbp2_send_management_orb(struct sbp2_logical_unit *lu, int node_id,
>  	dma_unmap_single(device->card->device, orb->base.request_bus,
>  			 sizeof(orb->request), DMA_TO_DEVICE);
>   fail_mapping_request:
> -	dma_unmap_single(device->card->device, orb->response_bus,
> -			 sizeof(orb->response), DMA_FROM_DEVICE);
> - fail_mapping_response:
> +	memcpy(orb->response, response_buf, sizeof(orb->response));
> +	dma_free_coherent(device->card->device, sizeof(orb->response),
> +			  response_buf, orb->response_bus);
> + fail_alloc_response:
>  	if (response)
>  		memcpy(response, orb->response, sizeof(orb->response));
>  	kref_put(&orb->base.kref, free_orb);
> + fail_alloc_orb:
> +	memalloc_noio_restore(noio_flags);
>  
>  	return retval;
>  }
> -- 
> 2.54.0 (Apple Git-157)
 

Thanks

Takashi Sakamoto
