From: Ben Collins <bcollins@debian.org>
Subject: Re: rmmod ohci1394 hangs with 2.6.6rc2, works with 2.6.5
Message-ID: <20040422222310.GN3647@phunnypharm.org>
References: <20040421112402.GA7570@suse.de> <20040421130831.GQ3647@phunnypharm.org> <20040422151530.6ea9c9d4.rddunlap@osdl.org>
Mime-Version: 1.0
In-Reply-To: <20040422151530.6ea9c9d4.rddunlap@osdl.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr 22 15:56:03 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Randy.Dunlap" <rddunlap@osdl.org>
Cc: olh@suse.de, linux1394-devel@lists.sourceforge.net

> Does the kill_proc() in ieee1394_core.c::ieee1394_cleanup()
> need similar treatment?
> 
> 	if (khpsbpkt_pid >= 0) {
> 		kill_proc(khpsbpkt_pid, SIGTERM, 1);
> 		wait_for_completion(&khpsbpkt_complete);
> 	}

Probably does.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



