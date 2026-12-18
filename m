Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603118;
	b=YUv7GU8bE+ar/xmLibMHcD/vJeVtSYCyISXMuE48VkErDa/+47YUEcbph6MWyU7E1W7b
	 XVzuQFkpRiM5fKL+LZb5m5BRx0RKJJJdublEqP/uJCxJ2kJG6aDvSEKXQvguSjZDIVzGa
	 CV6BKJONuEhhhhaT4IXGqStjm/pprybDY6AwiyWP7n9rjgm3pQSEAoDYJ3DOziP0Sfv/2
	 xyd2T+NRxTRqhpm2gagG3H255igpLyHZhhGzzIFZ4eE7s+pSdCpJfEUXuKJjeqybNwz+0
	 OYYpE3X35YTTldZlxxqnXsdiDmQyN2WG3V6iEOZtl60S/ws5QcxpbwK8MDLPG+rDmdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603118;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2yitmm41kN/LirYDo1xxmnD0k0sT5vYG+eW34WAxhrU=;
	b=sN7iXrI3P0Jh/GSSV36yb/jIS3B8nuofKbV49NM6u63KU9D2XFrdI0fZnzTE8KWtwVCH
	 UWh2Bj5bMAUrXxTCfiS0LJ6MOl0+iEy2aVa1dLXFWcYVScWGMvwbi5A/1aXHhxHNqBZoU
	 93E7R8CTN5gCGdztiArXZqsX73yJHM+mHWVFQlUsCPp/xHhTjrSKx5JctAuBCzhfBRG/7
	 eP819XSt4N9XNFPS6zUP4t0XzF3ZiAiZfeZQuJohwaJQbdUPYCEu1Dvj+qXQmmkjKyCg0
	 MZSjtxvb0MFcX2RWELWrTL3VVVxV4ARbtV3/W0pM3kjK7GbNRvGaL9NC4NOycWfkhQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sakamocchi.jp;
	spf=pass smtp.mailfrom=sakamocchi.jp;
	dkim=pass header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=M1eLPbs+;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=eYZEElsW;
	arc=none smtp.remote-ip=202.12.124.146
Received: from fout-b3-smtp.messagingengine.com (fout-b3-smtp.messagingengine.com [202.12.124.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF331606A32D
	for <linux1394@lists.linux.dev>; Fri, 18 Dec 2026 14:11:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF331606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=M1eLPbs+;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=eYZEElsW
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.stl.internal (Postfix) with ESMTP id 12D651D000D9
	for <linux1394@lists.linux.dev>; Fri, 18 Dec 2026 09:11:57 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Fri, 18 Dec 2026 09:11:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sakamocchi.jp;
	 h=cc:cc:content-transfer-encoding:content-type:date:date:from
	:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to; s=fm1; t=1797603116; x=1797689516; bh=2yitmm41kN
	/LirYDo1xxmnD0k0sT5vYG+eW34WAxhrU=; b=M1eLPbs+4PROafb46KVM3hLxu0
	E985h74S/iKmrHnceUrD1TyzsP3BeuT12cpeStrnEWVHJogeME4oYi4KaLVH1wXQ
	PjYy7Xi9d9wjgs6kNQTxketb06QLZpCTgxdRjdD2gO6Jhl/9sqPpFoOOS8tY5fNG
	q5twU6IQ7Ilspa7p+6HZsYfzKVMtdrDBaF8XiHG2uvAiJELW2R4HynRFSlFtHwhj
	Y11MX/aYiL6ofJrxBlJDe29blrsYdJIS54SqQsCrUz8GD6JfBsp0k0Nk26tKkxrt
	4ZZiwVSAVwULDslD9Vvrv4NH+M/BB3sOj5pplEmbeTpccMxLIzznYpa417sw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797603116; x=1797689516; bh=2yitmm41kN/LirYDo1xxmnD0k0sT5vYG+eW
	34WAxhrU=; b=eYZEElsWlTH9c3x6oBgzdUgB3pTnMhl5qr7wBr+fkWFowtw9Y9q
	zCnw3OsK3h0khd/gma2vguQnFiU82bWzjms0Tq2mZWFKY1vu3JujIsvGFOaTtW7z
	iC2aHXRmTSQfdHoxQn1J4wZW/HkmHEUGSdfbpCl6uU/i5OsevwQ7hjfozlo73j1B
	uO3x5L23n7fYruHKv0IomiKHpl7wkXT2gY5xx55wRQSICh6eti9w81MwUqbYjxC7
	oknG0elgOtBaNoQ7mpay07OdNdUFvRr1Ya3A11wkod53ro8o1HUz0GQ/YDEcyZDI
	IblVEO5uobhm8sxKvlkq3mqF8HkOXmz6aQA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=sakamocchi.jp a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797603116; d=sakamocchi.jp;
	mf=PG8tdGFrYXNoaUBzYWthbW9jY2hpLmpwPg==;
	rt=PGxpbnV4MTM5NEBsaXN0cy5saW51eC5kZXY+;
	s=fm1:rsa-sha256:gg0MagqfdzvFM8AOavL5OV/gx8m7hSxMArP7uc1CScl8CUJ
	h8Gfxa5ceGIa3WyTqZoOXY28Y6W7+OakyHTFaRPo1sfOXF7hPTR8ZmuCWmrFcome
	8RaGLsi88b0wIQ/iTinBhGdnthzmM5rH3kmcDqrUn9SwsmpQ8bgN6y9jv5XYwkYT
	Zk0njYivX/dsN0+7KdT14PaB6QzOtEcsmGFNues2CMHS0CEVMmmhhqCX6iILTB3b
	RQIHO+45b2xx82PQFybdyjoQNywyhd5oO62Ypn8waH4HAhiJE9Fld2+O2CarPypp
	F+jU1f2RevZWgbFJHk2BD8GphFKVWntXN5TeWxg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:ENv3XYwLnrf6qkV33KFxpCu6HtobeVVS53dVTkoKZJc=:8clSgHq55/wJKXoiqCMN9mxDQrFmVzzVcH71sscWb8s=;
X-ME-Sender: <xms:LD8lax3yL1ozzC2dXD0X2TnhozxRoEiJrFRssD0MnIzaRicDHCYXLw>
    <xme:LD8la-HDP6s0h5gT-cztmzGj-Cn_bHBCdrFtbppWcnz3YPEiifpaX4kgzXNZQXbPe
    -a7F9QxVhkJl3ebl8Zrf5h5isIuaujB8ARB-erF1Jq-qAPeusTbHYI>
X-ME-Received: <xmr:LD8la_iC1xkvea39g_UDQSZ9GQ2wPvUQiaZYueqUJJkLo7SX2zPfNpA4MwZwDMxVG_c0seqoCKu38BBjbfopfPphfzRGtLqSxnClsy5q91KP>
X-ME-Proxy-Cause: dmFkZTFZ9rXeXsRh0+1UcTXgPnlAdHAOGXTffwoJVc6362QWNXj6LeDefizASR+AX1JfE/
    Ei8Y++062Rn7zq0Yy0QhtVAaJzzs+x5vylOPWjOLGOi9J+T08hvS5cEUY+e0qGVnmpqw4P
    wYvZ2YqLT9BOHjdy92U5WrL35U4vq6lhuozJ47G7nqQ0tWpO9eu/lUoO4o9udhn3Rm8/Ul
    Nf4Xv1Mq8j334StKG8hQHJd/UJcGqO3CwWF2yDwW9QpSZfzS7tEh7XZQx4VYrqF2w/aFeN
    eevxRIZOTH+3ozAkmbzQR/Fq44AnAbBqLtl2lDpKLJmUSZHJD05Hw/IUZvEYKwrWmpgXpe
    ZU+d0aL2Co7kMEe/jGSyYu6iUxTQnOWIRlEsgC5miEq8Rg91ZIKqX7PGbk6RemPLAW6P3w
    YVIDv4gR7+sjSXE+7PKRvMA2rPWfLQ+YPBfhoKCt/Vb+mH7LDimrx+YWD0u5kEhay6z4W+
    zBxeKm+2ze36+IDqNQvTMO92L/GKwZN8YS1XKZVtSfEClR2S89kTksYWvwpatrf3PuImhu
    pjojADjLSo/FswT0Wg9Nea1LaZ7If9TDOX6dJ3N+jG3sZPBO4b7knn+OzmyoSSK4OV0MeC
    qTcC+u7olokDU9ZE5kLtk00Ml01vxcDoQL3B9g0t8dJTnIAk1IwlEKW2v7qg
X-ME-Proxy: <xmx:LD8la5_c55QIg7PvxR0vzimljpkpeJBfdDgVbT3Cvwg244V3l5jpwg>
    <xmx:LD8la2pHSuVUr8-qaO-6EKC7NuGd2G7--6v_1bmwF6Cu3hYcmnJ0EQ>
    <xmx:LD8la4-PGbw1V4vLLSCboRjA13xhQ_QRjNbSRpSwzi_AkyHBv8fj8g>
    <xmx:LD8la6VMRUNdtTYJzpOrW-o_5zmuGo4Fmv5EbVxf5lH--gGbINR7-A>
    <xmx:LD8lawa8VFvG69K0_g0r6nSrO68PEPfEE9uqhK1BQNOOOQqHh-PnhDWf>
Feedback-ID: ie8e14432:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 09:11:55 -0500 (EST)
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
To: linux1394@lists.linux.dev
Cc: hello@danielvonmitschke.com
Subject: [PATCH] firewire: core: use NOIO section in inbound transaction handling
Date: Fri, 18 Dec 2026 23:11:52 +0900
Message-ID: <20261218141152.228888-1-o-takashi@sakamocchi.jp>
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

The SBP-2 driver can issue asynchronous transactions during memory
reclaim, so their response handlers may also run during reclaim.

Use a NOIO section when handling inbound transactions to prevent
recursive memory reclaim and allow the driver to safely complete
outstanding transactions.

Also document that transaction handlers must account for memory
reclaim and apply appropriate memory allocation constraints if
necessary.

Signed-off-by: Takashi Sakamoto <o-takashi@sakamocchi.jp>
---
 drivers/firewire/core-transaction.c | 4 ++++
 include/linux/firewire.h            | 3 ++-
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/firewire/core-transaction.c b/drivers/firewire/core-transaction.c
index 0ebe70a4d440..f8cd60c3f598 100644
--- a/drivers/firewire/core-transaction.c
+++ b/drivers/firewire/core-transaction.c
@@ -935,7 +935,11 @@ __must_not_hold(&card->split_timeout.lock)
 		return NULL;
 	}
 
+	// Allow the SCSI over IEEE 1394 (SBP-2) driver to complete outstanding transactions
+	// safely during memory reclaim.
+	int flags = memalloc_noio_save();
 	request = kzalloc_flex(*request, data, DIV_ROUND_UP(length, sizeof(u32)));
+	memalloc_noio_restore(flags);
 	if (!request)
 		return NULL;
 	kref_init(&request->kref);
diff --git a/include/linux/firewire.h b/include/linux/firewire.h
index 9c563fbdbbf0..ae00a7354a87 100644
--- a/include/linux/firewire.h
+++ b/include/linux/firewire.h
@@ -364,7 +364,8 @@ union fw_transaction_callback {
  *
  * The contents of @request are opaque to the callback. The callback is responsible for calling
  * fw_send_response() for @request, except for FCP registers, for which the core handles the
- * response.
+ * response. The callback implementation is also responsible for ensuring safe operation during
+ * memory reclaim, applying appropriate memory allocation constraints if necessary.
  *
  * Context: Process context.
  */

base-commit: f8e7e34610a3e32f849ff30b4781902f1cd5c529
-- 
2.55.0

