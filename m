Subject: Re: Initialization Differences between Windows and Linux OHCI
From: Danilo Reinhardt <Danilo.Reinhardt@de.bosch.com>
In-Reply-To: <20040617125346.GB29153@localhost>
References: <1087472872.5348.10.camel@HI260045.de.bosch.com>
	 <20040617125346.GB29153@localhost>
Message-Id: <1087798467.5380.21.camel@HI260045.de.bosch.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jun 20 23:15:02 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394 mailing list <linux1394-devel@lists.sourceforge.net>

Hello Ben, Arne!

The devices i'm spoken about are equipped with a TSB82AA2 chipset from
Texas Instruments. What I do is a university research project about the
possibility to create a firewire bridge using 2 normal ohci cards.

The major problem by now is the propper initialization of the cards.
There are a windows driver out there that initialize the cards in a so
called snoop mode (with some little hardware modifications). All
information from TI says that there has to be no special software
initialization done to activate this mode, but with the linux ohci (or a
slightly modified version of it) it doesnt work. 

Now i want to know if someone in the past has a similiar problem. For
example, he has to start windows first, and after a reboot, with linux
it works too, without windows, it doesnt work... 

It's just a shoot in the dark, but maybe it give me a little help!

I hope you understand my problem, it wasnt a bug report. ;)

Bye and thanx in advance!
Dan





