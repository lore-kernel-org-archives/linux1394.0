Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797640279;
	b=eKlX1ikLXstt+i91O8FoSuM2wak4HyBNpSxKIXRzJICs6+9qPm6XA3jBWUtyYX+F5kyh
	 8K7uXQKILiHf9i9uGYZJ2axxFdk1oI+T2gEStdI/XcVYkiIZeo+0rhd6ZFLnoBubxoykX
	 oFxzZ5yFIJUeeTptg5KZnm0Rxoyp+i45TpwhTtbsA071ljTT7ekuHRPhL0WBm4ozAItTu
	 Z5nPdOIPdYdTfZDKQD1IxnmqTxg5rp82Sfiv0l3WdzuOnSbFMSIm8iOOOSNMA9GerpNXO
	 1oWeq6/7/NhsV8s+saYzXxuAREJzoR3CCD/W5pcNJGz6nwAiGsQiFyLaOY2RoNVt1dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797640279;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=XMcX8N/7iLCWHHvOLG3nqv+3SSI7ch2ieS6l/IgT5B4=;
	b=PzNNzjxwrG7oety6DLRR6qQOMLZCRf6ws5I2nygW/d6kt7tZwc46VZZKzOqdoW0IU11W
	 wpOPfabm3T838MgvvjHHgL/JDgtOzABmBh5/ubxQDUDq0dj1T9txdbzu+PpyCdz24PJxx
	 2x8IRUHcD87h9HK53ze68k0PP9FaPVCg9ebtgGeXV+qHv4naAWkVLPJaTlBsrgQ/rUbhj
	 QdUsqd7JQe3A8JOTKDxLicHH0Sxdl3p7KcyNQ+MAtOw0zcrlHNfQlfWoAjifsaj0OtbBE
	 I8EHIfCql3cnVgdnQGey0naiTuhSWFdIoeVd6RPkakS07B5BPeTHwHXiF3sd+iN6Myg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sakamocchi.jp;
	spf=pass smtp.mailfrom=sakamocchi.jp;
	dkim=pass header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=NyfKCGWS;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=pwI7PhdZ;
	arc=none smtp.remote-ip=202.12.124.154
Received: from fhigh-b3-smtp.messagingengine.com (fhigh-b3-smtp.messagingengine.com [202.12.124.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A95DA606A32D
	for <linux1394@lists.linux.dev>; Sat, 19 Dec 2026 00:31:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A95DA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=NyfKCGWS;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=pwI7PhdZ
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.stl.internal (Postfix) with ESMTP id E2B317A0148
	for <linux1394@lists.linux.dev>; Fri, 18 Dec 2026 19:31:17 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Fri, 18 Dec 2026 19:31:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sakamocchi.jp;
	 h=cc:cc:content-type:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1797640277; x=
	1797726677; bh=XMcX8N/7iLCWHHvOLG3nqv+3SSI7ch2ieS6l/IgT5B4=; b=N
	yfKCGWSCmu8lZkMfJA5rHEjV60g4ljUucJtOFE3o6BCVCv9s+Qq047RV0Wz26dPa
	Evo8CuOH/UYsxJDbeM2nK+kudBy6x8+2iI9nw1vx/R5ZrYVxNRmXj5n1qqJcWLWu
	WtORlTli0o20jl6WpHS4p0H3GWI+HOYp75aATP+o1OS0nfBg8EY9V3RjnMOCSwCZ
	gbeQ73uotQVMtm7VgwZR7DXvJdD53YTdnu4m/uzJlOY0WzmJvKadv0ZW967bxLYI
	sojbKoSAnEqRvSJxW2/VUgu9F1AqkCdXf20FzL5IW75kyXDiJSgGe/wLDnFJSvTb
	TEvmi25p7WvvSkjIJn3qg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797640277; x=1797726677; bh=XMcX8N/7iLCWHHvOLG3nqv+3SSI7ch2ieS6
	l/IgT5B4=; b=pwI7PhdZh+bZ7gIAxEfXKTwAMneXLOksmcN78LBGzl22BmaSaSw
	IRDz3+khV+ZrDesSqhL/fYoPrWnHR6kPAlv27Ua5glfcw3masdqDQJQ6fhtD+zWg
	S6FpdTMldQ3jynecWdP61QVBwnf4IOPUjNkWjxX8uw2BUTQQbpH1M8+CtTEwSB3g
	7Nnttoq8A0dk40zmwYEyqNxtb7Acw8iXew4rPKLNn8jKgtyV0pWfxDtQEWPeWnse
	L8OVjLYqZ7jtlQiS4o8dotuicbwoXAmWZsMuAt6gnQZ4lghqsaEtOCua7z46RCz7
	ftkv8M6TTe0CvqkOAWWx+rvg1RY0WpCeFLQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=sakamocchi.jp a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797640277; d=sakamocchi.jp;
	mf=PG8tdGFrYXNoaUBzYWthbW9jY2hpLmpwPg==;
	rt=PGxpbnV4MTM5NEBsaXN0cy5saW51eC5kZXY+;
	s=fm1:rsa-sha256:Sx78ul4UtbjIVyUl7FxAXYHOd+OceKhZhhyD1ujqCWgCf2I
	aLZSyPcxye6oWWB7m7JvMR/I1Di+ygMyscDv7bMBE0u0qvB+0k3ccjbnJ9LsUO63
	R2U0XSJWpN/jYKwwORHI97Zl+LojhoUtVQ0LXf1BjViaUkzaYo7C95YutdWa+Z5R
	TLg9kWFn31G1tRHuP3dlsvToJQCBkngsxCAeTiUsFDIxCXQ97FkVXAaoZDnNTjUG
	lQHQ48H4Aaj9nTzz39h2X8jDqnif0JehH1KZ29pIjfJq02/bYVlBYVic/nf5NgEC
	wiTJ9JnRvMgflxg0EysDT5bD9q4AGArAaSwXKYA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:m3CME//9Jeomdx62J30dRC2VzWgbwn4nRChgVeBCcu0=:W8Mj7BN5j3ZpNJzb6UnfuF7CasDmYtKqYzz6aMTNxok=;
X-ME-Sender: <xms:VdAla8gS6q7hn2LmsYMNSo8tUcfeFOa7Te8zsrnsPshTUerPC8380w>
    <xme:VdAla7BOfV9UViC1tIqLUNk5tSgrBojOeVgYhPoGsRyb-lM-pB5UVuGFmAUVTl10_
    8qPywNlhF_091czpwUn_is4PIQGcn7N38zS-0l70HvxtT1xGSDPYM8I>
X-ME-Received: <xmr:VdAlaxuXlZuhv2j06o1oBvA59uP2fQcU7gKo3Di1_4Y1EosMW37qbh6buJh7piTh27IlU7FZynHWO0ZQHC62lYDNUdBomp4>
X-ME-Proxy-Cause: dmFkZTFLE4ltEDCxITSbnCQL5BgDSXimmP4qoSjfOQH8YeJ7RHnm6YFXWvi2511GD8WroE
    KgdkWogwtpLRi8GRjsknMsA+/OxiZfP0UlCF+etVenoTwXp7qwEWKLltFjquIQK+/5U5xe
    R1kx9nwS/++E0bAfKt8TNeISKZ1EBNX4ZukQXNzenQ3qdq+WuY0DL5DgPT/S5IXVhYmyBd
    hXpWt3i7dxlSOx7amrPme32W37bxl8N8/wN0KZh3FKe8BUUB7fzGkVAOzhl7DIc0+Og5Z4
    2OMCg32BCQyK0tTNmEviQzD9R05/fZVVgoyr05nf9PGDygTQdMY6sqonF5WgjqL9qLe+hC
    G91UQ52cE+unt5kQXlNCQVomIMisuE/qP5P0NcG6nltqOImfHI6oq2cFzhq6+oNguIvofH
    TpiKG/spcLiHZZxpl8cRhnQLC3TsiZSlp3S/kE4b2Z3nUGBLcxzi2egJmYkYqmfz8I8Tyq
    677dvYVybHkcI0ifFihIwIexXpu4ispB0sv5+IHYr21II4QzJJit7MTxJSNBKLKNzZJfu2
    UEPjCml7Yhu2jL5xpNCfXEiEiW+H1Fw9Go1Tqh+uWTy5pDekg3zLi7Ys49vysIgi8Blcrk
    L6B244GCtOqR6o05zT6TtngEzL/bFfx8fXFfVhtlv1vIKiWn8qSDhEGaig3Q
X-ME-Proxy: <xmx:VdAla4bhMYNdhUfvcLZIgYFr8FPPWfrSRqjfhs-ACCkAjUq3bxjUvQ>
    <xmx:VdAla8XnKbIamjfKMaEzaxEHY-eHsv7b7M9ET3Kn36gHcbrvZIYnMg>
    <xmx:VdAla06YRp9l08XaayPLZNgyNLQrwhXyHfpByfwiyYqKB2k1511rEg>
    <xmx:VdAla_ifYSXO3H9DO7dbVBYLb3YFJCGsuqat7f6plUzEnK8GE1gO6g>
    <xmx:VdAla3kZ_88kT_GAYPq5TNsAi07_6z4xPAmPOvFGH2Cvc-N1FFhSOL54>
Feedback-ID: ie8e14432:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 19:31:16 -0500 (EST)
Date: Sat, 19 Dec 2026 09:31:14 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
To: linux1394@lists.linux.dev
Cc: hello@danielvonmitschke.com
Subject: Re: [PATCH] firewire: core: use NOIO section in inbound transaction
 handling
Message-ID: <20261219003114.GA238297@sakamocchi.jp>
References: <20261218141152.228888-1-o-takashi@sakamocchi.jp>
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
In-Reply-To: <20261218141152.228888-1-o-takashi@sakamocchi.jp>

On Fri, Dec 18, 2026 at 11:11:52PM +0900, Takashi Sakamoto wrote:
> The SBP-2 driver can issue asynchronous transactions during memory
> reclaim, so their response handlers may also run during reclaim.
> 
> Use a NOIO section when handling inbound transactions to prevent
> recursive memory reclaim and allow the driver to safely complete
> outstanding transactions.
> 
> Also document that transaction handlers must account for memory
> reclaim and apply appropriate memory allocation constraints if
> necessary.
> 
> Signed-off-by: Takashi Sakamoto <o-takashi@sakamocchi.jp>
> ---
>  drivers/firewire/core-transaction.c | 4 ++++
>  include/linux/firewire.h            | 3 ++-
>  2 files changed, 6 insertions(+), 1 deletion(-)
 
Applied to for-linus branch.

> diff --git a/drivers/firewire/core-transaction.c b/drivers/firewire/core-transaction.c
> index 0ebe70a4d440..f8cd60c3f598 100644
> --- a/drivers/firewire/core-transaction.c
> +++ b/drivers/firewire/core-transaction.c
> @@ -935,7 +935,11 @@ __must_not_hold(&card->split_timeout.lock)
>  		return NULL;
>  	}
>  
> +	// Allow the SCSI over IEEE 1394 (SBP-2) driver to complete outstanding transactions
> +	// safely during memory reclaim.
> +	int flags = memalloc_noio_save();
>  	request = kzalloc_flex(*request, data, DIV_ROUND_UP(length, sizeof(u32)));
> +	memalloc_noio_restore(flags);
>  	if (!request)
>  		return NULL;
>  	kref_init(&request->kref);
> diff --git a/include/linux/firewire.h b/include/linux/firewire.h
> index 9c563fbdbbf0..ae00a7354a87 100644
> --- a/include/linux/firewire.h
> +++ b/include/linux/firewire.h
> @@ -364,7 +364,8 @@ union fw_transaction_callback {
>   *
>   * The contents of @request are opaque to the callback. The callback is responsible for calling
>   * fw_send_response() for @request, except for FCP registers, for which the core handles the
> - * response.
> + * response. The callback implementation is also responsible for ensuring safe operation during
> + * memory reclaim, applying appropriate memory allocation constraints if necessary.
>   *
>   * Context: Process context.
>   */
> 
> base-commit: f8e7e34610a3e32f849ff30b4781902f1cd5c529
> -- 
> 2.55.0

Regards

Takashi Sakamoto
