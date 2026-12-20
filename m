Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797776146;
	b=QO5xeacS/ekZCJll8K7NfgFZ7bFWGli4MGtyAYtPDMwZ260P3820u3MVPyH44i/XgmMg
	 7GcbDuKadwYepf4of6+KkIcunU6iGIwFnYCm/ZB3oDv6NLG5Q4YP42JJ4u0/4DM7CvsvQ
	 c2MoZgP2Zrca9LtBkZz+eC0PG76fVzGdGvpzBrjbv4qQqSWK0PEY6XHAD5k9KLJeE5hi7
	 wb3m2skTb5mR5RPtXkdEd61JQpdEeq1OHe1TygXpj6ysWTphWV8Z8EVklIWvmdeCL7Q75
	 fnl9J+AUuNvvocgG9NlzvOolRCyFh2QrzDNPetxQ5jku03Zez+qBNJhQRaLA5t2+e1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797776146;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=owX8FTx6Jv21C6dFKlVKbz7iIEqoMGJdHR6BlEr9Ev4=;
	b=cbru40OkzMR0pyq+BS5wYKF0xJ+AtT8k0ncQ5Du+CQ+wr/gw6/PMZuCFdbBgJYDDPBif
	 PMqqzn7lXgytysnB1+P7aeG+nG/nLtU88URDEns3ND0BorS/bXMVNoCLggxxb9VnFBn/V
	 OeOctr7nbfzAUMezQswc0KKV7DOGNxQi950Her6nlA7O8Flf7mfpAliI6ZU0vJ7VgYj3K
	 vdXiLqjyHLTNiwlZaGIRZRblqKxmT9F6M3+IBli4ut7GSikWQ/p/eniAbJoBSxldgGli5
	 FhR3IjaI93vRR+DwTOZ/odOPsyTdDXCpr4WTwc0JE/r9+zeI6Tiv4pG5m0GzRdQpABQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sakamocchi.jp;
	spf=pass smtp.mailfrom=sakamocchi.jp;
	dkim=pass header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=YrbHwNZC;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=FFhLhDWD;
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEF03606A31A
	for <linux1394@lists.linux.dev>; Sun, 20 Dec 2026 14:15:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEF03606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=YrbHwNZC;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=FFhLhDWD
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.phl.internal (Postfix) with ESMTP id D4A8EEC052D
	for <linux1394@lists.linux.dev>; Sun, 20 Dec 2026 09:15:43 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Sun, 20 Dec 2026 09:15:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sakamocchi.jp;
	 h=cc:cc:content-type:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1797776143; x=
	1797862543; bh=owX8FTx6Jv21C6dFKlVKbz7iIEqoMGJdHR6BlEr9Ev4=; b=Y
	rbHwNZC7KIkVZ824jA2PnVu8iut7NIoWWL9MoeM4JA4droHb0CsCxf46goxU0X90
	FIBH3udYccVZaXBMc6y6zbGplUe8VJxBSLRrW+asqsI9BNLhgkPRl2GsTTzaFrVQ
	jL0hrkl9Sc87eJy44ieqE68jPMIiuUi28+w1l882Zq573yXCjyAKtQj/UCS4k+41
	gQr3tC+pExPSuxYb14g4gZgJgu7xKXEmmrERN35PNLO3gbTDdJV+VLMwFRdzO2tA
	4Sscx0JycrpRuOaFwtEYujP9MzmVTqJ2mQRUdWrRMv6498XrGed80ZiiY6vg+c3v
	MDRSFD7QbdVFYb2hBOiGA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797776143; x=1797862543; bh=owX8FTx6Jv21C6dFKlVKbz7iIEqoMGJdHR6
	BlEr9Ev4=; b=FFhLhDWD1RRl8hEpEUUo1/y7cqVeQ800N2cylmWJ04S4RlL/8Nq
	ZM86S4I/Ajx2rS6alJFWuaOJTWV89w4aguxVNz48HfSIBi6La6yYj1pQz1OJBKIx
	2KNBWb3pb+WdA8zarpSoaV6Om5xElAMJ/wxHdoAw997ovNFzv3bXRbnDWjwSYg6w
	hnASbVDIg0OtkrwZGlWZvav7xZ+c1KnBof3QA/2Q5MRYuDeaFkfz2ildeMLXksfH
	lB1RPBUpIanP2GTfxxMs7SQFFiuPQQS+//TEuXVDqGlhUgs7/w5dJNlAbNBiTFA/
	KObGjooCSwXwccnImjFOp54k+AoKRlmbvdg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=sakamocchi.jp a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797776143; d=sakamocchi.jp;
	mf=PG8tdGFrYXNoaUBzYWthbW9jY2hpLmpwPg==;
	rt=PGxpbnV4MTM5NEBsaXN0cy5saW51eC5kZXY+;
	s=fm1:rsa-sha256:IAg3+byrt+MZsuD2IQFvW3rja3b4U/4NWHCH046GoKYeKgi
	y0edDbajlHqhF5QINeHa/VGdO0wBAzMLkbWORPBjqqRfocuLFSHyXOjqc/4u26qO
	LEcegUWJX/iA1551tU0vVdqY4Q4xwxeZEeLH7iaL0eq8mKTGfnvyVs7xjlfRhTrl
	jTlcbgupLYk+JgoS6Ux/W7gUCLcwjBOuwAEbW2xqi7plIY372wmXJuiqth2ZrZP+
	xi6iUzzUUc9sYNn1gzGueU4ah81WQRLQ43SQYSkXuQZLpgyhTApTC2CEzdOJMdFP
	JouzHI5HK5gehrJSJjADiUyZDyshuunb5J2WjTg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,mail-followup-to,message-id,mime-version,references,
	subject,to;
Message-Instance: m=1; h=sha256:yqn8Yvo3KSXtsG3DlvT3nqW0OQ3lMZBLqvhcyrekMhA=:ql62dzkrU/m3z3yllw9Bk+E3oxRh/cSio3aH8Me8pAA=;
X-ME-Sender: <xms:D-MnazNzMJCPP2o4YrcKZsrxZr86zHD9EgyffkwJxhwDuB1UFAONqg>
    <xme:D-Mna5Ysu6cReuMRRnJm1uSf8lGUfMNFSldFpg062on6B8APtlKiWOPpXaFh4ikz7
    yjPMKMXQoEL9MfQNRYbzXS2lgyhwCeASxIYiNc7gTIP6pMamq6iX34>
X-ME-Received: <xmr:D-Mna1zT80odpdoumpQFbvWaGzlPMNQZffxzHFTNlSo_WVYyFpbzIGJNadRSwPFsXxdb9t0Erm3qvEIT4h_vVOVj9G7cXcM>
X-ME-Proxy-Cause: dmFkZTFevxLDeTngUjz+9/uqNWROH2CUUjoGaDKe0RBtq6TqwIlr4HdWTMb5oewT49k97X
    C1KIfNCK6/R+XD1odbfrwlbkp8zx7fKCiaZ8orbb+670gRosJ1lTq99ddjYPBLviyPpgnF
    Zr3PG/8gry92zaRDdNsKuCAxWxGPTfs0dXeGX7D9cBYEI/C9rGBboTrbJcTyQufcb3Z/NQ
    q4GQ+akuNLbMouBMdtE9smRnrDAcYR0sCVYyjKi0+THj+SRwr+QDXeVEJiZob9coXJGzV5
    4bMVRKMOxyDwo+pdO9LfkW44XJCXTxOaL+kCDXe+npcpCn8mXVlRZPJweNSR9phtazztQV
    kBStIkoGOZTh1LGx9IC8m0WV+hZrfcClWfZJQYyIucAFgIeZ//CUw2KaGWHUw3BLMJuh0f
    yGZ+Hqdm9merEYVHCMACD27tWNPoW/B6VVV5nYSLYYVsoMyTJBStE8t5U+BiRbrGW2ifzi
    iYv2pDyv/YuQyYXHTsttBzQj3Y82gF7/hL3fmIAv+83lzDevqplKClnduCx9ajfRCf1oKG
    4WSFoYh4yWSuaBltG6GJsT9Ya2sVLE7gO3WCtYlV6nzxOdoREKrF2Cp2JnL4yO5VpRSFku
    KKCTfdZyfZQX2xitQzyeRYJavx27ZpsyXh/fpcztHmcYTKj3lxHeLhGUJiUw
X-ME-Proxy: <xmx:D-Mna8KMsrVnTU38jh9bP5zKlWwUoNH4NgGvAHRmhL_BxU6ijMoQyQ>
    <xmx:D-Mna3rNZmnKMoO3HPIfUmoQMDNqIopVxS5MnMspNEo929ZwaOLz4g>
    <xmx:D-MnazJDevsNDDMQyor2hohUdpaj9RhVm_1UVRFb_aW638DyGvYrsw>
    <xmx:D-Mna0RFm27mUnx7oN38uezE-9U4VmkxzbAkEfa2wxW-YnZYTmpT0w>
    <xmx:D-Mna4rgQluxvFbEZTPJZcg5Y-sqSo7dYxcYIqDUiG1X3jwxwXXTFUM->
Feedback-ID: ie8e14432:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 20 Dec 2026 09:15:42 -0500 (EST)
Date: Sun, 20 Dec 2026 23:15:39 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
To: Daniel von Mitschke <hello@danielvonmitschke.com>
Cc: linux1394@lists.linux.dev, linux1394-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] firewire: sbp2: use coherent DMA for the management
 ORB login response
Message-ID: <20261220141539.GA332498@sakamocchi.jp>
Mail-Followup-To: Daniel von Mitschke <hello@danielvonmitschke.com>,
	linux1394@lists.linux.dev, linux1394-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org
References: <20261220092817.GA312616@sakamocchi.jp>
 <20261220104108.61140-1-hello@danielvonmitschke.com>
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
In-Reply-To: <20261220104108.61140-1-hello@danielvonmitschke.com>

Hi Daniel,

Thank you for testing quickly. I'm glad to receive your successful report
and to identify the cause of issue.

On Sun, Dec 20, 2026 at 11:41:08AM +0100, Daniel von Mitschke wrote:
> Hi Takashi,
> 
> On Sun, Dec 20, 2026 at 06:28:17PM +0900, Takashi Sakamoto wrote:
> > Oops. v6.18 is used in the Raspberry Pi 5 board, Please use the following
> > patch with the expanded macros:
> 
> Thank you, I tested the expanded version on the Flextight X1 (Raspberry
> Pi 5, BCM2712, TI XIO2213 PCIe FireWire controller, 6.18 kernel). It was
> applied to the unmodified sbp2.c, without my coherent DMA change, so the
> response buffer is still mapped with dma_map_single().
> 
> First, as a control, the unmodified driver:
> 
> - insmod: "logged in to LUN 0000 (0 retries)", then "error status: 0:9",
>   no sg device, so the corrupted login response is reproduced
> - rmmod: "error status: 0:9" again, the logout fails
> - afterwards the X1 refused every login with "error status: 0:4" until I
>   power-cycled it, presumably because it still held the old login
> 
> With your patch, after the power cycle, same procedure as for v1 and v2:
> 
> - insmod (login): logged in to LUN 0000 (0 retries), INQUIRY ok
> - three bus resets via FW_CDEV_IOC_INITIATE_BUS_RESET (short, long,
>   short): each time "ORB reply timed out, rcode 0x11" and "failed to
>   reconnect", then the fallback login succeeds (0 retries), INQUIRY ok
> - rmmod and insmod again (logout, login): ok, INQUIRY ok
> 
> No warnings in the kernel log. So the cache line sharing is enough to
> explain the corruption, and your layout fix resolves it on this hardware.
> 
> For what it is worth, the Raspberry Pi 6.18 tree (rpi-6.18.y) already
> carries __dma_from_device_group_begin()/end() in dma-mapping.h, so your
> first version would have built there as well; I used the expanded one as
> you asked.
> 
> Tested-by: Daniel von Mitschke <hello@danielvonmitschke.com>

The v2 patch has been sent for v7.4 kernel, thus we have enough time to
work for the complete solution in this issue. I suspect this is a cache-line
sharing issue, and in my opinion, replacing the existing code with the
coherent DMA API is not guaranteed to work on every machine.

The patch you evaluated leaves room for breaking down the
sbp2_management_orb structure into several smaller parts. For example,
both request and response fields could be kept in function-local
variables rather than being placed in the all-in-one structure.

I suspect that the sbp-2 driver has been extensively tested only on
machine architecture where cache coherency is guaranteed by the hardware
itself (e.g. ia32, amd64, and 32 bit ppc). It is quite possible that the
driver still has similar cache-line sharing issues elsewhere, such as in
its handling of the sbp2_command_orb structure.

Could you please check the offsets and sizes of data structure, taking
cache-line alignment into account, particularly for the memory regions
whose addresses are passed to the target unit for DMA transmission?


Thanks

Takashi Sakamoto
