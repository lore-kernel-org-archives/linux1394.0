From: Ben Collins <bcollins@debian.org>
Subject: Re: [PATCH] - fix a bug in ieee1394/sbp2.c.
Message-ID: <20040528184955.GA31130@phunnypharm.org>
References: <20040528164958.GC1516@tirion.prodam>
Mime-Version: 1.0
In-Reply-To: <20040528164958.GC1516@tirion.prodam>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri May 28 12:26:12 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Luiz Fernando N. Capitulino" <lcapitulino@terra.com.br>
Cc: Andrew Morton <akpm@osdl.org>, linux1394-devel@lists.sourceforge.net

>  In drivers/ieee1394/sbp2.c::sbp2_start_device() line 879
> the memory for `scsi_id' is freed before the call to
> list_del(), thus list_del() will handle a NULL pointer.
> 
>  The patch bellow fixes that (only compiled, lack of
> hardware).

Good catch. Applied to my tree. Syncing with Linus/Andrew in a few
minutes.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



