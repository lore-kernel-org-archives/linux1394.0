From: "Randy.Dunlap" <rddunlap@osdl.org>
Subject: Re: [PATCH] allow ieee1394 kernel thread to be killed
Message-Id: <20040426154343.118efc4e.rddunlap@osdl.org>
In-Reply-To: <20040426220323.GT3647@phunnypharm.org>
References: <20040425224944.1178359f.rddunlap@osdl.org>
	<20040426110425.GJ3647@phunnypharm.org>
	<20040426102030.6877d489.rddunlap@osdl.org>
	<20040426171942.GO3647@phunnypharm.org>
	<20040426151908.23d53a86.rddunlap@osdl.org>
	<20040426220323.GT3647@phunnypharm.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr 26 15:51:04 2004
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

On Mon, 26 Apr 2004 18:03:23 -0400 Ben Collins wrote:

| > The patch that I posted did work for me, using signals.
| > But as I said, it's just one working solution.
| > I look forward to any working solution.  :)
| 
| It's not that it wouldn't work, but the reason we have to ignore signals
| is because if an sbp2 device is mounted during shutdown or reboot, the
| SIGTERM/SIGKILL sent by init would kill the process and then the later
| sync of the sbp2 devices would lock the machine.

Ah.  Thanks for the explanation.

--
~Randy



