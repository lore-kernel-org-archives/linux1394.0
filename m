From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: 200GB WD drive only 137GB usable
Message-ID: <NDBBLGIKBJENLAMOLFHGCEDJBLAB.mknecht@controlnet.com>
MIME-Version: 1.0
In-Reply-To: <20030313222240.GB1396@cicero.werkleitz.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar 13 14:48:08 2003
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Martin Mueller <mm@sig21.net>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

> > 1) What does the drive do under some other OS?
>
> Other OS? What other OS? (sorry couldn't resist :-) Seriously, I have
> no other OS ... running Linux since 1994 exclusively ... I can take
> the disk with me to work tomorrow and try it with MacOS 9 (no X there
> yet) but even there is no Windows.

<hehe> I would have been disappointed by any other answer, but none the
less, a Windows or Mac box would provide more info...

>
> > 2) Can you partition the drive and get all 200MB in two 100MB
> partitions?
>
> Nope, the disk is reported to have only 137GB in total:
>
> Mar 13 22:44:26 judas kernel: Attached scsi disk sda at scsi0,
> channel 0, id 1, lun 0
> Mar 13 22:44:26 judas kernel: SCSI device sda: 268435455 512-byte
> hdwr sectors (137439 MB)
> Mar 13 22:44:26 judas kernel:  sda: sda1

I think that sort of makes my point - if it has 512-byte hdwr sectors, then
hasn't it been partitioned and formatted already?

It might be that you need to make the clusters larger or something.....

And then running it on a machine named 'Judas' is probably not the best
idea... ;-)






