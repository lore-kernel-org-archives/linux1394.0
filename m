Message-ID: <4325AC0D.9010903@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: hotplug events missing
References: <200509112318.47650.wagi@monom.org> <4324B040.1040102@s5r6.in-berlin.de> <43253E9F.5090806@monom.org>
In-Reply-To: <43253E9F.5090806@monom.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Sep 12 09:25:13 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, freebob-devel@lists.sourceforge.net
Cc: Daniel Wagner <wagi@monom.org>

Daniel Wagner wrote:
> Stefan Richter wrote:
>> Do you need to start new apps on each bus reset? This may be a bit 
>> costly, considering how frequently bus resets might occur for various 
>> reasons.
> 
> I thought the nodemgr does not send for every bus reset an event.
> 
> from static int nodemgr_host_thread(void *__hi):
> 
>              /* Pause for 1/4 second in 1/16 second intervals,
>                 * to make sure things settle down. */

Correct, nodemgr already "debounces" bus resets.

>> How is the AV/C model change manifesting? If the node increases its 
>> ROM generation in the bus info block, then nodemgr should issue 
>> 'remove' and 'add' events for all unit directories to hotplug by way 
>> of Linux' driver core
> 
> For example, the AV/C model can change if  the number of channels 
> switches from 44.1.kHz to 192 kHz sampling frequency. The reason is that 
> the device does not have enough cpu power to handle the same number of 
> channels for all frequencies. The config com generation count can change 
> but it is not necessary. It depends on other factors as well.

The ROM checks in nodemgr could perhaps be extended. Nodemgr is partly 
bus management, partly node management, partly application layer (in 
terms of IEEE 1394 layering). Of course too much high-level protocol 
related functionality in the kernel (or ieee1394 core for that matter) 
has its downsides.

So I think the choice is between
  a) letting userspace do it all on itself by means of bus reset handler
     (might require a daemon, i.e. some kind of duplicate of the nodemgr
     kernel daemon),
  b) generate hotplug events after every bus reset (with simple debounce
     logic),
  c) let nodemgr always fetch complete ROMs and compare them with
     completely chached ROMs for differences, then generate add/ remove/
     change events accordingly,
  d) like the latter, but specificly for AV/C units.

b could be refined to c or d later. c and d are more correct than b. c 
is more universal and perhaps lighter than d, but d has the benefit of 
being backed by a specification.

If you like to go by b as you initially proposed, consider to add a 
module load parameter or a sysfs attribute as a switch for that behaviour.
-- 
Stefan Richter
-=====-=-=-= =--= -==--
http://arcgraph.de/sr/



