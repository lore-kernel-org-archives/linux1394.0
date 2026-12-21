Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847656;
	b=yS6FeVm3efQq+5vAMsRV20vfTNdmbk+g5rCZSADZcWUQDdqaHu3JDGlUqJ3onxuOXZ8X
	 AjfzIc3vwez1LxyIjiAkm4C4/u9YkVihLVrh2RPU4x+X4iSQX5/zH/WJf1kBnDSR0ivek
	 3tNgN+cT84DqGF2V6FYIiKp6CiM+sL9JVZJQsQEVd6lof419Xz/ZZ7FnvRPyvvSSFDqcF
	 LKluX6MbY+h8omEP7ZNkraywbsRUK6Ke4Xgh4apxalYKQTnjAjGhrT8zPXnWlOXQyB0t8
	 hfTzwoDUa2wcEEkOZ3XulPmYsTJ/+CwXF/niVRFFusns8ev61yYcsbTaEK4o/3wALBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847656;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=smkOpqXwTqFCe/VB1CGwyoRddcjLeA3AbOPN268ajuM=;
	b=s+IC/soVdgknRrFplbfpVBUVaYulJPv7HzT0yUdNG1GMKu9P6hbhAgOTQdzOW58KHF5R
	 P6Uc5o+JyGXpOf3tOWVkAQp6BykXe//xVjf18JT0539ANm32ZTLixkkr028H4aHAsTOpj
	 kk3cXn+x28EPRZu9NzhNC4yB23gQwkgn0+x1A2k0A+V8SS8QgqDX3pt4mFtI8PO4vrB/D
	 zZ4Q1qdIEPnT4lXdHRsqIV7okGWFNvRtW1Z1QJtBszXg9/6itGI0iSJ4vOrUlz1AzY2jH
	 giHe7RImeY2H6+sBEaACco2B2iA2MjV96dzTDWAxptdWhL1JtzlMNbypMm/kUD74nIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sakamocchi.jp;
	spf=pass smtp.mailfrom=sakamocchi.jp;
	dkim=pass header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=CgxAZnYb;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ciaSQDSq;
	arc=none smtp.remote-ip=202.12.124.148
Received: from fout-b5-smtp.messagingengine.com (fout-b5-smtp.messagingengine.com [202.12.124.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCF8E606A31A
	for <linux1394@lists.linux.dev>; Mon, 21 Dec 2026 10:07:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCF8E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=CgxAZnYb;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ciaSQDSq
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.stl.internal (Postfix) with ESMTP id 0D0221D000F7
	for <linux1394@lists.linux.dev>; Mon, 21 Dec 2026 05:07:34 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Mon, 21 Dec 2026 05:07:34 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sakamocchi.jp;
	 h=cc:cc:content-type:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm1; t=1797847653; x=1797934053; bh=smkOpqXwTqFCe/VB1CGwy
	oRddcjLeA3AbOPN268ajuM=; b=CgxAZnYbVpSOpkatSanjiZuCvItuqOcn8htI3
	ibC9ov5ePHyb8NojKjmFqM7ZonU+SMXNUw0Ybx3mS8VlnUFBY8Yz9LMRJyYLtS/r
	F6+QXLPevJNGz5vpPO00/mOAxvJLme4sXWSUkeA8gz3tmteJqMW5eDN2Wyb4Z0Qz
	a+Lz/lLVzEYjdhnCat3glBBo8bTRCUJbQMYgXJ7mUmkhZyLzx6bKjyu30NYBP8v6
	m2GSdsoHBrzD7J/Ejj5je4556nzgZV0dNvsdNdaBMQH1lWi82bgXqLDW60L59HrR
	Qe9qTebMehXVMDOKyv0daRFGbsCN2Z3la/VOGyowCGXY+YWbQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:message-id
	:mime-version:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797847653; x=
	1797934053; bh=smkOpqXwTqFCe/VB1CGwyoRddcjLeA3AbOPN268ajuM=; b=c
	iaSQDSqyVJRLOFFvfWVtCe6luJ2KDI7xg49rN/8Jnl0lVfO4kuLYjtIDDbJnf5B6
	aIFyLspaddM+zDVv+SyUMnO14r7kO27TxRt1BFrbcXWUiNxeRerLMk73pJVkFtbk
	EsCW0OZWnJRXTzCHzPnbVp/oMxkjZTbVa+FGS+FlwL3OJIpil0oaQ9JnfEm0we9S
	OTFIlgav6219K9upDiuPCZjANxTVGjZ2jyQkRx4IxwB2PoilXRw8+kSIqLSjFK6e
	pzGXLBidlnCcfZGW4k+JIdD2wYor01nbdg1KnMqq7wyE5AI4avYGnqgBSf1kkn3R
	7z3dwNgS65B2ODUo7AUXA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=sakamocchi.jp a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797847653; d=sakamocchi.jp;
	mf=PG8tdGFrYXNoaUBzYWthbW9jY2hpLmpwPg==;
	rt=PGxpbnV4MTM5NEBsaXN0cy5saW51eC5kZXY+;
	s=fm1:rsa-sha256:DSXjjVAZCryBDq7UCK3Ho0u62rL0a+EkqxBYxv35+4vPAW4
	ZoaFtp3k7DxBUq9PgdMONKIsJZ5y2rHp38Nhfy1J7PfqGNdQ1wkL+3Nkc/xx1I8a
	f6ZkpCg2xzHPRbJpN7oHleygB9lFpNas9TOSpQ51lMd3roysg2/k96zx10LKttIL
	xf2CmP1jGZ0Kakx2bOlHqJLG0yLT1r3hvN4PxatS2RUurlxVhHex7Thp6yxoD6L0
	nKN4BOVeSKvF83mZioOEsytTju5orxibk9VzsQuISi4O7bPEzCfnkscTj5wr6Jx7
	9rs51SSYvyZvIxmotWKpPN5E6DUqmK++LoCO1vA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	mail-followup-to,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:zvTkdYMpI29fO5H6AkY50P2rH7vSJHrsRsnxBPr5A5M=:OcReLn9D7ueQ+fg4JaVkcrBxBmCC656pyVGFPd88/V0=;
X-ME-Sender: <xms:Zfooa1xe1Q0NaCT8FwlNFJC3uE7RAfwJXIDD6tY3V-QQD3mPfhujZA>
    <xme:ZfooawsjBqoiwyWvUpfklFOScv836AzwsJpqw4qVbxPHNR6vs6gAlZHAo5XA-lM_d
    vIArchzWAMHdnb4v8m-IPU526BCsBQN8Au_gs4pSkcc0Zbl3O20E1k>
X-ME-Received: <xmr:Zfooay3hJ0jMWx22AIPmrN89hUVL3NCNyeL9zP3M3ahWlA7msU-AgRTULrLgydLItPLhHBqgBY6LOasDFpzx2o6j0pELrD4>
X-ME-Proxy-Cause: dmFkZTGdkoGjNyT4pSPl5P1ruzhC7Lc9+r7fFOxBv8ggAbp4YzsLaP9YUUjmw3Ps8xldi6
    XQ5Duv1hq4s3foaGyPZNv6A8Z+Q+abGxivlL5/roC6e8PTVw3BLKcubE6/GwE6iHoSkF+1
    SIvjVIiqBx2G8PCkaexJ3rmAvEOkitxTz9eFg41j74KUF99b8amSrCA+iHHhwMgQRyb/cQ
    jJEx7pNd/DsHI9IxnL8NDvw1NO84T1sykRz95dlZCvAF6z2kaZKvZqTEIONRmcuUtaXBVz
    2enc5c3sKQLRAtafIzQ+8rpxqCBXEW12f+haaeS/GWZD/rnPh7wl+vu9++oJB+nLOu4/Bl
    ztr35oN4STszRVUrsuzHrv3iE/2JX4Q2fBpdpAaRxHTQT8iDe68KZ9I5VftasUQLuev8AD
    Ljl6jQ1gEqfe6LkGnk8kx1y8BkcXdfFPJsaeSa9u2yUpwrdovlAjYUyRXvQkumMc33c84F
    vQLILyh6VCuTH8dDfxV2ENvvl/vaihnPqc47Zcrl4feU3hiT9kro2262kHkavVmk9AKBOi
    /Me+DYlUjnqlPKdJJIDZ4WkPjDM6EIhjdAVWsR4AxQGOrFuSJSg8meHEFxyrN+4sG3018w
    Xz8NVeXhnwm6CmOUfAJ6D15faWAGZx5XbjrWktO2/uW7TlbadZKL0ochTzjw
X-ME-Proxy: <xmx:Zfooa7808kNGL1GrB8zxvhTPnfqookBjVuIG7wwxIKixZvsZZC-K8w>
    <xmx:ZfooazOiqm6n4rq1De8GuXaol9iwT6sQFANGGCWy5KiRGRLvLt20jA>
    <xmx:Zfooa_cLBrM4_NooMXkoDRAM1fU2Lvmw1vn6c-D0bbnFmTJXTqxnrg>
    <xmx:ZfooayW_HBf21ZaKkXjwn3WClvjQTPFQdIsbg5J9qyn0kmNO4DaBDg>
    <xmx:Zfooa73sf9TGBEuS2BuakWhDQR89lvyjV0sAOP6gye3ITxzlDk9z8Ys8>
Feedback-ID: ie8e14432:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 05:07:32 -0500 (EST)
Date: Mon, 21 Dec 2026 19:07:29 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
To: torvalds@linux-foundation.org
Cc: linux-kernel@vger.kernel.org, linux1394@lists.linux.dev,
	linux1394-devel@lists.sourceforge.net
Subject: [GIT PULL] firewire updates for 7.5
Message-ID: <20261221100729.GA462467@sakamocchi.jp>
Mail-Followup-To: torvalds@linux-foundation.org,
	linux-kernel@vger.kernel.org, linux1394@lists.linux.dev,
	linux1394-devel@lists.sourceforge.net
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

Hi Linus,

This is the firewire pull request for the upcoming v7.5 kernel.

Most of the changes focus on expanding the context analysis coverage to
the cdev layer, along with a few minor bug fixes. However, the coverage
is still incomplete.

Reviewing 25 years' worth of historical messages for the new mailing
list[1] has taken considerable time, leaving me with limited time to
further expand the coverage. I'm still working through the archives,
though.

Have a good holiday season.

[1] Announcement: New mailing list: linux1394@lists.linux.dev
https://patch.msgid.link/0c2ace2d-6827-48bc-88c0-7682fe08ceca@app.fastmail.com/


The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394.git tags/firewire-updates-7.5

for you to fetch changes up to 5acba893598faa9addd5be1252adf66242aad0be:

  firewire: core: use macro instead of magic number for mismatched gap count (2026-12-05 17:02:42 +0900)

----------------------------------------------------------------
firewire updates for v7.5

- Extend context analysis annotations to the cdev layer
Following the work in the transaction layer, this update extends context
analysis annotation coverage to the cdev layer. Isochronous context
handling in the cdev layer is not covered by this update yet.

- Miscellaneous fixes
In particular, remove bitfields from the topology tree depth and hop count
fields solely due to the general concerns associated with C bitfields.

----------------------------------------------------------------
Ian Rogers (1):
      firewire: core: widen fw_node max_depth and max_hops to u8

Pengpeng Hou (1):
      firewire: core: use IS_REACHABLE() for modular KUnit tests

Sreeraj S Kurup (1):
      firewire: cdev: Check return value in ioctl_get_cycle_timer()

Takashi Sakamoto (9):
      firewire: core: add context analysis annotations for address handler
      firewire: cdev: add context analysis annotations for phy_receiver_list
      firewire: cdev: annotate data length in inbound_transaction_resource
      firewire: core: add context analysis annotation to queue_bus_reset_event()
      firewire: cdev: add context analysis annotations for client shutdown flag and event list
      firewire: cdev: use cleanup function for outbound transaction event allocation
      firewire: cdev: use cleanup function for descriptor_resource allocation
      firewire: cdev: enable compiler-based context analysis
      firewire: core: use macro instead of magic number for mismatched gap count

 drivers/firewire/Makefile           |  1 +
 drivers/firewire/core-card.c        |  4 +--
 drivers/firewire/core-cdev.c        | 68 +++++++++++++++++--------------------
 drivers/firewire/core-device.c      |  4 +--
 drivers/firewire/core-topology.c    |  2 +-
 drivers/firewire/core-transaction.c | 12 ++++---
 drivers/firewire/core.h             |  4 +--
 7 files changed, 47 insertions(+), 48 deletions(-)
