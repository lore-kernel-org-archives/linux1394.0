Message-ID: <20040621062824.71204.qmail@web12005.mail.yahoo.com>
From: Bradley Klinkradt <b_klinkradt@yahoo.com>
Subject: Re: Initialization Differences between Windows and Linux OHCI
In-Reply-To: <1087798467.5380.21.camel@HI260045.de.bosch.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jun 20 23:29:04 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Danilo Reinhardt <Danilo.Reinhardt@de.bosch.com>, linux1394 mailing list <linux1394-devel@lists.sourceforge.net>

Hi Dan,

We looked at a similar project a year or two ago and
the only solution we saw was the user of some PCILynx
cards and the project was abondoned.  But I was
unaware of being able to modify OHCI HW to permit
snoop mode.  Are you able to point me at a site where
I can read up about these modifications?

Thanks,
Brad

--- Danilo Reinhardt <Danilo.Reinhardt@de.bosch.com>
wrote:
> Hello Ben, Arne!
> 
> The devices i'm spoken about are equipped with a
> TSB82AA2 chipset from
> Texas Instruments. What I do is a university
> research project about the
> possibility to create a firewire bridge using 2
> normal ohci cards.
> 
> The major problem by now is the propper
> initialization of the cards.
> There are a windows driver out there that initialize
> the cards in a so
> called snoop mode (with some little hardware
> modifications). All
> information from TI says that there has to be no
> special software
> initialization done to activate this mode, but with
> the linux ohci (or a
> slightly modified version of it) it doesnt work. 
> 
> Now i want to know if someone in the past has a
> similiar problem. For
> example, he has to start windows first, and after a
> reboot, with linux
> it works too, without windows, it doesnt work... 
> 
> It's just a shoot in the dark, but maybe it give me
> a little help!
> 
> I hope you understand my problem, it wasnt a bug
> report. ;)
> 
> Bye and thanx in advance!
> Dan
> 
> 
> 
> 
>
-------------------------------------------------------
> This SF.Net email is sponsored by The 2004
> JavaOne(SM) Conference
> Learn from the experts at JavaOne(SM), Sun's
> Worldwide Java Developer
> Conference, June 28 - July 1 at the Moscone Center
> in San Francisco, CA
> REGISTER AND SAVE! http://java.sun.com/javaone/sf
> Priority Code NWMGYKND
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
>
https://lists.sourceforge.net/lists/listinfo/linux1394-devel
> 



		
__________________________________
Do you Yahoo!?
New and Improved Yahoo! Mail - Send 10MB messages!
http://promotions.yahoo.com/new_mail 



