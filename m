From: Ben Collins <bcollins@debian.org>
Subject: Re: 100% repeatable way to send firewire out to lunch permanently on 2.6.8.1
Message-ID: <20040914134934.GC2826@phunnypharm.org>
References: <Pine.LNX.4.44.0409132244290.11370-100000@sasami.anime.net>
Mime-Version: 1.0
In-Reply-To: <Pine.LNX.4.44.0409132244290.11370-100000@sasami.anime.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Sep 14 07:01:07 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Hollis <goemon@localhost>
Cc: linux1394-devel@lists.sourceforge.net, stefanr@s5r6.in-berlin.de

On Mon, Sep 13, 2004 at 10:51:05PM -0700, Dan Hollis wrote:
> Stefan Richter writes:
> > What we see is not necessarily sbp2's fault, it may also be a bug
> > in one of the scsi drivers, or in the interaction between sbp2 and
> > scsi.
> 
> If I do:
> 
> echo "scsi remove-single-device 1 0 0 0" > /proc/scsi/scsi
> 
> Then everything is perfectly fine and it survives. I can turn the drive 
> back on and sbp2 autodetects and re-installs the device.
> 
> If I don't do this, then the system goes out to lunch as described, even 
> if I turn the drive back on. It never recovers from 'cat /proc/scsi/scsi' 
> which imho is a bug.
> 
> Shouldn't sbp2 driver do the remove-single-device automatically? If the 
> device isn't opened by anything of course.
> 
> sbp2 certainly does the add-single-device automatically. 
> remove-single-device would be for completeness.

It's a timing issue. The callbacks, and how they occur in the model layer
between scsi and sbp2 is always getting borked up. I've done tweaking on
this probably a half dozen times, every time it breaks because of some
"minor" change in either the driver model, or in scsi.

It's a real pain in the ass.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



