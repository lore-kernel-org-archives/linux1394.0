From: Ben Collins <bcollins@debian.org>
Subject: Re: sbp2_remove() logs out before scsi lets go of the host
Message-ID: <20050717170113.GC7883@phunnypharm.org>
References: <42D6E1F3.1090100@s5r6.in-berlin.de> <42DA16DB.5000500@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <42DA16DB.5000500@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jul 17 11:32:37 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

That sounds like a good idea.

On Sun, Jul 17, 2005 at 10:29:15AM +0200, Stefan Richter wrote:
> I wrote:
> >sbp2_remove() is for example called when you run
> ># echo 1 > /sys/bus/ieee1394/devices/$GUID-$UD/ignore_driver
> >
> >sbp2_remove() then logs out of the device first, then removes
> >the scsi host. At least in case of harddisks, scsi tries to send
> >some commands to the device before it lets go of the device and
> >host. This leads to the scsi error handler repeatedly retrying to
> >abort commands, unjam the host, and resend commands.
> 
> According to this thread at linux-scsi
> http://marc.theaimsgroup.com/?t=112155579400001 , it is
> sd_shutdown()/ sd_sync_cache() which sends these commands.
> 
> I believe in addition to the above echo command, there are
> other triggers for the sync attempts after the FireWire
> disk is gone, but I can't remember specifics right now.
> 
> >Would it be possible to first remove the scsi host, then log out
> >of the device? Seems more sensible to me. If that is not possible
> >for whatever reason, we should at least modify the scsi error
> >handler so that it does not retry endlessly after logout.
> 
> Or perhaps better, add another failure case to
> sbp2scsi_queuecommand(), although I don't see at the moment how
> sbp2scsi_queuecommand() could be aware of an earlier logout.
> (Only of a logout without a re-login, that is.)
> 
> How about this? Use scsi_id_instance_data.sbp2_login_complete
> for login status only, i.e. add another scsi_id_instance_data
> member for reconnects, logouts, login queries. Ensure that
> sbp2_login_complete is cleared whenever sbp2 logged out. In
> sbp2scsi_queuecommand(), fail if sbp2_login_complete is 0.
> Would require a review of all places where login status changes
> and where sbp2_login_complete is accessed.
> -- 
> Stefan Richter
> -=====-=-=-= -=== =---=
> http://arcgraph.de/sr/
> 
> 
> -------------------------------------------------------
> SF.Net email is sponsored by: Discover Easy Linux Migration Strategies
> from IBM. Find simple to follow Roadmaps, straightforward articles,
> informative Webcasts and more! Get everything you need to get up to
> speed, fast. http://ads.osdn.com/?ad_id=7477&alloc_id=16492&op=click
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
SwissDisk  - http://www.swissdisk.com/



