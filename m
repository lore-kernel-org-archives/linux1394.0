From: Ben Collins <bcollins@debian.org>
Subject: Re: A solution for bus resets
Message-ID: <20041213144730.GD18851@phunnypharm.org>
References: <20041213.082657.112626482.ppercot@free.fr>
Mime-Version: 1.0
In-Reply-To: <20041213.082657.112626482.ppercot@free.fr>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Dec 13 07:51:05 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Patrick Percot <ppercot@free.fr>
Cc: linux1394-user@lists.sourceforge.net, linux1394-devel@lists.sourceforge.net

> +		interruptible_sleep_on_timeout(&reset_wait_queue, 0.2 * HZ);

You can't use decimals in kernel code (could require floating point
procedures, which cannot be in the kernel). Instead do something like:

	HZ / 5


-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



