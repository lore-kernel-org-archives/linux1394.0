From: Dan Hollis <goemon@localhost>
Subject: Re: 100% repeatable way to send firewire out to lunch permanently
 on 2.6.8.1
Message-ID: <Pine.LNX.4.44.0409132244290.11370-100000@sasami.anime.net>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Sep 13 22:52:18 2004
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: bcollins@debian.org, stefanr@s5r6.in-berlin.de

Stefan Richter writes:
> What we see is not necessarily sbp2's fault, it may also be a bug
> in one of the scsi drivers, or in the interaction between sbp2 and
> scsi.

If I do:

echo "scsi remove-single-device 1 0 0 0" > /proc/scsi/scsi

Then everything is perfectly fine and it survives. I can turn the drive 
back on and sbp2 autodetects and re-installs the device.

If I don't do this, then the system goes out to lunch as described, even 
if I turn the drive back on. It never recovers from 'cat /proc/scsi/scsi' 
which imho is a bug.

Shouldn't sbp2 driver do the remove-single-device automatically? If the 
device isn't opened by anything of course.

sbp2 certainly does the add-single-device automatically. 
remove-single-device would be for completeness.

-Dan




