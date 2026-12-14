Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240672;
	b=jpgOe2i+WPvDoByFqZTmgcbjG89ks5DIRoRpcVanb+Sdljv+We6bVj6WW99JDyvwVbZ7
	 7SXx446jZQTkvt08Ns0m8Sm4uOxN1nlyOyahqOXDP1nHA8i/bDjYQTXlu7eAgU7Ka82YV
	 7NYGMoZEdEMZa2aoxk+UsYO0x0iu56Gg9prJfs7Iqp0ie0R37+7M2oazMpxhZaifjtjH2
	 EuEx/piC42hc8VcnnhoRwMPdR66F/FhjMGJEUv6OiV8KjvL0oK6YQak0GJJuB3sfpuApZ
	 a1+gr7tAxUdLoGZG9C2NQhsZ3YlPLcL+HQFrQql0bTh1DuDFW3L+SYV/b/jjn6usgyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240672;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=XxL2kE3sIf6ZVdrd43mIhtRNabkUhJNTu+8WYeglC3A=;
	b=2g3n5wtNWy/usutuYOk8B2lwe2l1E4cPXMC3vuhF/pdXOkNgvC1ynUfHe6eDVbfUnG5q
	 b9YT5TMXbhPdc67S9i0HUSSaerGOk0ny+X2Z+gJZpIfpkVjkNPq24AHbYfPI0O8RJdAI0
	 XqGM6HG1876M/bQcQNoov1tNIlTpXp6n0AJZdwB6qOAxx7PvNQB2RNxY9wsOvKpbcvhqY
	 ZsDXNbKGmZWBO7JkAnBvMjh5saTvjv/MjErHQDpoePhMxH0uGfEHJkcZyc5HuS2eiYO0k
	 hy1qWxqPjFwmWKyDF1cd4wX1rJagXhvwNRLria1A9slQ+mtpZ3dly4JSf6GKNbOBZkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sakamocchi.jp;
	spf=pass smtp.mailfrom=sakamocchi.jp;
	dkim=pass header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=iIIWzbbW;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=zeGL1wEH;
	arc=none smtp.remote-ip=202.12.124.156
Received: from fhigh-b5-smtp.messagingengine.com (fhigh-b5-smtp.messagingengine.com [202.12.124.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEA45606A6A6
	for <linux1394@lists.linux.dev>; Mon, 14 Dec 2026 09:31:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEA45606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=iIIWzbbW;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=zeGL1wEH
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 4FD0B7A0058
	for <linux1394@lists.linux.dev>; Mon, 14 Dec 2026 04:31:11 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-09.internal (MEProxy); Mon, 14 Dec 2026 04:31:11 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sakamocchi.jp;
	 h=cc:cc:content-transfer-encoding:content-type:date:date:from
	:from:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1797240671; x=
	1797327071; bh=XxL2kE3sIf6ZVdrd43mIhtRNabkUhJNTu+8WYeglC3A=; b=i
	IIWzbbW4eEzmoMILnpHXRKMMA1J3NdN04QW81mDRq0tsxfBTI2aWKDONsSP/B7e3
	ys4BHzTaSbvsOmqtg6BSgYyEE0Vpmt/+n0KZSUnlekbCsirSVUW13yI3XvEzPUED
	z1AwmxYmuf5uT8U2Nh2B+WXiLrbcfqFEQXQ5QWkdBMQPi40gr6ZhnbQmlLDb6dlP
	ojXfemLJ1hqdUnYgV6Wps39dq09rUzqIXEzyC71xdMdbG4KbH3IyP3A9rt5x+V6/
	ltd6ihjYhMhAxiYiYwnLCez50CbF16RhcYPVvwU+tk2wbu4WCEdoVz/0mJkhh4/+
	bvqjA+F45AHQljvASR5KA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797240671; x=1797327071; bh=X
	xL2kE3sIf6ZVdrd43mIhtRNabkUhJNTu+8WYeglC3A=; b=zeGL1wEH0hC75s9+1
	fh3sbgo2y0+3Ps7AnYqnKVark+/y8kYEB5SsutqSIjDAha79gvK3flf5MurHod90
	/72W9R/2Z1UxKFJEi8w7U/nhy/RtO0FxqPbHomZGfFRtcnHiPnb84wriSRnUarK4
	i/suLdmEdT0xoR8PJBCUHPOLxwAlmjb3wgFzpv2xH9sFtpJO6ZOZY7x+I35Xcyms
	FBuU1jjexGgC2xC27xCPMUt/8t8XrBXe5lhT1XOaEsMEr7IYFIR0RgNt62rdwKQw
	fdAtXGSWu+BtOJ1oPa6yVXdl1XKb60Bz1KuZB6iGItcPvdeD9ZLnbU4xGqiqEnmk
	08hqg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=sakamocchi.jp a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797240671; d=sakamocchi.jp;
	mf=PG8tdGFrYXNoaUBzYWthbW9jY2hpLmpwPg==;
	rt=PGxpbnV4MTM5NEBsaXN0cy5saW51eC5kZXY+;
	s=fm1:rsa-sha256:mTjmTUpukSAg3fI2iD5sYYfaTEudlajqr9GGsACNOJamI3b
	S4qBoLBVI2a6Iaff2jLEITeSukPGgYOqwd5pnxAp9uWsXIlN+C38eRbVncetqxup
	Qe8YQ559Wfo/6w+6SIIWCV3mA0V1HaHoK0okkZd2J0uGZEWfEyp6Obs14f7G3o4g
	Mv1Og/to2t/bMgnHcLIoRG8DmPI3/FUlRZqigcpk87gGIUwSU97vcnRFA9feiLjP
	S1WVtx9/bOxRiP6tMJGIjZeNGEuOFgJGCpMHeZUupIamPN8v5wOhgrqwtzCeXm2u
	y3sSODLY6tYtSzIKA6+yc5KpXh3q8LhqXaliRAw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:OLaZ6RKbeOOfk0zFrKynBBkfMeftd8VObRWjbMILCr0=:fYsuNMtpt214KusMKcPp+q3p9yGKqPFoFbpa7yX//s8=;
X-ME-Sender: <xms:X7cfa7sWn76ksXi2Ozqwn0ZlF5yuYYYaGPGdt7vZdJB-PW5VWE9U4A>
    <xme:X7cfa8kwHkET5MiSOSNBM4v_XxKllJBLFzbZVZuOMi30vlLFXFTbrA9O6lAC3PAnw
    8Yi5H4_dloCiIYOi2DKzlqg-aY90kWkhMi_jXpo_bovTzkYUyiSeK9hww>
X-ME-Received: <xmr:X7cfa2tlzo69edOmWOp-ObVX3PDoGt96fJ6deZ7pLRzufYl2MqHHZSfDYUC_VtVQfIcPO1CKjwyj3y2qHWfsJa7498urmEoC4zEspyjwGNXm>
X-ME-Proxy-Cause: dmFkZTEgFf+ZHTesKfCfz7AS0/l5eoJube06PMUFWfD3zwtoVv+z32hgMrMHpnCfTtcI/b
    nchgJUQSOuh0cAhvOJzAshqbgvbaF3oErKqZc09nivWdG4TSb6DJ7VNOEZI7DjJnxn8Rv4
    ZLpT54Z3DPTg3oZSwCKMgX9zp+UYkMMV0CZDUdW0BbdUjxaRdCgMK5YUxgIijN1dVOzptF
    RXkTsiTe36LatdZ+9Ibgmu2F0z2Vxwc60+qOp8QdHlxLubREb02Ht8UNtJIp9kQarFt3eQ
    saK6OZCLaSR0XjfHLCDjYL8B06a3JHFy21W1LGWrHBuaReUML5zjKtp/oMsZjubo/TFtlk
    fyp6LM2WKiCihEoHI8Rj2UUqYa1kcVnNzF0s+OMUD9Fdd2spQ0wlCOri5O+8HyxGLFR2uY
    Q9Kv6HnECjqnatwO+L7iR3odfSAR465Yi32mqTFwLy7BcW9gPGVyZjyu8gdghce8GSKEcA
    1aSK9Uw5VV+e+rgWTp0h5nZ90pksG6NL8sC79l5Q8TTVg3LpevpttvQWKae/LSMAiuIco5
    cRwZtRpdJD6jam5mum89w2sFb+XDnbaXfq86kz1xzspWDM/wgvVfy2DPvdd5sVIOH/Ly27
    DJHmFqq1vOVFLDtjkZCKvOwB2TAdv6rJXQWojObCEBK0xVb4slJI/lQB6kFQ
X-ME-Proxy: <xmx:X7cfaycR0ugxlDHykeKu_3tXoyKMF23uJUvdy9kNfYRaCEdcC5_b_g>
    <xmx:X7cfa2xluOzOxyCQrynMe3rXJRiGOrCqhJBD__SK6sLafNELLo4ceg>
    <xmx:X7cfawFFUnYTfxecJvIQc3uTbT7VN-tK1wF1eRIWZwRq2HbSf8Ee_w>
    <xmx:X7cfayx9M3MRxVcfVfwAaJyqi1CxsYHGYyyCdNMacX7C70eQYMwDkw>
    <xmx:X7cfa3BL4DlEGgOm0VzJZbAtChhpSM2VrtkmApII4mDYOohFHaFIdl2g>
Feedback-ID: ie8e14432:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 04:31:09 -0500 (EST)
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
To: linux1394@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	linux1394-devel@lists.sourceforge.net
Subject: [PATCH 3/3] firewire: sbp2: update linux1394 mailing list address
Date: Mon, 14 Dec 2026 18:31:00 +0900
Message-ID: <20261214093100.13389-4-o-takashi@sakamocchi.jp>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214093100.13389-1-o-takashi@sakamocchi.jp>
References: <20261214093100.13389-1-o-takashi@sakamocchi.jp>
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

The firewire subsystem mailing list has moved to lists.linux.dev. Update
the mailing list address in the firewire-sbp2 driver's notice message to
reflect this change.

Signed-off-by: Takashi Sakamoto <o-takashi@sakamocchi.jp>
---
 drivers/firewire/sbp2.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/firewire/sbp2.c b/drivers/firewire/sbp2.c
index 31ee94ecb892..47dc3d8da8ce 100644
--- a/drivers/firewire/sbp2.c
+++ b/drivers/firewire/sbp2.c
@@ -1090,7 +1090,7 @@ static void sbp2_init_workarounds(struct sbp2_target *tgt, u32 model,
 
 	if (w)
 		dev_notice(tgt_dev(tgt),
-			   "Please notify linux1394-devel@lists.sf.net "
+			   "Please notify linux1394@lists.linux.dev "
 			   "if you need the workarounds parameter\n");
 
 	if (w & SBP2_WORKAROUND_OVERRIDE)
-- 
2.55.0

