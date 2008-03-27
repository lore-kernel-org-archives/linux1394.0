Message-ID: <47EC2F40.3070002@s5r6.in-berlin.de>
Date: Fri, 28 Mar 2008 00:35:28 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: firecontrol/gscanbus and juju stack
References: <20080326151015.GA11176@frolo.macqel>	
	<20080327091613.GA31500@frolo.macqel>	
	<47EB842B.1070100@s5r6.in-berlin.de>	
	<200803271014.26489.jwilson@redhat.com>	
	<47EBBC21.1010309@s5r6.in-berlin.de>
	<27dd34e60803271554t2981ec0by770436c3a090da04@mail.gmail.com>
In-Reply-To: <27dd34e60803271554t2981ec0by770436c3a090da04@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: David Moore <dcm@mit.edu>, linux1394-devel@lists.sourceforge.net, Philippe De Muyter <phdm@localhost>

Dan Dennedy wrote:
> On Thu, Mar 27, 2008 at 8:24 AM, Stefan Richter
> <stefanr@s5r6.in-berlin.de> wrote:
>>>> (Perhaps I should have stopped working on bugs at some point and worked
>>>> on mainline libraw1394 juju support instead, with an eventual official
>>>> release...)
> 
> I just have not felt very motivated. I guess I was also stalling to
> see if the stability of firewire and uptake would be rapid enough to
> allow distros to cutover completely. But then I saw some were enabling
> both subsystems, OHCI 1.0 compatibility, and well, it's a little ugly
> and somewhat demoraliziing for me.

Well, the addition of the new drivers and ABI wasn't your doing.

When I supported the mainline submission of the drivers, I probably 
should have looked closer into the then current state of library 
support.  (What I couldn't anticipate either was which manpower for 
testing + bugfixing would actually be available vs. required during the 
months or quarters after the mainline submission.)

>>   - Do we want to cover the case that modules of both stacks are loaded?
> 
> I think we are stuck with it.
> 
>>     This may quickly happen if both stacks are installed and not all
>>     modules of one of the stacks are blacklisted.  The case that fw-core
>>     is running but fw-ohci is not (or is at least not bound to the
>>     controller(s)) is easy to detect:  Then only /dev/raw1394 exists but
>>     /dev/fw* don't.
>>     The other way around is also not too difficult to detect:  /dev/fw*
>>     exist (and /dev/raw1394 exists too but won't present you any host
>>     port).
> 
> Is there something that governs the priority of firewire-ohci vs. ohci1394?

AFAIK the kernel build infrastructure influences how drivers are tried 
for a device if two drivers are already loaded (or statically linked) 
for the same device.

According to what I saw in an unrelated bug report over at LKML, first 
firewire-ohci will be probed; if its probe fails, ohci1394 is probed.

[So far it is not a problem to have more than one driver matching a 
device.  The Linux driver core tries one driver after another.  The only 
problem with this is that users will be confused.  Greg Kroah-Hartman 
mentioned that he thought about adding the capability to bind more than 
one driver to a device, but others have argued that for physical devices 
which need two or more drivers, the natural way would be to instantiate 
one struct device for each of the actual device's functions.  In short, 
it's doubtful that the driver core will change anytime soon in a way 
which would render it dangerous to have both firewire-ohci and ohci1394 
inserted.]

Having both firewire-ohci and ohci1394 loaded is a configuration 
mistake, but easy to make.

Also easily happening is that only firewire-ohci + -core are loaded, a 
device like a camcorder is plugged in, firewire-core emits a hotplug 
event (a.k.a. uevent) with the specifier ID and version of the 
camcorder, udev loads raw1394 (and ieee1394, but not ohci1394).  Or 
worse, udev also loads dv1394 (hence also ohci1394).

All of these mishaps can of course be prevented by blacklisting the 
modules.  But this involves actively adding the blacklist entries.

I often thought about preventing the building of both stacks at once, 
but always decided not to because building them both is after all a 
valid thing to do.  My naive hope is that distributors (kernel 
packagers) are aware of how to handle this.
-- 
Stefan Richter
-=====-==--- --== ==-==
http://arcgraph.de/sr/



