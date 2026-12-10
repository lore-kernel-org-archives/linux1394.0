Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862062;
	b=rTA0HDyq/uiNztAD/+MKZs5y8ESkFExzn/oJj8KmrZQbkh1V2mQfvKjqYsgAZrrdgyuT
	 SNR43hgOkocofp9lQhJPrw7Uh/Upti7mb1vFVUQvyZr2hAXQ6B5a2tzDLRwkNRYl7TJG8
	 qbQpi2gq492+yK/4PnIrC9+NpOIAvPfN3LdAo15HDJ3yM8WdXlLm3FNFauwqiOQpmnVjD
	 VsZc0Yyi+hmNUFgZYwW/yvGKl2REc6Xi5zCLaB/r3M3O3apbZSt4XLtInm9kXVywOI2HV
	 VFlwHpVwjMmAwsGU71w326QgBUXoRXqsJJzrp8TI19lJjyrZMLOrMxM/YpwemOiRWUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862062;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=DARB2CkEPo0TPX6vNFttsM7TBYC7TvH1CY297hI1UFg=;
	b=dhxWMnxeexRSnMC0r5IjAA3WBLIWqnWmcOFKOQJnb6Ey4kj6SFF2murGCMN0rJzA6/ul
	 ltmBV5nSX+LOcMHpFHQxZi07dcOBl3zGDOlK44aSJjWImmrXQkZqTAX11WyYr1tc7RVxh
	 UpUJzzAidl7Wp8sdUw807KqFfUB1cXgppn/p2A4Mztc8xubkvPtySa3JKRhJrXtJe2D+1
	 0y6yYX/d3mkXp4i6meDKAPveQTIwUXzayG4zapYDNdZonHRDO9zoOTvf9d1Ozu84p+sD4
	 Uf7yjn3NjDBd7iY0ZTT/GtMlgyzrV2Nreag+Y+j4ltaY8Mx4/Vwrsog9e1BGpiVff8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sakamocchi.jp;
	spf=pass smtp.mailfrom=sakamocchi.jp;
	dkim=pass header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b="EJ+z2d/i";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=WZKqqlb+;
	arc=none smtp.remote-ip=103.168.172.152
Received: from fhigh-a1-smtp.messagingengine.com (fhigh-a1-smtp.messagingengine.com [103.168.172.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84CFB606A31A
	for <linux1394@lists.linux.dev>; Thu, 10 Dec 2026 00:21:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84CFB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=EJ+z2d/i;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=WZKqqlb+
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 91A93140008A
	for <linux1394@lists.linux.dev>; Wed,  9 Dec 2026 19:21:00 -0500 (EST)
Received: from phl-imap-06 ([10.202.2.83])
  by phl-compute-10.internal (MEProxy); Wed, 09 Dec 2026 19:21:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sakamocchi.jp;
	 h=cc:cc:content-transfer-encoding:content-type:content-type
	:date:date:from:from:in-reply-to:message-id:mime-version
	:reply-to:subject:subject:to:to; s=fm1; t=1796862060; x=
	1796948460; bh=DARB2CkEPo0TPX6vNFttsM7TBYC7TvH1CY297hI1UFg=; b=E
	J+z2d/iAVWX9weT7b77Vg/GdvEvYS4T4xlfuCgqCDANymoCJf20WNY16xt5S9k/8
	4jIBLodLeOcA4I4bwgRjS7ewInjChjNKMtzuvuNgtp0xOWOxxaa2znRv1gh4p2MM
	jzFm1cWksB1f95mED0292XtamNcahonvfZiXcR58HW3x9/uL2Z8X5GdpewNfI5oR
	Zx1MF+NzdQqfMSw/gl9BwepRyJHZk6wfMF4PbX8OlmvSxyYaxG9ShTv1Nk7W/7f/
	lDsAGfCzFhYng7FRCfl2cK7qHReSU171cyZ9dM8Rb8LlZZfZE1pGc3IhQFlAbgqQ
	XuX3IHZgoSpbBFfGs9Bsw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1796862060; x=1796948460; bh=DARB2CkEPo0TPX6vNFttsM7TBYC7
	TvH1CY297hI1UFg=; b=WZKqqlb+zAf2I9LLMdbIaVG2YT7RGnUGtAedJcor/POc
	NLUuifn5nxobcQ19sYPnNxfVnS9fQFiUKoksYZ+Ub92da3b4uzpPUCj+xa9HDC0/
	m51RmO6fal3AjzvF410YtYtf54hLH5vJaFy+ksTpl6qpTvYPkDIWXZROdD+gLKeD
	/mkcEOxxQ/c3pUnZOVu0WvvSu++hUoKB8PYiDKmWGJrdA14agNe/iEkXt4fLoF7p
	JbelEKuoJtbnvhjY5ev8J76kz7nOZnZKKjbKLhuVcV7ZnJeHPKRN3LC/okwdK39J
	3tChmmR6PtRneasJ61dRnFUvIwFI4SFe2iLLFW+GGw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=sakamocchi.jp a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796862060; d=sakamocchi.jp;
	mf=PG8tdGFrYXNoaUBzYWthbW9jY2hpLmpwPg==;
	rt=PGxpbnV4MTM5NEBsaXN0cy5saW51eC5kZXY+;
	s=fm1:rsa-sha256:ABRhyosxvn3ztmHoV1Zb9Pw5QhuJUevkk8vA/imYL/6rVtU
	IMpsKvJ0hMOpVO37UlMUMewncgSuhyto/RNkEFQMmovHnwuPdpw0VUVmUTMzwK0C
	D3tHAV2ZCARRwPRfjYJmt5hRoWsWyrx1RAEwSZJ7ccb/llEy+b2tzRWawr46dV7B
	W57yNgCbCQoakBxuBrS/lNKIbXaJmeRGagb+QA+Vyv2qbkJZxaIPEhGG8YiExBbL
	Q99vucJGAvYltBTSPqOc0dxIcvYUEjB3n+mLuW/tqdCPps7gTWrrJc6Akb+dPkwS
	FxXPU/GvI61RNHk1POTgsLPPXUQJqO0I7OPBygg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:iRFOfk1NtqWsDM8N4TmMCTgB+++55n6vhKu7Im9tXiA=:fJQ/L64Ud+U+66BAWyhbY88fffDWBGedg//0R9sM1q8=;
X-ME-Sender: <xms:bPAZa_BKU3Pv5YeUqCNikaD96K1DHr2J5ynr85GqKIijwtQTixLJ7w>
    <xme:bPAZawVcmQDCAAI-gwoiIE0fdm6zrHhGELJ87hUHokF10aITnYeqmz5hslNzRuwLr
    Yo7Gw71dSc5-lGe2aLytDaI0f0dZT3HVOFTuCbClwdyu2gw_WexMb0h>
X-ME-Proxy-Cause: dmFkZTF6KwTZ1xQ6mJYpZRzAVI8dCzeE31MF2+HuigsYNg/nufibkZ4Kx/WTxss66r+JR2
    c5UuebXTVRhp+HC18MFtZt5krdt44/CQf9NEAU7p4fMWcYq8tVrkaL6xeHVLzZci7GQ0Hq
    qhSiqO3agP40i9sT7vESBepYw4m7p4xurID8ZLJ78jyhhpR5gUZGRgyfKt9Z/2GJOuBDHy
    e5HCP4bh2INsgY8GSmO0DTGQj9wDSoU0msNJgk7k+qImbO+f55daRiEv2dL9s8xwKrdL4X
    GjATsBeTT0iQhplx4F8PC2xLtR1dCnPmk9IuzHTz5Ez2NNLdR/Pl5xStWsC8bqFjkOvNoi
    OtXh+YpuR7HcAujoHoUOZ+OnDAuyumvASiycvb1sUbxlHBpFlwZjUQmU6B/2UdXkSjVXSc
    mDV1dAhEwb0Fs8Yw026vFucQmbEFK43xFOH4qcHCyKsqviPz2hs2Xn3yrqQXPG67I6VRJ3
    s5Q8hc5Fx9eoQiuDR7nVI8D+4e65KlImDMMWJXs0u3jGaikvRe+DnaGh+r/vNbCxHHRTv8
    +rnXfhaVEhDpjByg2JJpnwcsf8BR4m0AxWe8MqJnpViJliXpsm7sfgTSLc5IO6EgyqFuqx
    BwXg6OMdAWDoNYq7e3fSplEf4l+Jx8JSuwCu4DS8+TzqclGbnTuUF8Wi1+og
X-ME-Proxy: <xmx:bPAZa2Mji-Tmm49BhbNf26JN823ojO_SswsBznxghhf_82mh-LO5mw>
    <xmx:bPAZa95cSc6g3OxokNJcOJkeXWbIH3iqwps6_mToENurdWPomF3DcQ>
    <xmx:bPAZa41GjTXabqeFRiQaVOX-CVBShrO9PPczA2Ws7bM660_rF2qYQA>
    <xmx:bPAZa2z59gHxb6Loff6uNIPbU_DQx1icM_SxOjVvA1rTuvt95faZ5A>
    <xmx:bPAZaxEzJwswgFnyYw1XJIz87tWPxUeMqVkFYTa1aTBV-MQTtjMnGeXn>
Feedback-ID: ie8e14432:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 4024B2400098; Wed,  9 Dec 2026 19:21:00 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux1394@lists.linux.dev
List-Id: <linux1394.lists.linux.dev>
List-Post: <mailto:linux1394@lists.linux.dev>
List-Help: <mailto:linux1394+help@lists.linux.dev>
List-Subscribe: <mailto:linux1394+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux1394+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux1394+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-ThreadId: ArXL5W5CsxnB
Date: Thu, 10 Dec 2026 09:20:25 +0900
From: "Takashi Sakamoto" <o-takashi@sakamocchi.jp>
To: linux1394-devel@lists.sourceforge.net, linux1394@lists.linux.dev
Cc: choypoy@linuxfoundation.org, damien@douxchamps.net, ben.collins@linux.dev
Message-Id: <0c2ace2d-6827-48bc-88c0-7682fe08ceca@app.fastmail.com>
Subject: Announcement: New mailing list: linux1394@lists.linux.dev
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi all,

A new mailing list for the Linux IEEE 1394 (FireWire) subsystem has been
set up on lists.linux.dev, with great help from the Linux Foundation
infrastructure team:

  linux1394@lists.linux.dev [1]

There is no formal mandate or forced migration=E2=80=94whether and when =
to move
is completely up to each individual participant. However, if you would
like to take advantage of the modern kernel development infrastructure,
I welcome you to subscribe and join us there.

Some benefits of the new list include:
- Full integration with lore.kernel.org for searchable public archives[2=
], with
  historical messages since Oct 2002 already imported (the rest is under
  working).
- Upcoming integration with Sashiko.dev[3] for automated patch tracking
  and review assistance[4].
- Better reliability and spam filtering without SourceForge moderation
  delays.
- Seamless workflow with tools like b4 for retrieving and applying
  patches.

How to subscribe:
If you wish to join, please send an empty email (with no subject or
body required) to:

  linux1394+subscribe@lists.linux.dev

and follow the instructions in the confirmation email. Alternatively, you
can subscribe via the web interface[5].

Notes on the transition:
- There is no strict requirement to switch immediately; the legacy list
  (linux1394-devel@lists.sourceforge.net) remains available as before
  for a while.
- Going forward, I plan to update the MAINTAINERS entry to point to the
  new list, and I encourage sending new patches and discussions to
  linux1394@lists.linux.dev whenever convenient for you.

Thank you for your continued contributions.

[1] https://subspace.kernel.org/lists.linux.dev.html
[2] https://lore.kernel.org/linux1394/
[3] https://sashiko.dev
[4] https://github.com/sashiko-dev/sashiko/pull/1022
[5] https://subspace.kernel.org/


Regards

Takashi Sakamoto
