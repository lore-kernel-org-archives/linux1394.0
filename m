From: Ben Collins <bcollins@debian.org>
Subject: Re: about compile driver
Message-ID: <20030814145248.GR9979@phunnypharm.org>
References: <Law9-F41KoFz6Tt6Zpy00007f34@hotmail.com>
Mime-Version: 1.0
In-Reply-To: <Law9-F41KoFz6Tt6Zpy00007f34@hotmail.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Aug 14 09:58:20 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: HU Shark <leonshark@hotmail.com>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, Aug 13, 2003 at 02:24:57PM +0000, HU Shark wrote:
> At first I compiled ieee1394 drivers with kernel and then deleted all 
> source code. Now after several weeks, I recompile kernel but not ieee1394 
> drivers.(all other things are same. ie: kernel version,config, sys 
> envirement). I surprise that I can't load ieee1394 drivers. It reports a 
> lot of unresloved symbol to me such as "create_proc_entry_R.....".
> 
> Must I compile ieee1394 drivers with kernel source if I change kernel even 
> every thing is same?
> And other linux drivers must be done like this?

You compiled with versioned symbols. This is basic kernel compile stuff,
and not really related to ieee1394.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



