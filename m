From: Dan Maas <dmaas@maasdigital.com>
Subject: [minor nit] SBP-2 from multiple cards on the same bus
Message-ID: <20030619130957.A32378@morpheus>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun 19 10:11:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

A minor issue came up when I first plugged in my new sbp2 hard disk. I
have two OHCI cards and at the time I had a loopback cable connecting
them, so they were on the same bus. When I loaded sbp2 it said "login
failure" and the drive didn't work. I assume the sbp2 driver got
confused because the disk was visible to both OHCI cards. 

After I removed the loopback cable and reloaded sbp2 the drive worked
fine. (well, not having plug-and-play in the SCSI stack is annoying,
but I can deal with that).

This is not a serious problem for me. I can always remove the loopback
when I need to access a sbp2 disk. I was just wondering if there might
be an easy way to fix this behavior, or if it's too difficult to
bother with.

Regards,
Dan



