From: Wim Coekaerts <wim.coekaerts@oracle.com>
Subject: Re: 1394b support coming
Message-ID: <20030315165259.GE846@ca-server1.us.oracle.com>
References: <20030315153402.GC1681@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20030315153402.GC1681@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Mar 15 09:24:12 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

very cool !

I wonder what the latency on those cards is if you were to dma a packet
across from one node to another


On Sat, Mar 15, 2003 at 10:34:02AM -0500, Ben Collins wrote:
> ohci1394_0: OHCI-1394 1.1 (PCI): IRQ=[7327360] MMIO=[1ff04000000-1ff040007ff]  Max Packet=[4096]
> 
> Thanks to TI, I have two of these S800 cards. My current work will be to
> get 1394b support into the tree. If anyone has some prior work, or
> work-in-progress, let me know. These are TSB82AA2 chipsets, dual-port
> cards. I'm still waiting to get some actual S800 capable devices (LaCie
> is posibly going to help with that).
> 
> Hopefully I can force some way to split up into a more diverse set of
> bus's to test some of the 1394b things.
> 
> -- 
> Debian     - http://www.debian.org/
> Linux 1394 - http://www.linux1394.org/
> Subversion - http://subversion.tigris.org/
> Deqo       - http://www.deqo.com/
> 
> 
> -------------------------------------------------------
> This SF.net email is sponsored by:Crypto Challenge is now open! 
> Get cracking and register here for some mind boggling fun and 
> the chance of winning an Apple iPod:
> http://ads.sourceforge.net/cgi-bin/redirect.pl?thaw0031en
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel



