Message-ID: <46792CEC.3070407@s5r6.in-berlin.de>
Date: Wed, 20 Jun 2007 15:34:36 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: PHY reg timeout
References: <a5536fa20706071009i5ceacf3bsd8202b72bdbfb619@mail.gmail.com>
In-Reply-To: <a5536fa20706071009i5ceacf3bsd8202b72bdbfb619@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Russel Hill <russh347@gmail.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Russel Hill wrote on 2007-06-07 (full quote because of the time lag
since it was posted):
> This is very odd. We have a machine which has been around a while. It has a
> 9 firewire devices. Two of them are more-or-less generic Linux boxes. The
> remaining 7 are custom hardware. When we power the system down cold (all
> devices) and power back up, one of the Linux boxes reports lots of PHY reg
> timeouts when we try to initialize the receive contexts (I don't know
> exactly . If we reset (or power cycle) just that Linux box, all is well. If
> we cold boot with the firewire cables unplugged from this Linux box, then
> plug them in, all is well. rmmod hung when I tried it.
> 
> Recently we upgraded from 2.6.12 to 2.6.17.3, in that process we upgraded
> libraw1394 to svn version 172. There were no significant changes to the
> hardware.  Prior to the upgrade, this problem did not occur.
> 
> We've built many of these systems. Only 3 of them are experiencing this
> problem. Of course, none of them are in a convenient situation for debug.
> They run 24/7. Arranging downtime to diagnose this is troublesome. Getting
> to them also requires a certain amount of travel.
> 
> I have a couple of experiments I'd like to run: can I clear it with a bus
> reset from another device, can I track down a specific device or branch of
> the topology that seems to correlate with the problem.
> 
> I would appreciate any thoughts others might have. In the meantime, I'll
> keep trying to reproduce this in the lab.

Our bus management code in the ieee1394 driver (actually only an Iso
Resource Manager implementation, by far not a complete Bus Manager
implementation) is not the ultimate in sophistication.  On buses with
several devices and more than one Linux IRM, the IRMs trigger a lot of
superfluous bus resets.  If that's the case for your setup, then you
will see it in respective messages in dmesg.  The current workaround is
to load ieee1394 on all but one machine with the module parameter
disable_irm=1.

Of course, superfluous bus resets are per se merely a nuisance; the
actual problems that you got (failing initialization of the ohci1394
driver, hanging rmmod) are additional bugs.  But I don't think they are
among the known + unfixed bugs that we have listed in bugzilla...
http://bugzilla.kernel.org/buglist.cgi?product=Drivers&component=IEEE1394&bug_status=NEW&bug_status=ASSIGNED&bug_status=DEFERRED&bug_status=NEEDINFO
...nor in the closed or rejected bugs:
http://bugzilla.kernel.org/buglist.cgi?product=Drivers&component=IEEE1394&bug_status=CLOSED&bug_status=REJECTED

Or wait, hang in rmmod could perhaps be this one:
http://bugzilla.kernel.org/show_bug.cgi?id=7792
-- 
Stefan Richter
-=====-=-=== -==- =-=--
http://arcgraph.de/sr/



