Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797646157;
	b=r6t87r/NVyEFK4vAEwazDpA++dzreY2k0tdM5e/HdOJq/deQ7VvP3U8AvL9c01MZlmwS
	 TsttfkxOGEq/FOn3d+H9dpVE/D/5LQZ2M2mlOYe9QIDT9FiFpcmiJGt0KGDYiGk2/nbi0
	 uWO5cUr+ygUtk9ilgsKlsv1PgZJ1CAPWj4Pls+NsvUuRGQdI1z9ZbfrK+aaFFYyOYNbZe
	 HMQ6zN7gOLg4YIvhMeWNp2KDETUZntqSjhfyZWph9lb2ey64/DdUw8K/Q5kNvxLzQK23K
	 jEi9k4EvNA1WS68c/v4MIUeWw+8TNHBRkgHhss+pTgdVrfEkasMF2XJtTIuYDICqjpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797646157;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=ki+gqWsKi09WnElKAwFTCUd/IYBNFgU4XOnlUxn+A3o=;
	b=U1cwwepi533Tk7yLW4D+31M/FZdMb7wbj2kC+/lllNUBbA5PuUhCgGOUYenHDiz5+Cy0
	 I9dvoPPuLxkp0DR13JIAM2svWTfMpsK3ANmE3PT5nNK5kxsc8NmFy1ss7PEZK8cga31sp
	 w2BzVC6gCLKaK8mZXoM3mg3eM3kqe8wJXluSNXlZ4lEEirttFKV6MMyraoad/f0ObaVnX
	 6jnSZf+pPmCHNQD1DJwIE1aP78WzvUUEDeiKWzM8uv2HZ8E/2ztPqEIHKXC2IKsnvbWFs
	 ugOC+6q0EczuHZBMNNTHtN+4tglPCgLuxJchsGxUZ2ILOGlJ+oGWTGPAw0d44CXiWpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sakamocchi.jp;
	spf=pass smtp.mailfrom=sakamocchi.jp;
	dkim=pass header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b="ni3U/G0r";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=TbOydWB7;
	arc=none smtp.remote-ip=202.12.124.158
Received: from fhigh-b7-smtp.messagingengine.com (fhigh-b7-smtp.messagingengine.com [202.12.124.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68872606A32E
	for <linux1394@lists.linux.dev>; Sat, 19 Dec 2026 02:09:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68872606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=ni3U/G0r;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=TbOydWB7
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.stl.internal (Postfix) with ESMTP id DE9CC7A014D
	for <linux1394@lists.linux.dev>; Fri, 18 Dec 2026 21:09:15 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Fri, 18 Dec 2026 21:09:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sakamocchi.jp;
	 h=cc:cc:content-type:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm1; t=1797646155; x=1797732555; bh=ki+gqWsKi09WnElKAwFTC
	Ud/IYBNFgU4XOnlUxn+A3o=; b=ni3U/G0raB8OxX4GZMAL5ZVV2z0jD+7V1831r
	Vjd3x6FoZbBMOyT8JLtIJ4IXdD8Sm9vrb0t8OowhZGUq32NuXZiDMvp8Ze4d+hT0
	XBJdXAMFGQ0M4dxBA5eDtWLeg5DY+xAOTtB3lcgEm29B/FvEQHTWaTO0iz2ZtJ6I
	+5ZgmMAYONWqBLMTvfFyBaDQ64UYMPx35DmaAAtBk3dkWiLMvGL//vQcldqbcKEv
	mrtPYtrtUPvbcWe/A6T+4A5F0VWyeeElhwceQW6J7AyHOLClM9tQcR9dEjgDB2A5
	fG4DjxCJDE1d02AHvz0l8QPVZUAaOBVZ4nreXe0fA3Csl/P1w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:message-id
	:mime-version:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797646155; x=
	1797732555; bh=ki+gqWsKi09WnElKAwFTCUd/IYBNFgU4XOnlUxn+A3o=; b=T
	bOydWB7uChHUQsIF27c3URpb8VtTrZNe5mK0CbZpkgfvSFVoLd5JaYyK2Tguv3Lk
	yl6Wxrll0P+ELv1pWU3OwodOigbnCp4b1uhzR6VDXG4ieuj0WKxcER5bjERNDf7u
	j1JiBfwOEyAHs9LE1KQoEMGgouU9eJ63KX9heC2FOBfv+M4Lo5FwUFz9dMhZVdQt
	xQJwBP/VvDfWbSjqNMeh4Sbpo9gz3QcFYAs4mN4wBNcRQ5FqwuD7dZTA4S16vMlN
	Dx0Ri8l0F4tyGomvZPSDLeD2jeqwDy4mJ6/WEGh1mG2MqGt2i2XmQz2y52pydCLQ
	ivIocethJoVQTSl28igLQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=sakamocchi.jp a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797646155; d=sakamocchi.jp;
	mf=PG8tdGFrYXNoaUBzYWthbW9jY2hpLmpwPg==;
	rt=PGxpbnV4MTM5NEBsaXN0cy5saW51eC5kZXY+;
	s=fm1:rsa-sha256:Req5uU76VeZlF8m9fRKSpgScX/C1IFJcjIihDx2XwcfdwWX
	Rj4iK2I+L8JgiCtXEVrM52nz3oDyp43hq8+u67s9mvuKkFOUMa4umMvSt87WPkLX
	hBeg9LMnKmD9ml79LV37snnpfXBIBvuXoCO+S30KEi8vBMiET6rkl318Hk/8uGPr
	pu5t/AtGPcMuM9jLgKIEudeEW+0PX3W7a1PA5sUmhlS2grXzUAERs2+V1+xj6GAr
	KM44owmAJa7OcAF/uetfsNt6aJjDoz0Ri+JspdW5eOBaz7+EMVJQeqYafVHSf7we
	TGrF2jk8AlFJ0zYp/HWuZAMIvO7MjMU90Mu5rVQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	mail-followup-to,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:R910W+0e2nTVRb9ky8/m6yy/Cl6WXxqn6MepYSWol40=://gP2AyBcgEM6tryDjh4zcTtAhb0uhbB9LT8Y06k0d8=;
X-ME-Sender: <xms:S-cla0CaTrLgm4tm7TokdX1jRw4w8JX-j8BdPpaTGvzcVu6DaFN2KQ>
    <xme:S-clax97o4vxH5JCpUM-wMbmG7_eDQtZvbj9uAtzaXwJPELzpfW5To9LlHrnZucP0
    poeBbrAed3ci28PN7mLOg_ee21wW90LzjPJAk6e_ULl_zLsYby7j82J>
X-ME-Received: <xmr:S-cla7FZuD8v7p6ntXEyYUBS_uSjRE-K9HPnkXzk55rm0iHPIwOA2dzABcgx7q5Hrb9iUdHNkzCZ62S7lzoB_PBHAgsOm4w>
X-ME-Proxy-Cause: dmFkZTEdDHkF6uFf60ydlqoCiFHdgkad2P/ilB7Ty+lk15L+pmQQmjJqxnQWCakOR7uAkm
    OdJRpJ+leWfn+DXzziNpYQYk5PMd4Lpd0pFpzKidaBLv/BASOUR7MeScIn/tDcEJIrwvmC
    KZpxICB9r/UbU6Ypy+YzF1RVXdlNhcYgXANWnfK9WfLSgIQmShndl19MZRO0NyOPJ6o/TU
    ju2d1wB9BeKbr9UcMI81OXSKvZWqfTYqdoHiZkUbKPb8PP9312FDLTltmq//L593NIZTaZ
    kf751bMD7VermjaWJV5I+8Mqe14cYdUPxelPuoZPLcDs7QhLGPdVYr+86diZKpSen9EPYP
    1QD3SfRS8mi29bdZxINXSEKs1BQhN51OELvzvk2mr6zqpcB+8Cd1yshkUyIfkCcyJRWJSr
    MdrpSo/yMHctajewkNW7+dKkAeZdVpl+WYUP0JUvnKCx3UK+fg01Dp1+1Mgp8/9VHUo5p2
    D75iINRy8VpL5QxFK3s2D1y/X5Z95NhLvaKRZPpMhiHlAkNWXKkQb/tnuwPTTJwo7PXRDa
    bHNeBYxViIBBQGz55lp4hN0vzehMNu1mq/RJGZ17hUNazwqJ3X7PzRLy8UMbt9kcEWrQcJ
    czLDlA3kuGwQvy2i3mE0bXgDHPR/UTfJo9Kbzmg0yfBH9gPW5enj9D9Ujlkw
X-ME-Proxy: <xmx:S-cla_McbAqno57h18mZ--kbdcJNas57jNxb_qnKJCSmM9IBsQx77A>
    <xmx:S-cla1c4IZ8Qk8bMWpWU4T9zNKXpNLc3S6yFNrCBRiZbvJaom3UAUQ>
    <xmx:S-cla0tRmIHV6jRhSf4-4VuolfRgOl4YDm7SAsGYwoHuDdfhrqT2vQ>
    <xmx:S-cla-m7HTeAjhHnKP4A80987GIesve_TsQ_wu3HoSKCm8r9TbVb0g>
    <xmx:S-claz9so8lWWrdm_Qq1s8JfbTGIz36dfjFHktDbLJd_YUt9_eNdigIO>
Feedback-ID: ie8e14432:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 21:09:13 -0500 (EST)
Date: Sat, 19 Dec 2026 11:09:11 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
To: torvalds@linux-foundation.org
Cc: linux-kernel@vger.kernel.org, linux1394-devel@lists.sourceforge.net,
	linux1394@lists.linux.dev
Subject: [GIT PULL] firewire fixes for v7.4-final
Message-ID: <20261219020911.GA243573@sakamocchi.jp>
Mail-Followup-To: torvalds@linux-foundation.org,
	linux-kernel@vger.kernel.org, linux1394-devel@lists.sourceforge.net,
	linux1394@lists.linux.dev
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

The following changes since commit 0c2bc7e77f8a46125d6da37a048612fe7dd4be24:

  Linux 7.4-rc7 (2026-12-13 14:02:06 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394.git tags/firewire-fixes-7.4-final

for you to fetch changes up to f8aaab592f5d58c013937cb5ae673e4a50b868ef:

  firewire: core: use NOIO section in inbound transaction handling (2026-12-18 23:14:46 +0900)

----------------------------------------------------------------
firewire fixes for 7.4-final

* Update the linux1394 mailing list address
linux1394@lists.linux.dev is newly available instead of
linux139n-devel@lists.sourceforge.net, which has been used for subsystem
development since Mar 2000 (over 25 years). For details, see:
https://patch.msgid.link/0c2ace2d-6827-48bc-88c0-7682fe08ceca@app.fastmail.com/
* Adjust the SBP-2 driver for non-coherent DMA platforms
Daniel von Mitschke reported that the SBP-2 login operation fails on
Raspberry Pi 5 (BCM2712) due to corrupted response handling. As a quick
remedy, consistent DMA mapping is used instead of streaming DMA mapping,
although a more suitable solution may still be worth discussing.
* Use a NOIO section when handling inbound transaction requests
Following a brief discussion of the SBP-2 issue, we recognized the need
to reliably handle inbound asynchronous transaction requests even during
memory reclaim. The transaction core function has been slightly modified
to use a NOIO section to avoid memory reclaim recursion.

----------------------------------------------------------------
Daniel von Mitschke (1):
      firewire: sbp2: use coherent DMA for the management ORB login response

Lee Jones (1):
      firewire: ohci: Cancel isochronous work before freeing context

Takashi Sakamoto (4):
      Documentation: ABI: update linux1394 mailing list address
      MAINTAINERS: update linux1394 mailing list address
      firewire: sbp2: update linux1394 mailing list address
      firewire: core: use NOIO section in inbound transaction handling

 Documentation/ABI/removed/dv1394            |  2 +-
 Documentation/ABI/removed/raw1394           |  2 +-
 Documentation/ABI/removed/video1394         |  2 +-
 Documentation/ABI/stable/firewire-cdev      |  2 +-
 Documentation/ABI/stable/sysfs-bus-firewire | 12 +++++-----
 MAINTAINERS                                 |  6 ++---
 drivers/firewire/core-transaction.c         |  4 ++++
 drivers/firewire/ohci.c                     |  1 +
 drivers/firewire/sbp2.c                     | 36 +++++++++++++++++++----------
 include/linux/firewire.h                    |  3 ++-
 10 files changed, 44 insertions(+), 26 deletions(-)
