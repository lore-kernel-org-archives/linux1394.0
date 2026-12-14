Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240667;
	b=pPn9v8AWlsZ2TEbP2zqk/QhJJHUhO2Y3zMEHPXcbGt2I3IlFZF4sli+o0Jp9svo2Sy0j
	 vf6DXhxJaGwUvA3vzuviw+hLzkPFp2qM8xdf0B0bj2TUvSy6w+ICo9u5DzFOsLzr9GhGN
	 ZydQRN32l5zQNUSXF8FpRJQ3QAojpTkYJDIYiOeMn61kde5jcowuEa7JFIG6r4cUAXkwK
	 xr2FcIim0ok62KXWbURJa+cmpsFo3fv3CP5I4Z28HEdtynTfaat24F79WiNDUoYiADPx7
	 SPytXmzMksnYvG/i7pNHZmAIFMSmrf7uif7W2seFKHpFIn0x6xt/5+vVG8EPHxid7qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240667;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8uhDtw18JK+IWd8j0t2b+AZ2qqWso4xVl6JmAdb39Fo=;
	b=oB25X6nWaFW7avIHSCGiDjyxANZktX0zKPiwkJZjjfmNK/6Lureve7942njeOYe7xSqD
	 RQxjPhPpKLaltARQJAACH3cw0kxCv5hT8kHOXMKhv7WQSOpcQh9TgZPQRg69vC5WyoECs
	 z0dVDQgGM2ELIxiefPMt9w13sgkjjZD8VusTSI/vVqFlD980pZfIstSebBMBtnonfE/sy
	 rt0SGvEdp2fMWZnQf+b2qMsWNaN4gEYmDM+PpzqT5b6lrGa/E2HV+R22upQdTJurRJY6l
	 kNL3f+Obj+LF873ApeyvSHCgTez8fHFrlVfXiEPlI0dteMAn8euShQ5FN0bqEOecm6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sakamocchi.jp;
	spf=pass smtp.mailfrom=sakamocchi.jp;
	dkim=pass header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=aS5tbnnQ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=iHlUUdvK;
	arc=none smtp.remote-ip=202.12.124.147
Received: from fout-b4-smtp.messagingengine.com (fout-b4-smtp.messagingengine.com [202.12.124.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DB52606A32D
	for <linux1394@lists.linux.dev>; Mon, 14 Dec 2026 09:31:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DB52606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=aS5tbnnQ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=iHlUUdvK
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.stl.internal (Postfix) with ESMTP id 6FD511D000B6
	for <linux1394@lists.linux.dev>; Mon, 14 Dec 2026 04:31:05 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Mon, 14 Dec 2026 04:31:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sakamocchi.jp;
	 h=cc:cc:content-transfer-encoding:content-type:date:date:from
	:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to; s=fm1; t=1797240665; x=1797327065; bh=8uhDtw18JK
	+IWd8j0t2b+AZ2qqWso4xVl6JmAdb39Fo=; b=aS5tbnnQgUtM09jFZ8ZOTnwbY4
	BDnSmBAvi4ajyeJo2vExPIVnXvQtlL/xdRR3AnUt4g+4T6URLLfYG+ybLJA/bxMP
	AMVi9U0uoMkzkPuqkVd2n8CU7vS/dHuECFV6uTq70gLd8C4K0MV5YOlBguf3PPo6
	EIvAYKRbdCGEUsCmSDmV65HJkZ0v+HlAOKslxZaffXSONQvfXTpw0Yx313FKhxgq
	EST8CJdwMcF17pHdFdzQ7C2FI3IRek/BzU8rhDOwuJedxXzN8Xoib9l+OfbcXOQ7
	2vtgJxoAossXxYaNdd8zaD/USATehfYkyg5i8OaKDwTZpiZ4xKm1ShanLI2w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797240665; x=1797327065; bh=8uhDtw18JK+IWd8j0t2b+AZ2qqWso4xVl6J
	mAdb39Fo=; b=iHlUUdvKmuTDQiHwtQ+rd3A0Q81hk1kbkKAmj5RlMCE+JWfcY9c
	28o+NMlyJmue+qGDxAoZHnsb3jexMZQDWCS8ZbZ8Ujw8SVonWkWO7DA+PwDXgj1d
	nP97ETQuuqX+92ycplmTywwBjYNMM2+Iuz2jMAvs6EXf7rNv6hpsh53QaDJ00stI
	P+qEaO0wsKbXNj3muIMm5oAUWZFhN1AiqqOs/4s+iJfAuz753gVbfQ779owp10N8
	pIXJvlDAM+iaX9qTP06yC4foU60wo0v8nrKJ2/BVKrAIsGz6YKW28i0OWNWi9mlR
	cxfKGgw+HKRUcjjVrIobB92ulwFVLVb4L3A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=sakamocchi.jp a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797240665; d=sakamocchi.jp;
	mf=PG8tdGFrYXNoaUBzYWthbW9jY2hpLmpwPg==;
	rt=PGxpbnV4MTM5NEBsaXN0cy5saW51eC5kZXY+;
	s=fm1:rsa-sha256:Z2jMqA5/kBkgp8yscyLgiWRBUDfkJ2JUKDUonDMO7ReG0/J
	zBy1mZaA9esb6f7Mp8Ix59sKbC+OaukwnVvbx/U1CE8cP3RxUZcmj12RsijZLADy
	c++Twio3T5sn/nAdoe7h5tjCnrxQF+ky6sWhLCkAI69Owv395TuDr7OSlc4HfHH0
	P58wP0qWC7yRMdzjD4TJs29rbuepNvfFBEwPba0sVdZNLZBN7CYwjSrJPsx+RXLp
	EE/X/yb4W/F6kui6jV0jIwzx+PWHUb/zmCn0B5vLnQlxjHM3ZWLUy/MA6PoLo/fi
	wthWH0FcOP8WGf5Sg7AfnAoGmlh9NKGO9N+jqtg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:zyL3iZl0AvD/FGUZ1sB6LiZusZg782QRDZqciY0e0dQ=:k7MkAugCbd5/+royU1dNTr+JELd+maib83dswLIrnhM=;
X-ME-Sender: <xms:Wbcfa-gmsbhUXNOltcN5XyXpvet3JicOuz7XBuy30fhZIU6TmNwrXA>
    <xme:Wbcfa_KB0-Tfx0sONXNTjoi0Sdsz-dopekI3Hxoycpyq9FOthY3vfoX5mDzwBZF_p
    G45zkZ6-W5WjDoBX57aoehJahzMsiHRLyAZ693nX_iA4QvsIEjsJhg>
X-ME-Received: <xmr:Wbcfa-DJuInS8eShNbXCwhq2kN7e200ldtwRhngPgZPiR94YOjNDd9im_s4Sx_YGtC0viX9dNK8HGzVdSztDS10LJBM34qWYXXrbe8JNP3wU>
X-ME-Proxy-Cause: dmFkZTE+pZdOuysBcOJ/gX5OdT5g/0lZz2et007FULDrINHI5wprh29gdttiee0ha4ZHZJ
    MH98KsIMPf9fkj+aM97SKHvG+T6DbNgf3eRmhrI5vxl+LGFL7EQA4o5f11pf4PG3f9FwZ9
    2EhsUIgQwRZaQnrNCtW6/9Gqq0latsaoEyPqbstldJNLuymrJclZQ61+ebpM26cGUMqpz8
    aH2te3WnpS0ei4qblG4fPQvLHJe/MOHtbxkPd8Jr4OKOqxDcN2XMHcBhcyRocZhWZaJF6w
    o4Wahz+5MNyh+M+SexgvoYKeE5zosCjg5duFg5V/OjGm0MFyWAT347rsebSok5xzceEkAE
    rBMDJMOHkyA9vaRaZrpUTDYwvqFb4yHD0G+S82mCinMZ4fdu3i/Be3RW7ONVc0H1MjgHUA
    A5PbJjXimAvGyI/nZ+aabcD9zaiIvi7ozuSczboJLIh4Zszu6eyTornG1t++ldTkx7rHje
    1VjNFgwsQiq+eNVH0CcR5iMtlscJPrgKZxNONUn6x7TFvwWy9a3U8mkmkHRCs+QBMgvu8O
    hNYYkNPPJNP4UGEvY6+7ELWk3b7JR8iizyOk4iP0HKmIjkVmhCnXlSk7tFvKrqy8TWDEWq
    SAejUFVNCj96wnifwJCJ0hmexuTeuMjl4FCqXBa1Gv6sFUt9vORO2zSoIRgg
X-ME-Proxy: <xmx:Wbcfa_j0u2Z1Gk9XJRL-6AnVhhujATH7BDwkORJWeyXIsw3_raBn4A>
    <xmx:Wbcfa2krqO6ztIQT2aMb55n4OVj6jaDmg0o36M4d1tltJhWue9pbag>
    <xmx:Wbcfa7rfhqA4x0cry2rCzVBEkPPyODbRg_QahBJzD0-ykoCz8ltU0w>
    <xmx:Wbcfa_GTJ78clUi9jg6gy6DlwigHOPMfX4G-A9uRLkV0TNGbpvjfDw>
    <xmx:Wbcfa6GW093Th6RZCgUIPh-vqpnZp_vN485pyS0_IOk7uBqsmNORcbMB>
Feedback-ID: ie8e14432:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 04:31:03 -0500 (EST)
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
To: linux1394@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	linux1394-devel@lists.sourceforge.net
Subject: [PATCH 0/3] update linux1394 mailing list address
Date: Mon, 14 Dec 2026 18:30:57 +0900
Message-ID: <20261214093100.13389-1-o-takashi@sakamocchi.jp>
X-Mailer: git-send-email 2.55.0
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

Hi,

A new mailing list for the Linux IEEE 1394 (FireWire) subsystem has been
set up on lists.linux.dev[1], with support from the Linux Foundation
infrastructure team.

This series updates the mailing list address throughout the kernel tree.
If there are no objections, I'll send this as part of the v7.4-final
fixes.

[1] https://lore.kernel.org/linux1394/0c2ace2d-6827-48bc-88c0-7682fe08ceca@app.fastmail.com/


Regards


Takashi Sakamoto (3):
  Documentation: ABI: update linux1394 mailing list address
  MAINTAINERS: update linux1394 mailing list address
  firewire: sbp2: update linux1394 mailing list address

 Documentation/ABI/removed/dv1394            |  2 +-
 Documentation/ABI/removed/raw1394           |  2 +-
 Documentation/ABI/removed/video1394         |  2 +-
 Documentation/ABI/stable/firewire-cdev      |  2 +-
 Documentation/ABI/stable/sysfs-bus-firewire | 12 ++++++------
 MAINTAINERS                                 |  6 +++---
 drivers/firewire/sbp2.c                     |  2 +-
 7 files changed, 14 insertions(+), 14 deletions(-)


base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.55.0

