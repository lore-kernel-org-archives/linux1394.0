Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797699122;
	b=hlEkVKNLZRCzuv1YY7r1p33N7K4DLRoNeccBOp9RZe+tH/54q5DApXrgGAp+y6JnHTww
	 RfAnx9s356lCrzC2Xqr76OzdCSHZPqC9pGcazclDB7WqllnPSka2R7RFs7JWXEOAGid/y
	 WeKqzb30blZpQKZmtHoAV9qgwpomoo2F8LZ0IDiKd+pVFv/rZVMQaxY9bAEevvq4vaeHd
	 bJJobW2HHkPAa72ceRMHO/+ld2VucMmIEGtPvA4tQxJ1MeAzwMhx4JBecAO34yf9j3HhP
	 oVrdMvXYDSvCoh+QF+dnNJngKVlqwm4PgtDC9T7K2eBENqO0SFvYCn3EByW5IVvP1Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797699122;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=f3+skw6N7a+ZLw71kbEm71ylSpw0LE86P7LcQlJt1DE=;
	b=oHtgPYlHAUKgBBTGhu5sepGaUpUB4fKkmwrFTrZ3v/WhoHuey7iKqQREg8NUzUQ8juhj
	 wObCFMc8Auah/aAC4KBLz00J94HoWsAo6A646jcIreRmUdzyZzAJudNaopjRgABjy33DV
	 ZkLJhJf8IixonX2CotHSpC+vugEdjbDnkY01YAGT8k+4b61sqbF5P5U80W4oPsDKI+lRU
	 ZLbyNULrpd7YVxBgD9KNdAStOeEYsGh0QrzGCMfdc9eYfYQrtGou3Ku9JtaFAwgitN39h
	 o/yzlO7JML5BLl/ekkaN4z3vvo8czS4R+dJ2W6wYyYGdYDPpxzuu7bEwZkMkHV6bnFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gA27b7HB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B55B5606A32F;
	Sat, 19 Dec 2026 16:52:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gA27b7HB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 900381F000D9;
	Sat, 19 Dec 2026 16:52:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797699122;
	bh=f3+skw6N7a+ZLw71kbEm71ylSpw0LE86P7LcQlJt1DE=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=gA27b7HBnJHoxU4zwN1+UsBJGUjoAwS6Qhun9WosN+NNjx0nP/vCskT38kDE2QGiB
	 QpuKkeFeDYVdTWyULw9oTGw0Gg31z4uFWtxFaInku+BLubu3YYiV5gY8o5Ha6sI/E3
	 2Y8bG8LRL4gayNQLaUe/Cq5eLt5wg27kMHep/gqdo9vFmXAx+pg44s15WLDSpvVJzH
	 XDyvbGW1szi3fvnFHX/CotN/CCUPolPA7nL5YoNbMNFDT10lGviKnoAca2UfSYi26x
	 pHM6Dv+Eg13ixf4uhzMkPu+Bmidi7EP7WXVaqI+PAmmsknAY6NCJj9pKiZf/F8dLT8
	 a3iqCKb8P6XoQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 722B839D0C2F;
	Sat, 19 Dec 2026 16:52:02 +0000 (UTC)
Subject: Re: [GIT PULL] firewire fixes for v7.4-final
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261219020911.GA243573@sakamocchi.jp>
References: <20261219020911.GA243573@sakamocchi.jp>
X-PR-Tracked-List-Id: <linux1394.lists.linux.dev>
X-PR-Tracked-Message-Id: <20261219020911.GA243573@sakamocchi.jp>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394.git tags/firewire-fixes-7.4-final
X-PR-Tracked-Commit-Id: f8aaab592f5d58c013937cb5ae673e4a50b868ef
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 89bb779f866a8a849626a6b59adc3853ea6335e0
Message-Id: <179769912088.2395515.18042218709309356989.pr-tracker-bot@kernel.org>
Date: Sat, 19 Dec 2026 16:52:00 +0000
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: torvalds@linux-foundation.org, linux-kernel@vger.kernel.org, linux1394-devel@lists.sourceforge.net, linux1394@lists.linux.dev
X-Mailing-List: linux1394@lists.linux.dev
List-Id: <linux1394.lists.linux.dev>
List-Post: <mailto:linux1394@lists.linux.dev>
List-Help: <mailto:linux1394+help@lists.linux.dev>
List-Subscribe: <mailto:linux1394+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux1394+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux1394+owner@lists.linux.dev>
Precedence: list

The pull request you sent on Sat, 19 Dec 2026 11:09:11 +0900:

> git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394.git tags/firewire-fixes-7.4-final

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/89bb779f866a8a849626a6b59adc3853ea6335e0

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
