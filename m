From: Dmitry Torokhov <dtor_core@ameritech.net>
Subject: Re: sbp2/scsi may not survive bus topology changes
References: <200408260727.i7Q7RCFV011657@einhorn.in-berlin.de>
In-Reply-To: <200408260727.i7Q7RCFV011657@einhorn.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200408271916.02506.dtor_core@ameritech.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Aug 27 17:17:00 2004
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>

On Thursday 26 August 2004 03:29 am, Stefan Richter wrote:
> Sbp2 under 2.6 always had more difficulties with 1394 bus resets
> and topology changes than under 2.4. Earlier drivers often failed
> to reconnect. Bus resets during data transfer almost always
> result in damaging scsi IO errors (also with current drivers
> IIRC).
> 
> Yesterday I observed another type of misbehaviour: I had 2 CD-ROM
> and 1 HDD connected over SBP2. I quit all processes that accessed
> the HDD but did not umount its partition. Then I switched one
> CD-ROM off. When I then started new processes that accessed the
> partition over SBP2, they hung immediately. The strangest thing
> is, there was not a single message from any kernel component in
> the syslog during the whole situation. When I shut the system
> down after that, messages like '/mnt/point is not mounted'
> appeared on the console shortly before shutdown. The shutdown
> scripts did not cause any kernel messages either.
> 

I think it's SCSI system fault - lately it started having trouble
with surprise removal of devices (or is it only sr_mod?). If I
rmmod sr_mod before disconnecting my DVD burner I can reconnect
without any trouble and when I turn is back on it is recoginzed
and works fine. If I tuen it off with the module loaded entire SCSI
system deadlocks on some semaphore.

It used to work just fine as recently as 2.6.6 I think.

-- 
Dmitry



