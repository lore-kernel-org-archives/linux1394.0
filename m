Mime-Version: 1.0 (Apple Message framework v619)
Message-Id: <2C217306-11ED-11D9-B089-003065DBFE3C@monsterbot.com>
From: john Galloway <jrg@monsterbot.com>
Subject: status codes used in ohci1394.c?? (kernel 2.6.8.1)
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Sep 29 01:03:10 2004
Content-Type: text/plain; charset=US-ASCII; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

The first reqTxComplete interrupt that comes back
trying to read from my iSight camera has a status
associated with it of 0x8003 when things go wrong
on my mini-itx board  and 0x8012 when it works on my
PC.  But I see no defines for these bits, just hex
constants (usually just 0x800 or 0x400 none of which
are on in this case). The status in question is returned via

	reg_read( ohci, d->ctrlSet)

Are these bits documented somewhere?
  -jrg




