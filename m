Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797758902;
	b=bQ9MtuR1vMltC4GyxT8Nrrd4k9AXFlYhm53vO0xHPQlpDpDyho3LXeJrmj7mvuHDHHEJ
	 AocWU2J9elLAsY6umeumvRr38gpaJ+TSbNpxc9rPrl9VW9uavEv8bGRmfWDDEJw9MvNG4
	 OSjOVIsJNMSZr1UKbWrcdfHj9wD4pginmqrItBjbVkmLZHvZHPYoAyCUZAsG6bDgXz7I1
	 /i0diDUg9C7Q3y/HNGoE1+xGdAzj913MLfuBHobTcQmDpmzmwkE9b1U/cakXTrggG2bYi
	 VSO4RZtBTRviX8dWQwtmS0ig+2xkoU6WiIhvA/YKqiE3p2nJ+JugxqhW2qhRZj7AdaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797758902;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=J/y19/N8+N5IjcBHdoBXgiuuX6RSnKwvo/66tw/UkAM=;
	b=OBTYuDQHw0UfjbyL2xIah63yIlbpkFAnfXqM/HBeAGx4iLZKxPnuN0owXGziveH3rnOS
	 eBisLTnFqnRCJ4Ku2tvSP3N71nUgGV4Nv55ku0hbe8iWV4kJbv1tVOmLXEjEwbdj4fgqL
	 WX7fy/eXEMRnmEyIw5OwMEADZQgUG72VlsPAxzf5M0Gbxtrh88O4Fa47VNiYbiMOhAjy5
	 ei1awp+sZak8jkh66SMmXrf8mNzoAqa1XJbhZbsP5bm+/aW/qRubGfdqC8AQhe6e95XX7
	 G1r9fIlMBsxe0suurtU8H+D50w/Wq0ouT83W/4hHYqx7sAVin5tPHybpxshi8KfiI5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sakamocchi.jp;
	spf=pass smtp.mailfrom=sakamocchi.jp;
	dkim=pass header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=ejCWpUND;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=VJ+zJWYn;
	arc=none smtp.remote-ip=103.168.172.150
Received: from fout-a7-smtp.messagingengine.com (fout-a7-smtp.messagingengine.com [103.168.172.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 737FE606A680
	for <linux1394@lists.linux.dev>; Sun, 20 Dec 2026 09:28:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 737FE606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=ejCWpUND;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=VJ+zJWYn
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id B401EEC022D
	for <linux1394@lists.linux.dev>; Sun, 20 Dec 2026 04:28:20 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Sun, 20 Dec 2026 04:28:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sakamocchi.jp;
	 h=cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797758900; x=1797845300; bh=J/y19/N8+N
	5IjcBHdoBXgiuuX6RSnKwvo/66tw/UkAM=; b=ejCWpUND6coqxOQrKtGi+1LjTa
	zZL9LnF5YbxKZcCwNJSJ1bBOO/K+d3UqWHJawa1jsYXnXeMXByJgbXnEr1MTjIM6
	s8ICNFJrLqHQibn3cgCXe++rpB8dgWf1m+e59bI35kQbdD6E7/Xa0ZrbVcXzxWiD
	DrmQmRbvBm8wIHgAOT072Aoa66Tmg/4HZKT8XVScbRW90BHuP8HI/SUSMC9/cEAj
	uTDDQAcu047oMCWWENhLRjVZSXbXEVLIbkRgtouh80ZrOMWuVWaEVZm/INPz3qWw
	eeYYExEAgDbdbeTWKeh9L5GlytL+adRg+ZHTkWeYVcT1OIGSgUEH4MsWspRw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797758900; x=1797845300; bh=J/y19/N8+N5IjcBHdoBXgiuuX6RSnKwvo/6
	6tw/UkAM=; b=VJ+zJWYnJowzJDz9hD7+CRNUJ7n45XHXxBiTaSd8Thr9P4U+Xo4
	r/+BoZQ+x8tp+VLw2G3+MxL4rbymNapxIWpoWBKipWGEKOtnybRgSkoy4pDtK+qm
	58FnE/6HZIY4L914mMbpuVUqSCMZIF1nPnZ6Y4E3v0WqtVPPNhWLkHXW7XMu4sRH
	rdfNR6kigNPnE5uBxbhu80//rWMyy1ZJos/dYo+L1oQUWIYsbNk0lWYttXUr784r
	wUitr+PfFOqfY2H/DQ35GeUpGmeEGqlh++LiwX74NucTq/2YvPi5yaUCiJUuOfo2
	otuBHuj7DvMsSYIiQf79no92EwpDgbFw6xQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=sakamocchi.jp a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797758900; d=sakamocchi.jp;
	mf=PG8tdGFrYXNoaUBzYWthbW9jY2hpLmpwPg==;
	rt=PGxpbnV4MTM5NEBsaXN0cy5saW51eC5kZXY+;
	s=fm1:rsa-sha256:C/3mrEokdcWrxY/UsuM4x66QrKNHbuTQeBVDvlNWwvHubyy
	rwDRs/KUrUYxEJTpnVvaftSLbiYQcXjxS0Qu+jDkUYMMA7BUf5Z0ANdNpf0yZXoZ
	kJn0SvCt7AMujCqMQ1p/pnvyIZNyFs7fENBLIAE1G4ViNQRNBUR24ENvD95uVZ9c
	F2azFm1hg6XJNmuBvWfOZspSXJTsIIJdf4QHK6OE6nF3gWGsNcrbPlgmjWT/0pUJ
	u74PkP8bwIEjG2N1TbJbwPQnZS5aRqEg6HXZDtZwXegZuIv1zcz5kKpUmpd+dWdl
	LQvS3K0vj2tLyTRND0c3jfGX/PrkEtudSaz3nWA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=content-disposition,content-type,date,feedback-id,from,
	in-reply-to,mail-followup-to,message-id,mime-version,references,
	subject,to;
Message-Instance: m=1; h=sha256:OygtjqMg8iHh4fKzMgIXcyLVjBok1HRK0kjaFEH1KAg=:B1amz6DmxsmwqccHHgPhdNkbEx7Uh/Dp3H5omNmK/tw=;
X-ME-Sender: <xms:tJ8na4czLmaiN-dJrzWpRRxwHS3zUuDd__nPIZPuUlnu3TOS6hi_jg>
    <xme:tJ8na1qIAeXNFLRrCAsS_GcGZyrKsuJoC-Ji-ZgxLM-10BxxXD-PyYhhVKMQfnu2y
    O-_x-651LsSvnVu2OccX_NwD1TPUstB8sA_DDieMGrQqIpJKjblUwBD>
X-ME-Received: <xmr:tJ8na9D9Cikt6A9xqMUHp85eBQenNfd7Ajhpz336p6LwbCGX4UCQY27izamEAQxZ50cO26JNDkEIE0QkWY0TE7FXOw8xXDA>
X-ME-Proxy-Cause: dmFkZTEr2JJCmrnUfBb4aPAMaf1P678kp5iHw3n2YRKCs+mTDqywtiaCkD1Wec8znqXIKR
    sHiQuYu5sVsO/paDn4zVKVyBM0U/+VcSQHMtk8QnwGhRV+62jRR2VLGABQ6G7Pr4iqd6a2
    U8LBgwmZya5TgR8/FItYLe9bekxM/BWcStznM2CXAqj1ijnvmGx+cyMeV2w+7FItrFZrvL
    +pO6tlgyaEKCl2z5iM5V8OBK/HOvaxd8L1hiCMpsCOXVYgoUGG1u4Gfxkdczi3MPI+W/dh
    MAvBf6nnB36EvrMNyOKyCUYswdOwAEOzLJWUdWLXAPRqK5QZgoJ2hkuKpHdk6LHEK3VUpS
    qtIrqn+L/EQb0Tp6FsZAAbs73AJSyDp0luSocBMN+ZeaFUbKxsY6f/xK8e+qyU1Ewl0JLY
    dwndNsWclNeIkDoB4YfNDX+2DDJDE0B53E32GCG25yZyAadvtXXHACjPwqw25ZIDbZAGd3
    9P6aYCIYnB/Sp6daoV4Ohs2yWsdMZK0BaesnksxRmWJ//K7dJ3E0C1IYrTlx5moK11BDvj
    gPDfipMyJVr3f/9OerKAXLUiR0h7nAxatv183wuLVfCPw/hg6iz/a0PIQYlFxD+41tASs2
    C2dDVMRI0c78M8VUSTehZEYtP5mRRTsB+TK9i7rCOhzO5DJ0OrROtUVtu1SQ
X-ME-Proxy: <xmx:tJ8naybYo9ADQabiMCRWnGhdnaNaAbl69Hnx_oKDS10kFMcS_n_2_g>
    <xmx:tJ8naw6_D-T2kDd8fuj2eagyuXCH00iALYAO6x0egcsU8aNqJyFQsw>
    <xmx:tJ8nazYX5ArFoscYZky5E06r4rWBDxI0QPVcKVqYYgvYhduemket6g>
    <xmx:tJ8na_gi1v4yL0S673avcnpSErA1rTL5xbmLxEVVns_KnIJZ6tcGcw>
    <xmx:tJ8naz6o4ukdA-Nkzruqr-aDFxxJJQ4ARzyheXfRlq6QxlBt97olvaWR>
Feedback-ID: ie8e14432:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 20 Dec 2026 04:28:19 -0500 (EST)
Date: Sun, 20 Dec 2026 18:28:17 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
To: Daniel von Mitschke <hello@danielvonmitschke.com>,
	linux1394@lists.linux.dev, linux1394-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] firewire: sbp2: use coherent DMA for the management
 ORB login response
Message-ID: <20261220092817.GA312616@sakamocchi.jp>
Mail-Followup-To: Daniel von Mitschke <hello@danielvonmitschke.com>,
	linux1394@lists.linux.dev, linux1394-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org
References: <20261218125708.GA218384@sakamocchi.jp>
 <20261219083029.57895-1-hello@danielvonmitschke.com>
 <20261220084237.GA311788@sakamocchi.jp>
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
In-Reply-To: <20261220084237.GA311788@sakamocchi.jp>

On Sun, Dec 20, 2026 at 05:42:37PM +0900, Takashi Sakamoto wrote:
> Hi,
> 
> On Sat, Dec 19, 2026 at 09:30:29AM +0100, Daniel von Mitschke wrote:
> > Hi Takashi,
> > 
> > On Fri, Dec 18, 2026 at 09:57:08PM +0900, Takashi Sakamoto wrote:
> > > Applied to for-linus branch.
> > 
> > Thank you. As promised, the v2 test on the Flextight X1 (Raspberry Pi 5,
> > BCM2712, TI XIO2213 PCIe FireWire controller, 6.18 kernel with the same
> > change using kzalloc()), same procedure as for v1:
> > 
> > - insmod (login): logged in to LUN 0000 (0 retries), INQUIRY ok
> > - three bus resets via FW_CDEV_IOC_INITIATE_BUS_RESET (short, long,
> >   short): each time "ORB reply timed out, rcode 0x11" and "failed to
> >   reconnect", then the fallback login succeeds (0 retries), INQUIRY ok
> > - rmmod and insmod again (logout, login): ok, INQUIRY ok
> > 
> > No warnings in the kernel log.
> > 
> > This also answers the open question from my v1 test: the X1 does not
> > answer the reconnect ORB even a few minutes after a power cycle, without
> > any prior activity, so that behaviour is the device's and older than the
> > patch.
> > 
> > I have not tested your core-transaction.c patch; I can build firewire-core
> > with it and run the same procedure if that is useful to you.
> > 
> > Thanks,
> > Daniel
> 
> Thank you for functional testing. Your fix will be included in the v7.4
> kernel.
> 
> By the way, let us recall your comment on the v1 patch:
> 
> > On a non-coherent platform this is unsafe: &orb->response is not a
> > cache-line exclusive buffer, so the required cache maintenance can
> > corrupt the DMA'd-in response.
> 
> If the cache-line sharing is the cause of CPU read corruption, the
> following approach may be worth evaluating. Could you test it on your
> hardware instead and report the results?
> 
> ```
> From 05af2afabefcffbc22783e060080a4ab066d1157 Mon Sep 17 00:00:00 2001
> From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
> Date: Sun, 20 Dec 2026 16:42:55 +0900
> Subject: [PATCH] firewire: sbp2: fix cache alignment of management ORB
>  response buffer
> 
> The sbp2_management_orb structure contains buffers used for different
> purposes: DMA_TO_DEVICE, DMA_FROM_DEVICE, and CPU-only accesses. Mixing
> buffers with different DMA directions causes cache coherency issues,
> corrupting CPU reads from the DMA_FROM_DEVICE buffer on non-coherent DMA
> platforms.
> 
> As kmalloc() is known to return a pointer to a memory object aligned to
> ARCH_KMALLOC_MINALIGN, an appropriate structure layout can prevent this
> CPU read corruption.
> 
> Linux kernel v7.0 and later provides utility macros for this purpose,
> introduced by commit ca085faabb42 ("dma-mapping: add
> __dma_from_device_group_begin()/end()"). These macros align the
> DMA_FOR_DEVICE buffer and the following member to ARCH_DMA_MINALIGN
> boundaries.
> 
> Use these macros to prevent cache coherency issues.
> 
> Fixes: 9ba136d0fe5a ("firewire: Add SBP-2 protocol driver for storage devices.")
> Reported-by: Daniel von Mitschke <hello@danielvonmitschke.com>
> Closes: https://patch.msgid.link/20261207194510.2318-1-hello@danielvonmitschke.com/
> Signed-off-by: Takashi Sakamoto <o-takashi@sakamocchi.jp>
> ---
>  drivers/firewire/sbp2.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/firewire/sbp2.c b/drivers/firewire/sbp2.c
> index 31ee94ecb892..4badabe0d95a 100644
> --- a/drivers/firewire/sbp2.c
> +++ b/drivers/firewire/sbp2.c
> @@ -281,7 +281,9 @@ struct sbp2_management_orb {
>  		__be32 length;
>  		struct sbp2_pointer status_fifo;
>  	} request;
> +	__dma_from_device_group_begin();
>  	__be32 response[4];
> +	__dma_from_device_group_end();
>  	dma_addr_t response_bus;
>  	struct completion done;
>  	struct sbp2_status status;
> 
> base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
> -- 
> 2.55.0
> ```

Oops. v6.18 is used in the Raspberry Pi 5 board, Please use the following
patch with the expanded macros:

```
diff --git a/drivers/firewire/sbp2.c b/drivers/firewire/sbp2.c
index 1a19828114cf..31338118e1a3 100644
--- a/drivers/firewire/sbp2.c
+++ b/drivers/firewire/sbp2.c
@@ -282,7 +282,9 @@ struct sbp2_management_orb {
                __be32 length;
                struct sbp2_pointer status_fifo;
        } request;
+       __cacheline_group_begin() __aligned(ARCH_DMA_MINALIGN);
        __be32 response[4];
+       __cacheline_group_end() __aligned(ARCH_DMA_MINALIGN);
        dma_addr_t response_bus;
        struct completion done;
        struct sbp2_status status;
```

> 
> Thanks
> 
> Takashi Sakamoto
