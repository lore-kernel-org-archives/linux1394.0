From: Ben Collins <bcollins@debian.org>
Subject: Re: [PATCH] add locking to sbp2scsi_reset (merge from 2.6.13)
Message-ID: <20050709224127.GQ29099@phunnypharm.org>
References: <200507092226.j69MQI5Y019342@einhorn.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200507092226.j69MQI5Y019342@einhorn.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jul  9 15:42:12 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sun, Jul 10, 2005 at 12:26:16AM +0200, Stefan Richter wrote:
> I wrote:
> > Taken from a patch by Jeff Garzik, committed to Linus' tree on June 17:
> > allow sleeping in ->eh_device_reset_handler()
> 
> As far as I can tell, this is the last lag of our repo behind 2.6.13-rc2
> except for the TYPE_RBC stuff in sbp2.[ch]. The rest of the diff between
> ours and Linus' tree seem to be updates on our side that need to be
> pushed to Linus.
> 
> I will test my SBP-2 gadgets with the TYPE_RBC change later today.

Thanks, from what I can tell, if you have the locking changes, and backout
the RBC change, things work with SBP2. I think the problem lies in the
moving of where the translaction occurs. Why things were moved to another
location in the code path, I've no idea.

Please Cc scsi-dev on your findings, and I believe there is some info in
/sys/ that can help to pinpoint somethings about the devices being tested.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
SwissDisk  - http://www.swissdisk.com/



