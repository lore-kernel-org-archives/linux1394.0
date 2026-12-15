Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348061;
	b=S6pxEbNgnEs70ajoZHYou+3i7nkLVEPw3ZXa0efV73MB8xaEd/FJZNBAxKFTtfVZrqXL
	 D4mKeC82egh4DhkhMeAwZJWAFFcmxNDTCSp15HC1qyr6nAuBG7G5AJJ6KQoe4RPc3Ppn4
	 IUEITfPGqqcsQuT37QInHWvrmWNzgGpx8lqNvHg4R5KN0TaZl5l+AYHSBe+iV5YkXhP8l
	 i+ZpPTb8DbN0Rh2W6zky6xfU5iRZTp2kEEmvUQabUEB0r8+zLx+UuCU48m/4YPNARLOdj
	 ZVRqxZhegR8v5JrvsMN9Yfs4t22Vmk8O+GJD4BoOILw9ztNrZNBzpMN7pnHsUHpo/1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348061;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=DKvdYcA4SkN+QTbpOmBLCJhdln5w4d++CA1W4/eWRI4=;
	b=HYrgoaQTVuDFC9Xe7lNcttqhstKpzaIY8b09aiuNEJeM0l0d01Q7SN8YrwPky/EwnBTS
	 5FvZb+K+q2S9Rlvk5jvUq6Pq6FUkfL4eNO193/AmQxOpLV1Rz6lrr31BfYIWsQfw7yu31
	 vuAgQgnsp1qlS7gxy8zjBUunpZxsMeTnFLbJjmIK+cwDcG/01jm2tpwXlJNQAih1EvAah
	 gqQusXhSWx9PboLj09xiupG6tJTbOVWdbJoGh0X5Hv8PlJXWIwl2TZqAXYePXEbbnU2Nf
	 XtUhPN/+Vjm0p1o0CGZQE3jFgj9y62PqzYATtqBDmqqK7wMfG+BAp6S08Qf1Dx4iS3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sakamocchi.jp;
	spf=pass smtp.mailfrom=sakamocchi.jp;
	dkim=pass header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=A3lbJZx+;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=GAnDfI8m;
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABE41606A332
	for <linux1394@lists.linux.dev>; Tue, 15 Dec 2026 15:21:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABE41606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=A3lbJZx+;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=GAnDfI8m
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.stl.internal (Postfix) with ESMTP id E28871D0006A
	for <linux1394@lists.linux.dev>; Tue, 15 Dec 2026 10:20:59 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Tue, 15 Dec 2026 10:20:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sakamocchi.jp;
	 h=cc:cc:content-type:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1797348059; x=
	1797434459; bh=DKvdYcA4SkN+QTbpOmBLCJhdln5w4d++CA1W4/eWRI4=; b=A
	3lbJZx+NlpUA5h+YGPgC/ddZ1HDpEQBaxz6Qw5E9o1i5y1L1zVqfqLtHpwXp+xnH
	z+LmyOMJC/Ra5gSa/1qiKP3d+1OuoZvj5xWZtR25b2m+fpy+dQlpeKS833olQGyy
	nrLM9hHgvsvNe05F/WUk47CS92Y4yZoyLnZZU1ilagb9WM1nlEpKXW3jq9HydC3y
	TCJEg+Fy6lpCSbr+HhxJvvsS/tWhvwpWgQCeZvH7BorJViea0BrbohRvwzQ5724L
	3UoNQpzWjGIAb0fe1g3xG5dynPEMwz0HKoB9c5xEESfEhcl2ZshM2C5gy+HX4sWB
	EP7hrVX/7oUtrxx/D8I4A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797348059; x=1797434459; bh=DKvdYcA4SkN+QTbpOmBLCJhdln5w4d++CA1
	W4/eWRI4=; b=GAnDfI8m+pa1IXj3wg4yvWvNZT166+7Y/DCN73G0cYSpewDytBA
	iF1xs0hwyh8XICbN84fyNe1vN2tTCDknz1gNSoQQjKc2f42HtU9GQdEkjdetnq5P
	9SnEyVW+4W3TvqQWInk1qk+tlxfMoWOkfaWtTgk+ptfh9rMoEagYkHdv5iUETS80
	bwwi4tHTDdv6wRRQ5aQXxBHXZ3apDioJdHFMaLFILgyK1JIrOCXXsp4EoLIRE1c3
	cGo7GSg6722XkpMOBU+eMDpO75NHRGpUmebo5lW8uXqZHDARhJ4xNHHH6sAnzueD
	r0K1YSt2LF6uFx9ooR5016xsMSBhmRlzI2w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=sakamocchi.jp a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797348059; d=sakamocchi.jp;
	mf=PG8tdGFrYXNoaUBzYWthbW9jY2hpLmpwPg==;
	rt=PGxpbnV4MTM5NEBsaXN0cy5saW51eC5kZXY+;
	s=fm1:rsa-sha256:DcQVlkrGH/KVTSZmkmXESAjylkprIQ5T1+J2MWj43E/Qi0u
	ItFOsHFIdoeXYWxmI8pLTRWCDR5893Ct2S+SuHwk8GhJq+QEVXxEVxYZen6swoiC
	CvTDTW61H6vAmAX87YtNRLXBTpFQ03ocbPfXJ7PBcGLRslqC0VaD3HHIv8eZ+O5w
	hgSjz4FItBqjtIIWs4dnrjADTZAZP2QWy/g6fTq43Ccp14wF9JNAcgnSA/MY/UvF
	AkzxivBYvTDLKkT+IlB1R2lhALZUPjETz+f1nt+rpklST9wYjTtvJSmciwJbNIWH
	h8C/3EmWoCtpmJfzgE/JTakcWMzI9jltQ6J/A3g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,mail-followup-to,message-id,mime-version,references,
	subject,to;
Message-Instance: m=1; h=sha256:PC6XSFSoFCBneeyMyIYWSgV3cNWLo/xbIgxwXjL+e1g=:HNUp07QfphuT77G058XiYJr0zYl6BeBGgVmOOHkxZvU=;
X-ME-Sender: <xms:21ohaxXIx1CHQUYhSCjDurf-uS1hJGSN9egfBXBMcYvKh0YpGsTfJQ>
    <xme:21ohaxuQwJYgasQTvINj3v_Ghp_drAd5qj0xhttYL9iVsejl1HnuFrMvXTUywKX-i
    o9QWBKdMIMETMO1neoYvslnQkEHXl5BnNUIVJCAhlAVP6UzmCR9dEIB>
X-ME-Received: <xmr:21oha1WnLOIwbZgmy69ePR3owaoZeh9s2dI6JvVsC4KvMQcq2tzGfs4V8zHdgjeWzF6Pgv70hWpw0QwBhjaCLEi1CcX8H4Y>
X-ME-Proxy-Cause: dmFkZTGm5n11AQkAbP79yza702RGLv2dTvn6qm+0hrRKsMfSvBQB4s/khzSPfnqN4LHPu9
    P6ERndoO8QjwFeo9ILs4pJzbEYpyTmb911PM5CROl28msH4IYdFt42/EFXElVg38rlhx+B
    5adCOCONgFVsUhUuL53CSGnWzj1Z/niT62RYGX0nROuyFtoOf3Kvv6WqG1VeXkzo7Z93Zh
    qPHGSQj9Ba704xPIRJCB0cvWPqNz0wp9vMn9W1X8HqbQbIJv+HPgX+Onl7IVbhCiUfAiEG
    umqFuNUHdfNmLzjjopQIycxCiTxMBMbBCS1FPVO4MCF+vGk3RUhpxwgN/so6KEGbFD4iW2
    s5mAYOsuyqZgr9XDmhmFKm+wvu7aQsti4T6fHQOCiz4NpvkxJEy/BoqgXNiaXcY3khFNlM
    u6w4g0rAvQn61/8fZmEaUS5T6EMqnmHzPFyDof6fkKJw0kUQalteRMeT1+b8W/h1LcdrPN
    zlwR2GUux0l+IgVf3rgB+lG9+sC5c6wmbXb+cQCQK3Ml5jg+qve0hjPVBZ5JIPsJXxrVjI
    S4uzOAaCMhe3y1xpYIjAasA6dbSNiMqBDTVjwMJBNxH35tpYDhkfmIBUq0b3Nc8h4JbEvT
    8T4asUI1BnZdh2+wMpRHvr+jVyNS/WdAkkXmp+QidJkKWeiLF37NC163aVYQ
X-ME-Proxy: <xmx:21oha8ld5MaHRMJwYYj64WJ01o0zFCxyD9H0K242WQNnn9De0jdM_w>
    <xmx:21oha2aStAyVhbddP-aWVS_9erm8x64jlxYfEKOWhUAFPHcbT1ZtnA>
    <xmx:21oha3MHkueFXJDlUawrVgfpZo4Q2gxwK9c60EUfaWUNZEvUf8yp2g>
    <xmx:21oha7azIxEf4wWzmnlC3yLkeVXj-8FGFxpInH5QZZuHV3ZmDTP_rw>
    <xmx:21oha9JGRLxG_ESwggglZjrmm6TYk3xzNbCp1WQGOOtdiXtTgcuG8hfW>
Feedback-ID: ie8e14432:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 10:20:58 -0500 (EST)
Date: Wed, 16 Dec 2026 00:20:55 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
To: linux1394@lists.linux.dev
Cc: linux-kernel@vger.kernel.org, linux1394-devel@lists.sourceforge.net
Subject: Re: [PATCH 0/3] update linux1394 mailing list address
Message-ID: <20261215152055.GA90295@sakamocchi.jp>
Mail-Followup-To: linux1394@lists.linux.dev, linux-kernel@vger.kernel.org,
	linux1394-devel@lists.sourceforge.net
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214093100.13389-1-o-takashi@sakamocchi.jp>

On Mon, Dec 14, 2026 at 06:30:57PM +0900, Takashi Sakamoto wrote:
> Hi,
> 
> A new mailing list for the Linux IEEE 1394 (FireWire) subsystem has been
> set up on lists.linux.dev[1], with support from the Linux Foundation
> infrastructure team.
> 
> This series updates the mailing list address throughout the kernel tree.
> If there are no objections, I'll send this as part of the v7.4-final
> fixes.
> 
> [1] https://lore.kernel.org/linux1394/0c2ace2d-6827-48bc-88c0-7682fe08ceca@app.fastmail.com/
> 
> 
> Regards
> 
> 
> Takashi Sakamoto (3):
>   Documentation: ABI: update linux1394 mailing list address
>   MAINTAINERS: update linux1394 mailing list address
>   firewire: sbp2: update linux1394 mailing list address
> 
>  Documentation/ABI/removed/dv1394            |  2 +-
>  Documentation/ABI/removed/raw1394           |  2 +-
>  Documentation/ABI/removed/video1394         |  2 +-
>  Documentation/ABI/stable/firewire-cdev      |  2 +-
>  Documentation/ABI/stable/sysfs-bus-firewire | 12 ++++++------
>  MAINTAINERS                                 |  6 +++---
>  drivers/firewire/sbp2.c                     |  2 +-
>  7 files changed, 14 insertions(+), 14 deletions(-)
 
Applied to for-linus branch.
 
> base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
> -- 
> 2.55.0
 
Regards

Takashi Sakamoto 
