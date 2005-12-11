Subject: Re: How can I get the number of ISO channels of a card?
From: Damien Douxchamps <damien@douxchamps.net>
In-Reply-To: <439C13FA.8040401@s5r6.in-berlin.de>
References: <1134279591.2425.11.camel@localhost>
	 <439C097A.6030403@s5r6.in-berlin.de> <1134300814.2425.29.camel@localhost>
	 <439C13FA.8040401@s5r6.in-berlin.de>
Message-Id: <1134308184.2425.60.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Dec 11 05:38:00 2005
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux 1394 development list <linux1394-devel@lists.sourceforge.net>

On Sun, 2005-12-11 at 12:56 +0100, Stefan Richter wrote:
> Damien Douxchamps wrote:
> > On Sun, 2005-12-11 at 12:11 +0100, Stefan Richter wrote:
> >>ohci1394_pci_probe() contains two debug messages which print these 
> >>numbers which are obtained from hardware registers.
> ...
> > Thus the info exists, this is very good news. But my question was not
> > very clear: I'm actually looking for a way to get this
> > "ohci->nb_iso_rcv_ctx" inside libdc1394 in order to avoid to assign
> > invalid ISO contexts.
> > 
> > Is there a way to get this number out of the kernel space into the
> > library? (I've never worked with ohci1394)
> 
> There are a few possibilities:
> 
>    - As a shortcut, ohci1394 could make these numbers (and even those
>      of currently used vs. free contexts) available via sysfs attributes.
>      But that would basically create a new interface between userspace
>      (libdc1394) and ohci1394, which is not a clean solution.
> 
>    - As a variation of this, we could extend the low/mid level interface
>      of the 1394 drivers and let ieee1394 export those sysfs attributes.
>      Also not extremely clean.
> 
>    - Alternatively, we could extend
>        · the low/mid level interface of the 1394 drivers,
>        · raw1394,
>        · libraw1394 (and/or if desired, libdc1394)
>      to pass such information up through the layers.

The best for me would be to have a function, e.g. in libraw1394, that
would give a context number on request (if available) or an error
(otherwise). Another function would be called to release the context.

> Before doing this, the use case and information requirement should be 
> made more clear. Do you just want to avoid that initialization of iso 
> reception/transmission eventually fails because application software 
> does not know what the limits are, and error values are too unspecific?

Yes. Currently there is no way to know in userspace (libdc1394) if a
context is already used (AFAIK). This task is left to the application
program using the libdc1394, which means it's often hardcoded to 0 or 1.
Obviously this is not a Very Good Thing (tm).

To fix this problem, I would like to implement an automatic ISO context
allocation in libdc1394. My first idea was that the number of contexts
would be enough but your reply made me realise that of course other
devices compete for the precious contexts (SBP2?). Something may thus be
necessary at a lower level to keep track of what is used (wild guess).

> You are more interested in the number of _unused_ contexts than in the 
> total number of hardware-implemented contexts, right?

That's right, I need to know what's available.

Bonus question: how is this issue handled for DV streams (libiec61883?
dc1394?) 

Damien 



-- 
  _    Damien 'Takahara' Douxchamps, PhD
 ('-   Post-doctoral investigator
 //\   Image Processing Group, NAIST
 V_/_  http://chihara.aist-nara.ac.jp/





