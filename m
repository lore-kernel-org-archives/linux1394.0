From: Arne Caspari <arnem@informatik.uni-bremen.de>
Subject: Re: Initialization Differences between Windows and Linux OHCI
Message-ID: <20040621154612.GA16148@localhost>
References: <1087472872.5348.10.camel@HI260045.de.bosch.com> <20040617125346.GB29153@localhost> <1087798467.5380.21.camel@HI260045.de.bosch.com> <1087800272.2716.13.camel@dell> <1087825519.6295.31.camel@HI260045.de.bosch.com> <1087832248.2638.19.camel@dell>
Mime-Version: 1.0
In-Reply-To: <1087832248.2638.19.camel@dell>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jun 21 08:47:10 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kberg@pobox.com>
Cc: Danilo Reinhardt <Danilo.Reinhardt@de.bosch.com>, linux1394 mailing list <linux1394-devel@lists.sourceforge.net>

Reply to the mail from Steve Kinneberg (kberg@pobox.com):

> > After that the chip should be in snoop mode, with windows and a special
> > commercial driver from nital it works. With linux only after a softboot
> > from windows. 
> 
> Without documentation as to what the special Windows driver is doing,
> it'll be pretty hard to figure out what needs to be done in Linux.

I wonder if it would be very hard to load the Windows driver with a wrapper and just look what it is trying to write on initialization time. 

Too bad I do not have the time to do such things :-(


 -Arne
 



