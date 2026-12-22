Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904529;
	b=VnCladYDkxoPRjf7KCdPN1ioZ4eJQJlEgJIuztjfyZ4IWhE1FhzEt7CXe4FhrdnYCp/0
	 LNUFMDtKBWil0U9+MDdl7vitSBRyBm3G0an9Hjuc9e8xrhJGZnofa94cJRt606hgGsvG2
	 yZlLMiEwEAnfJVqcCnZjhorEVWmztToAzlNbUyH05R8g6AuIx3BydMoHdgTsibGIZ2r/u
	 BxDUcfO2wppEprljFJXmxdKR49vKMoWSPu35KaIEWvhs/tDMAZ2lvbEqQsFf95GN++/EZ
	 tvjKg6GFndJMVswdUb6lwU2x1uw2BEQbIanl5UFJYvtn8DQG5syS08UhBrPuS+QJPdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904529;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=n9Rz8W/PzPzPWTYgG+e/+Jj1/NZ5tlsbUkvurgqj1YU=;
	b=WRGb/y6jhw6pC3Mo+Z5syUM0K8B0wIxalEXwTkAxs91cGrFGSFZOHjJ+wMlwd3yXCaBg
	 GPOCorwnJGVjzQUatRAKiWqhs6bMJfBKv/pMSwBF2DOJzPoEEj9fQ+6FB7xhNHl3XTTki
	 E0POyJVNBohNum4+8+O+2zRQr33ZQSPIqtAzdyx6OLXowSQlWU4kXNL7kxuEq6oome49q
	 PCtHUfRnv+mUdU81ysRqON1I55x5KFAFgHq7N9V2W7VMjZ71Og/y6wpFgoMhMVEYgUuEY
	 5ZkYDIq4SdxY+0W4vycHjtK+iC5gSHvcG7F01I/YCGKagS497xUDl3mHVRcHU08VdvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="oo/ZTBmD";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA712606A334;
	Tue, 22 Dec 2026 01:55:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oo/ZTBmD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7BC91F000D9;
	Tue, 22 Dec 2026 01:55:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797904529;
	bh=n9Rz8W/PzPzPWTYgG+e/+Jj1/NZ5tlsbUkvurgqj1YU=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=oo/ZTBmDv3Wt/9UB7N/Jm8YMPeYADSXhOYSUnhI6PNB5lCArNzK5eWyp6MQHRpRnz
	 QSQxufAQPV999/8bQd2dIBegoDJUP8t11KprXYJJQIrcW0ZNcziacIYJuLKUmqIqTF
	 a34+6MxN9HDb4upaTwTynzTh78+j8AJ9yK2ho1/+CZP7edeAYR9aJXK1/RbceqWdcs
	 UpIOref4li6yikEq/MEPpFa9MZ/K+c4VZ089zDfU6Bv9nFkxgdzPd8xLkq1xkXVhLt
	 BAP82ZY24NuIpsGJzlv9awxMT2xVCxGVaM2/TE1NAuJCZbLEdPddZSFOnTYQJjXfAI
	 GsWlMtxUHFh9w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACB713808236;
	Tue, 22 Dec 2026 01:55:29 +0000 (UTC)
Subject: Re: [GIT PULL] firewire updates for 7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261221100729.GA462467@sakamocchi.jp>
References: <20261221100729.GA462467@sakamocchi.jp>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261221100729.GA462467@sakamocchi.jp>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394.git tags/firewire-updates-7.5
X-PR-Tracked-Commit-Id: 5acba893598faa9addd5be1252adf66242aad0be
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: d45bd8ae866043e4400d7a73cbbea8190a554a9d
Message-Id: <179790452841.532978.15112348449205352681.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 01:55:28 +0000
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: torvalds@linux-foundation.org, linux-kernel@vger.kernel.org, linux1394@lists.linux.dev, linux1394-devel@lists.sourceforge.net
X-Mailing-List: linux1394@lists.linux.dev
List-Id: <linux1394.lists.linux.dev>
List-Post: <mailto:linux1394@lists.linux.dev>
List-Help: <mailto:linux1394+help@lists.linux.dev>
List-Subscribe: <mailto:linux1394+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux1394+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux1394+owner@lists.linux.dev>
Precedence: list

The pull request you sent on Mon, 21 Dec 2026 19:07:29 +0900:

> git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394.git tags/firewire-updates-7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/d45bd8ae866043e4400d7a73cbbea8190a554a9d

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
