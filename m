From: Arne Caspari <arnem@informatik.uni-bremen.de>
Subject: Re: Initialization Differences between Windows and Linux OHCI
Message-ID: <20040622102322.GA1161@localhost>
References: <1087472872.5348.10.camel@HI260045.de.bosch.com> <20040617125346.GB29153@localhost> <1087798467.5380.21.camel@HI260045.de.bosch.com> <1087800272.2716.13.camel@dell> <1087825519.6295.31.camel@HI260045.de.bosch.com> <1087832248.2638.19.camel@dell> <1087887199.5337.12.camel@HI260045.de.bosch.com>
Mime-Version: 1.0
In-Reply-To: <1087887199.5337.12.camel@HI260045.de.bosch.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jun 22 03:33:06 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Danilo Reinhardt <Danilo.Reinhardt@de.bosch.com>
Cc: linux1394 mailing list <linux1394-devel@lists.sourceforge.net>

Reply to the mail from Danilo Reinhardt (Danilo.Reinhardt@de.bosch.com):

> Arne, there are such wrappers out there?

There are certainly no wrappers for bus drivers out there. But since we are only interested in the driver initialization, you won't need a full wrapper. 

I think NDISWRAPPER does a similar thing to network drivers - maybe it can be used as a base. 

How does the nital driver fit into the system? Is it on top of the standard windows OHCI driver? In this case you might get away with a simple WDM sniffer to see what it passes down to the OHCI driver. 

 -Arne


> 



