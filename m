From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: Multiple LUNs Issue
Message-ID: <NDBBLGIKBJENLAMOLFHGAEBFBOAB.mknecht@controlnet.com>
MIME-Version: 1.0
In-Reply-To: <1050847129.24706.9.camel@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr 21 06:40:09 2003
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux-1394-Users <linux1394-user@lists.sourceforge.net>, Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>

> >    I'm just guessing that possibly your kernel is set up to only look at
> > the first LUN?
>
> This does not apply with current version of sbp2 multi-lun because I am
> registering them with SCSI as discrete units. This is something Ben
> wanted to change, and I tried. However, I find the
> sbp2+bus_reset+nodemgr SCSI registration process strange and difficult
> enough without adding true LUN support. Besides, its not like these are
> true SCSI addresses anyway.

Cool Dan. I just saw it and thought it might be part of the issue. I guess
it would be if you and Ben ever do change the way this is done.

Sorry to soak up bandwidth.

Cheers,
Mark





