Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.85.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797763291;
	b=k8bhuJEf6D/pSJ/LsNWrOU2gVtQ/j+IXtHaptz2RPaGGFtkwqJUDOvruvsqI6a75GF2J
	 dgCxWzDPG1p3E1CubqymrvPbgcXxwW/mzsa21aKcKmBnRAL+MjqymgzeVID277z5rR5Nu
	 JSEm7dLUHiAHdPwLDKNj4SV2+bYk6Gs9Lkx36AF86WtGvYUhgVvqZ4M5OYyYkRFjIsVzG
	 1KAAxYqf17cwE3lzlJdGWd08UEmSdRILW44u7wPV5Kcqs8Lu8HvwzLtFjCPuvI+ubUaTU
	 M6BvYMXK39o0kG6GA8ofro6nA2a8xFbUpxUUds/3eUvtRPZMsVpCM9TvcH67jpOQ5rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797763291;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=m61Mf+AMsDzjxREz9FOUWgw6nPOfvt6zni9owJ4A+Z8=;
	b=uiX6w7QCRDwkOyrvO9djuRmDargoMSCDGlAR/CHHPGfaOFw2tGqnoy9zQbhm0Xi2Y/3A
	 J8FUYiuOd2i2EboPlqEvpJ3e7L5CoC1ANawfM8adFxkJaul7EsrZQjLPqMeDElL0xk4G2
	 QrUmtW+cjxloDbin5RvO9zi5B1znSuL8MbF1X87NPs7/UeXMxNb22T3e1ZgBf55L1ORel
	 vwwW5Pq/YAejSwejjUyZ2wXHH6Vwk4CLqUmAVtWG+vt9+niJ2MScmclf9oNbwlCGDzxHV
	 gnavNkBk/JC41s1TSdZ08iyo1stqJmGFkMYKSf6E7yUrmWwrI1b4cgXYdMHgT/RZgvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=danielvonmitschke.com;
	spf=pass smtp.mailfrom=em901383.danielvonmitschke.com;
	dkim=pass header.d=danielvonmitschke.com header.i=@danielvonmitschke.com header.a=rsa-sha256 header.s=s901383 header.b="la2/0fDb";
	arc=none smtp.remote-ip=158.120.85.99
Received: from e3i355.smtp2go.com (e3i355.smtp2go.com [158.120.85.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2EB2606A337
	for <linux1394@lists.linux.dev>; Sun, 20 Dec 2026 10:41:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2EB2606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=danielvonmitschke.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em901383.danielvonmitschke.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=danielvonmitschke.com header.i=@danielvonmitschke.com header.a=rsa-sha256 header.s=s901383 header.b=la2/0fDb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=danielvonmitschke.com; i=@danielvonmitschke.com; q=dns/txt;
 s=s901383; t=1797763283; h=from : subject : to : message-id : date :
 list-unsubscribe : list-unsubscribe-post;
 bh=m61Mf+AMsDzjxREz9FOUWgw6nPOfvt6zni9owJ4A+Z8=;
 b=la2/0fDbWyPlds4AmqsW4W17FiVz8EQHGsNLJNBHNinFfFN3IQpROR3I8kSc+ZzJnwp1J
 +HPNGKn42RiiwUKOqa9FQWTY4PoSAB8gApxbeiEQzX7BV7+kkJfR3LPMXMAdxhhOCsOZbbq
 bhKRAO4Kw1OugE86wPXvgR53K5uqrFSQMvtaK605ZHQyWvZEXWRyKxcZkF8E7/qJQhmtqti
 1YVvHMER1CygboUAlhBAJqszQ1ulYbsnTNIQN4/Q9M6X3L/4/xBRZJzjOYsl3YovLsuuk6H
 qy/N38vspd81zCKU0AIrnQDEVFfIwl70LomaECaFTEWtDqiWKJulmdN6r3dg==
Received: from [10.27.245.57] (helo=localhost.localdomain)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA512__CHACHA20_POLY1305:256:X25519)
	(Exim 4.100.3)
	(envelope-from <hello@danielvonmitschke.com>)
	id 1xfELs-AIkwcC8sD2J-h72Q;
	Sun, 20 Dec 2026 10:41:16 +0000
From: Daniel von Mitschke <hello@danielvonmitschke.com>
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: linux1394@lists.linux.dev,
	linux1394-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Daniel von Mitschke <hello@danielvonmitschke.com>
Subject: Re: [PATCH v2] firewire: sbp2: use coherent DMA for the management ORB login response
Date: Sun, 20 Dec 2026 11:41:08 +0100
Message-ID: <20261220104108.61140-1-hello@danielvonmitschke.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261220092817.GA312616@sakamocchi.jp>
References: <20261220092817.GA312616@sakamocchi.jp>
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
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 901383m:901383afVN8WO:901383sTsYH_mHSs
X-smtpcorp-track: 5nCZS4ndQBTy.pw25lyTUCeYK.JfFL8g-0CUY

Hi Takashi,

On Sun, Dec 20, 2026 at 06:28:17PM +0900, Takashi Sakamoto wrote:
> Oops. v6.18 is used in the Raspberry Pi 5 board, Please use the following
> patch with the expanded macros:

Thank you, I tested the expanded version on the Flextight X1 (Raspberry
Pi 5, BCM2712, TI XIO2213 PCIe FireWire controller, 6.18 kernel). It was
applied to the unmodified sbp2.c, without my coherent DMA change, so the
response buffer is still mapped with dma_map_single().

First, as a control, the unmodified driver:

- insmod: "logged in to LUN 0000 (0 retries)", then "error status: 0:9",
  no sg device, so the corrupted login response is reproduced
- rmmod: "error status: 0:9" again, the logout fails
- afterwards the X1 refused every login with "error status: 0:4" until I
  power-cycled it, presumably because it still held the old login

With your patch, after the power cycle, same procedure as for v1 and v2:

- insmod (login): logged in to LUN 0000 (0 retries), INQUIRY ok
- three bus resets via FW_CDEV_IOC_INITIATE_BUS_RESET (short, long,
  short): each time "ORB reply timed out, rcode 0x11" and "failed to
  reconnect", then the fallback login succeeds (0 retries), INQUIRY ok
- rmmod and insmod again (logout, login): ok, INQUIRY ok

No warnings in the kernel log. So the cache line sharing is enough to
explain the corruption, and your layout fix resolves it on this hardware.

For what it is worth, the Raspberry Pi 6.18 tree (rpi-6.18.y) already
carries __dma_from_device_group_begin()/end() in dma-mapping.h, so your
first version would have built there as well; I used the expanded one as
you asked.

Tested-by: Daniel von Mitschke <hello@danielvonmitschke.com>

Thanks,
Daniel
