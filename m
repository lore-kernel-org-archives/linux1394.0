From: Arne Caspari <arnem@informatik.uni-bremen.de>
Subject: Re: Initialization Differences between Windows and Linux OHCI
Message-ID: <20040617125346.GB29153@localhost>
References: <1087472872.5348.10.camel@HI260045.de.bosch.com>
Mime-Version: 1.0
In-Reply-To: <1087472872.5348.10.camel@HI260045.de.bosch.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun 17 05:56:35 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Danilo Reinhardt <Danilo.Reinhardt@de.bosch.com>
Cc: linux1394 mailing list <linux1394-devel@lists.sourceforge.net>

Reply to the mail from Danilo Reinhardt (Danilo.Reinhardt@de.bosch.com):

> Hello,
> 
> i've working on a IEEE1394 application based on the ohci1394 module. I
> now run into a problem that is a little bit curious for me.
> 
> I've read a suggestion from someone (i do not remember the name or
> topic) that suggest to boot first windows and after that does a soft
> reboot (no real power off) and try it again.

You left out a little information: Did this really fix anything?

What kind of trouble are you encountering? Are you talking to a specific device? In this case, maybe the windows driver initialized the device?

 -Arne







