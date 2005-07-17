Message-ID: <42DA16DB.5000500@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: sbp2_remove() logs out before scsi lets go of the host
References: <42D6E1F3.1090100@s5r6.in-berlin.de>
In-Reply-To: <42D6E1F3.1090100@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jul 17 01:31:14 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I wrote:
> sbp2_remove() is for example called when you run
> # echo 1 > /sys/bus/ieee1394/devices/$GUID-$UD/ignore_driver
> 
> sbp2_remove() then logs out of the device first, then removes
> the scsi host. At least in case of harddisks, scsi tries to send
> some commands to the device before it lets go of the device and
> host. This leads to the scsi error handler repeatedly retrying to
> abort commands, unjam the host, and resend commands.

According to this thread at linux-scsi
http://marc.theaimsgroup.com/?t=112155579400001 , it is
sd_shutdown()/ sd_sync_cache() which sends these commands.

I believe in addition to the above echo command, there are
other triggers for the sync attempts after the FireWire
disk is gone, but I can't remember specifics right now.

> Would it be possible to first remove the scsi host, then log out
> of the device? Seems more sensible to me. If that is not possible
> for whatever reason, we should at least modify the scsi error
> handler so that it does not retry endlessly after logout.

Or perhaps better, add another failure case to
sbp2scsi_queuecommand(), although I don't see at the moment how
sbp2scsi_queuecommand() could be aware of an earlier logout.
(Only of a logout without a re-login, that is.)

How about this? Use scsi_id_instance_data.sbp2_login_complete
for login status only, i.e. add another scsi_id_instance_data
member for reconnects, logouts, login queries. Ensure that
sbp2_login_complete is cleared whenever sbp2 logged out. In
sbp2scsi_queuecommand(), fail if sbp2_login_complete is 0.
Would require a review of all places where login status changes
and where sbp2_login_complete is accessed.
-- 
Stefan Richter
-=====-=-=-= -=== =---=
http://arcgraph.de/sr/



