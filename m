Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585004;
	b=aizrN1wPGs1Ipcsxrzion1baF7P7TtLTY6Uyofnk+4P47nBE1OAnWgrSo0nGQK1qM2G6
	 6ej7sim5+E+4BAowZ/GwthQOkUX0wUyMG1gOHghzsEy5fwRYZYS9UvwzT69dfdbOy+2vG
	 vbrA9Tvf4Efsnc4PKfVxmhht2QwWoylAKgowCtq+bmZLHQN3TuSOePXvXk7I9Oo9h5lR7
	 zIaGdh0lj8cOaj6SMTucoLVUH8tDzo0W7VfZ1Uh9eQcUCdyJ2aNj8tYTdvQQNjQ7lekGX
	 CY18nwDN/6gtWrN76wF1HQqtJWj8b0LGr5vMxigj3Sd0+2D7xmsZv9QPTx9aISiV6Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585004;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=E3K84kO2H3tj/W+D8g3xsMqFGK04OxNGcRidXwCZgW8=;
	b=yuBSei9tjCpYOdtc5fsPQCZa64r3evX45EOdZx0qRsq+wI3ZPaRwrD/NhLWO8kZ56Cvp
	 NTM7WktdPec8pB7KE3TDGg6ABqg1Fpa6aqwsGs0Ef8WaPYBrFsiyVzeqwjIf0GO4oS1dL
	 1Vxum39jgS6RZYcoiIz4n3XaZcBsm3z0wXW5j95Z0aOUO31pShSQfIWGGBL/9dpSGChSl
	 o+KHSdg+EfxMWasax3Rk3FcHMezpAeHgvZStYzUnzQBJKH8UR2EFIyMqIJoCwypssCj1U
	 aFM/vb0JxH0yUW/kLzMqwsNrNxrUwMcnTsmsiqw9d8mCN995nZluAspTgRCFvOXJtdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yh4w1Aqr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3F49606A33E
	for <linux1394@lists.linux.dev>; Fri, 18 Dec 2026 09:10:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yh4w1Aqr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C0891F000E7;
	Fri, 18 Dec 2026 09:10:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797585004;
	bh=E3K84kO2H3tj/W+D8g3xsMqFGK04OxNGcRidXwCZgW8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Yh4w1AqrnebOF/7lF07i3VlF96WHkv3IrkokEY+BwbmFgFE0PAwEMRqz/PMOHkiBV
	 SoZRFaGmI/dSBwsIWtvU/eunMpMuiwvdg+j+RDyJrorrf1/qxt9z0EEc9bHCxeG2vh
	 YOFBiR5y8wOt39PAc7IHBqrhkS+NFV475CMamI+ncSKF9WeFGRstGM+guR7BPYrQom
	 euDSLGvtndiQ42RFwZqtaqL5QEzQxNLoNwoUXBP5b8TPriCpXvP2nVAlloNtnB76JX
	 sUPWIiEC5ACrjrthXyS+9Vz6fIcO7mTgFP+84tjOdKnz6OBu1xIxtfpdAkkIw3XzhV
	 1w5dQ/YvKVqtw==
Message-ID: <sashiko-outbox-277111@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] firewire: sbp2: use coherent DMA for the management
 ORB login response
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daniel von Mitschke" <hello@danielvonmitschke.com>
Cc: linux1394@lists.linux.dev
In-Reply-To: <20261218085740.86012-1-hello@danielvonmitschke.com>
References: <20261218001133.GA184862@sakamocchi.jp>
 <20261218085740.86012-1-hello@danielvonmitschke.com>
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
Date: Fri, 18 Dec 2026 09:10:04 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] firewire: sbp2: missing Fixes trailer for management ORB DMA fix
- [Low] firewire: sbp2: redundant orb->response buffer and double memcpy
--

commit c25ff4e767338b99d7b3096c709f3af772946f96
Author: Daniel von Mitschke <hello@danielvonmitschke.com>

> firewire: sbp2: use coherent DMA for the management ORB login response
>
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

[Severity: Low]
This fixes a non-coherent DMA bug in sbp2_send_management_orb() introduced
when the driver was added.  Should this include:

  Fixes: 9ba136d0fe5a ("firewire: Add SBP-2 protocol driver for storage dev=
ices.")

> diff --git a/drivers/firewire/sbp2.c b/drivers/firewire/sbp2.c
> index 31ee94ecb892b..7a55cf047cc17 100644
> --- a/drivers/firewire/sbp2.c
> +++ b/drivers/firewire/sbp2.c

[ ... ]

> @@ -633,12 +642,15 @@ static int sbp2_send_management_orb(struct sbp2_log=
ical_unit *lu, int node_id,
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

[Severity: Low]
Is orb->response still needed now that response_buf is the DMA target?

At fail_mapping_request, this unconditionally copies from uncached coherent
DMA memory into orb->response even when response is NULL (such as reconnect
or logout) or dma_map_single() failed, and copies the data twice when
response is non-NULL before orb is freed.

Copying directly from response_buf into response when response is non-NULL
(before dma_free_coherent()) avoids the wasted read and extra copy, and lets
orb->response and orb->response_bus be removed from struct
sbp2_management_orb.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218085740.8601=
2-1-hello@danielvonmitschke.com?part=3D1
