From: Ben Collins <bcollins@debian.org>
Subject: Re: issues with TSB43AB22
Message-ID: <20040510131445.GC964@phunnypharm.org>
References: <20040508190055.JDRT27639.mta01-svc.ntlworld.com@[62.253.162.61]>
Mime-Version: 1.0
In-Reply-To: <20040508190055.JDRT27639.mta01-svc.ntlworld.com@[62.253.162.61]>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May 10 06:30:05 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: garlicbread@ntlworld.com
Cc: linux1394-devel@lists.sourceforge.net

> ohci1394: fw-host0: Set PHY Reg timeout [0xffffffff/0x00004000/100]

When the driver can't set the PHY reg, it is definitely hardware. Yes,
the Toshiba needs to be "enabled". The adapters on there are in a dead
state.

You can prove this by booting to WinXP, then soft booting to Linux (no
power cycle).

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



