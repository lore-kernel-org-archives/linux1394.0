Message-ID: <497391ED.20109@s5r6.in-berlin.de>
Date: Sun, 18 Jan 2009 21:32:45 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: firewire bug
References: <BAY117-W43AADD9A87374ABBFCBDF8F2D80@phx.gbl>
	<496B7D19.7040102@s5r6.in-berlin.de>
	<BAY117-W545A17E503494C27A411BBF2D70@phx.gbl>
In-Reply-To: <BAY117-W545A17E503494C27A411BBF2D70@phx.gbl>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: M K <ota_yhteytta@hotmail.com>
Cc: linux1394-devel@lists.sourceforge.net

(Cc'ing linux1394-devel, to keep them in the know)

M K wrote on 2009-01-15:
>>> fedora 10: kernel 2.6.27.5-117.fc10.i686 dmesg:
>>>
>>> firewire_core: skipped bus generations, destroying all nodes
>>> firewire_core: Parent port inconsistency for node 0: parent_count=1
...
>>> firewire_core: created device fw0: GUID 8b3f0200692340d7, S400
>>> firewire_ohci: inconsistent self IDs
>>> firewire_core: skipped bus generations, destroying all nodes
>>> firewire_core: created device fw0: GUID 8b3f0200692340d7, S400
>>> firewire_core: skipped bus generations, destroying all nodes
>>> firewire_core: Parent port inconsistency for node 0: parent_count=1
>>> firewire_core: topology build failed
>> 
>> What happens is that the controller sends many interrupts to the CPU,
>> signaling to the CPU that the driver can now read "self identification"
>> data from a buffer.  Yet the controller stored garbage in this buffer.
>>
>> Does the machine lock up due to that?  I suppose not, otherwise you
>> wouldn't have obtained this log... unless you used netconsole perhaps.
>>
>> I expect these kinds of events to cause high CPU load, possibly to a
>> degree that makes the machine almost (but not entirely) unusable.  It
>> should however go back to normal when you unplug the cable.  Does it?
> 
> Yes, that is true. Fedora 10: kernel 2.6.27.5-117.fc10.i686 is the only
> distro that doesn't hang after canon md110 is connected.

The self ID reception code in that kernel is supposed to be the most
accurate; so that's somewhat of a relief.  :-)

> I think it is also
> the only distro that doesn't have raw1394 etc. drivers installed by default.

That's right; Fedora only use the new firewire drivers since F7,
3rd-party packages aside.

>>> zenwalk kernel 2.6.27.10?:
>>> ochi1394: fw-host0: SelfID is inconsistent [0x00000000,0x00000000]
>>> ochi1394: fw-host0: SelfID is inconsistent [0x00000000,0x00000000]
>>> some hexadesimal numbers in brackets 0x0000732, 0x4900ebbe, 0x000014F7, 0x000014F8, 0x000081a4,
>>>                                      0x12f895db, 0x000007f6
>> Does this lock up?
> 
> yes.

Hmm.  I need to look into which integrity checks might be missing there
when I get the time.  It's hard to tell for know whether this can be
easily fixed; after all the self ID handling interface between ohci1394
and ieee1394 (in contrast to the equivalent interface between
firewire-ohci and firewire-core) was one of the motivations for the
author of the new stack to propose his rewrite rather than to improve
the old one.

>>> chakra-i686-081220-alpha1.iso:
>>> iee1394: SelfIDs failed root check
>>> iee1394: Error in SelfID stage, resetting
>>>                   .
>>>                   .
>>>                   .
>>> ... and machine hangs
>> Which exact kernel version does this distro have?
> 
> 2.6.27.7?
> 
>>> jaunty-desktop-i386.iso (kernel:2.6.28):
>>> starting machine with canon md110 connected in firewire port end in hang after few seconds.
>>> Caps lock flashes.
>> Uh oh, that's bad.  Is this distro attaching ieee1394 + ohci1394 to the
>> controller (I think it does) or firewire-core + firewire-ohci?
> 
> I belive its firewire-ohci etc. But to be sure it must be verified.

/If/ that is firewire-ohci, not ohci1394, then there are two things wrong:

  - Ubuntu should provide a blacklist of the new firewire drivers
    somewhere /etc/modprobe*, because their default are the old
    drivers and they enabled the new ones in parallel only for
    testing.  Without the blacklist directives, firewire-ohci will
    be bound to FireWire controllers before ohci1394 is considered.

  - firewire-core in mainline Linux, and thus in Ubuntu's kernel,
    still lacks one bus topology integrity check which linux1394-2.6.git
    already has.  Fedora kernels have it too.

I posted another firewire-core enhancement to linux1394-devel yesterday
which will allow me to send this missing integrity check to mainline
without other regressions...

So the 1st issue that kernels crash due to the self ID interrupt storm
should be solved soon, at the very least in firewire-{ohci,core}.

The 2nd issue that the drivers cannot break the controller out of the
interrupt storm is a tough one.  Right now I have no clear idea how to
approach that one.
-- 
Stefan Richter
-=====-==--= ---= =--=-
http://arcgraph.de/sr/



