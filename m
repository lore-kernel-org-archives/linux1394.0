Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.85.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797669039;
	b=16wStKX7wJmWsKlXsbBEBCoW4UhSzWDbfuBaGpPlFdLDCklYRFVisvQCUD4qo216jIu2
	 pJ2Tf7Ux2lbuoyvV4DF1waBFhRB4r0Qp0SybWdglxeYrR5KKHUnV6cYj9yIieQV0QyFsf
	 f3ElDRxtZj8arj2HfWoQvEaxqrlufi1clmzHSviFY8RV61Ew0Y5+YdecXJ0iota494HNu
	 IpIs2oKQ8OgtgnHyCe5kr6s4/ScqHEERufdJDOMgF6yekti7nIiU0yFet8zoPr8uuNSr/
	 5C+gv0zG7JEvJNW45T929nAYNDSBimQgxjlWpUHtzdbdFhTLSFW0FS1dTrb3qvGnrZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797669039;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=2OsSz3qeS1XzSiN8Ht3EtQhFPSk+8CmvykZaYP7oI7s=;
	b=mKeLmuG0fXTOwoFeNRMKuSdytFL9pTJZc4OwGtm2znC000WjF5DqKUcTzQZXCRsBSKp4
	 x/uWpGGhZ/AZqvHWf0k2nLze3cVKtIf6LbPRYnUjMQuHZDJ8f5Of4Z/dZ1vbRLbrQB5Vy
	 8mKCrEDrHvh3WTAYu9PzEqPNU2Ed6mv1uS5oYvy4cufsIZ9uM4vvqKAxrUJkezctAjx5m
	 BGwnH5hll1Al/sVvn0HjGwJh/IZR4Vnp7JGK3LpjQX7AsTbAeEzwk2ev93QKrrMuz6SSo
	 O9ifldUilelc7EvuNR7Z0uF2NnO0uQOAp5LzONx4IJFHrNFlFaPT8JPwgFVyWITtEzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=danielvonmitschke.com;
	spf=pass smtp.mailfrom=em901383.danielvonmitschke.com;
	dkim=pass header.d=danielvonmitschke.com header.i=@danielvonmitschke.com header.a=rsa-sha256 header.s=s901383 header.b=i0OvnpFS;
	arc=none smtp.remote-ip=158.120.85.99
Received: from e3i355.smtp2go.com (e3i355.smtp2go.com [158.120.85.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4438606A336
	for <linux1394@lists.linux.dev>; Sat, 19 Dec 2026 08:30:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4438606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=danielvonmitschke.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em901383.danielvonmitschke.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=danielvonmitschke.com header.i=@danielvonmitschke.com header.a=rsa-sha256 header.s=s901383 header.b=i0OvnpFS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=danielvonmitschke.com; i=@danielvonmitschke.com; q=dns/txt;
 s=s901383; t=1797669037; h=from : subject : to : message-id : date :
 list-unsubscribe : list-unsubscribe-post;
 bh=2OsSz3qeS1XzSiN8Ht3EtQhFPSk+8CmvykZaYP7oI7s=;
 b=i0OvnpFSE9XTsdO1gdx9tE7vkQ+OMrNxTcOk61WzY4+Pha2IGGpTOaoakDHJq+WMFKmew
 xkuQraHyvK5YqEcPly/tZYxsfPbFkiH2Q+4/ZYnWyI0oAxGZkmCGIK2V13Ffrv5Bi/66h7Q
 WkDQ4aaDTxn+EVUlFXAohUiB7s0MM3p6AfLgBAS1fjqGudc3nTXw5z2Lt7pusHxOQ6duFFM
 i7iJcANwZmqbcAFVgzRJFP5IbYgQld04U41ofUyOs7nJc6rk+dDVlES3UDegrUv4HGr4zrc
 5/PJ3YVQ6SEoQ8TnkE3qCEROP1Cd9CQdIwdSW7xT2n6hvUwKxOP95/T4pNOg==
Received: from [10.27.245.57] (helo=localhost.localdomain)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA512__CHACHA20_POLY1305:256:X25519)
	(Exim 4.100.3)
	(envelope-from <hello@danielvonmitschke.com>)
	id 1xeppo-AIkwcC8vRyt-mzt9;
	Sat, 19 Dec 2026 08:30:32 +0000
From: Daniel von Mitschke <hello@danielvonmitschke.com>
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Takashi Sakamoto <takaswie@kernel.org>
Cc: linux1394@lists.linux.dev,
	linux1394-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] firewire: sbp2: use coherent DMA for the management ORB login response
Date: Sat, 19 Dec 2026 09:30:29 +0100
Message-ID: <20261219083029.57895-1-hello@danielvonmitschke.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261218125708.GA218384@sakamocchi.jp>
References: <20261218125708.GA218384@sakamocchi.jp>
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
X-smtpcorp-track: kkPqLoTZHTw0.kAHni-RidCxU.Re9pDgQbuf8

Hi Takashi,

On Fri, Dec 18, 2026 at 09:57:08PM +0900, Takashi Sakamoto wrote:
> Applied to for-linus branch.

Thank you. As promised, the v2 test on the Flextight X1 (Raspberry Pi 5,
BCM2712, TI XIO2213 PCIe FireWire controller, 6.18 kernel with the same
change using kzalloc()), same procedure as for v1:

- insmod (login): logged in to LUN 0000 (0 retries), INQUIRY ok
- three bus resets via FW_CDEV_IOC_INITIATE_BUS_RESET (short, long,
  short): each time "ORB reply timed out, rcode 0x11" and "failed to
  reconnect", then the fallback login succeeds (0 retries), INQUIRY ok
- rmmod and insmod again (logout, login): ok, INQUIRY ok

No warnings in the kernel log.

This also answers the open question from my v1 test: the X1 does not
answer the reconnect ORB even a few minutes after a power cycle, without
any prior activity, so that behaviour is the device's and older than the
patch.

I have not tested your core-transaction.c patch; I can build firewire-core
with it and run the same procedure if that is useful to you.

Thanks,
Daniel
