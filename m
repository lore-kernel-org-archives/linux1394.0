From: Ben Collins <bcollins@debian.org>
Subject: Re: [PATCH] allow ieee1394 kernel thread to be killed
Message-ID: <20040426220323.GT3647@phunnypharm.org>
References: <20040425224944.1178359f.rddunlap@osdl.org> <20040426110425.GJ3647@phunnypharm.org> <20040426102030.6877d489.rddunlap@osdl.org> <20040426171942.GO3647@phunnypharm.org> <20040426151908.23d53a86.rddunlap@osdl.org>
Mime-Version: 1.0
In-Reply-To: <20040426151908.23d53a86.rddunlap@osdl.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr 26 15:41:11 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Randy.Dunlap" <rddunlap@osdl.org>
Cc: linux1394-devel@lists.sourceforge.net

> The patch that I posted did work for me, using signals.
> But as I said, it's just one working solution.
> I look forward to any working solution.  :)

It's not that it wouldn't work, but the reason we have to ignore signals
is because if an sbp2 device is mounted during shutdown or reboot, the
SIGTERM/SIGKILL sent by init would kill the process and then the later
sync of the sbp2 devices would lock the machine.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



