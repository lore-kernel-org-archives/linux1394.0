Message-ID: <47BD6AAB.80303@s5r6.in-berlin.de>
Date: Thu, 21 Feb 2008 13:12:27 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Image interleave with juju stack and 2 cameras
References: <47BB0F99.3080101@control.lth.se>	<1203446333.28871.8.camel@aries.csail.mit.edu>	<47BC48A1.2010105@control.lth.se>	<47BC51C9.6000102@control.lth.se>	<1203524791.21593.31.camel@pisces.mit.edu>	<47BC5753.9000306@control.lth.se>	<1203528165.21593.47.camel@pisces.mit.edu>	<47BC6E15.9000001@control.lth.se>	<1203532268.8650.7.camel@aries.csail.mit.edu>	<47BC79EE.50907@s5r6.in-berlin.de>	<47BD33B9.2000502@control.lth.se>	<47BD3B19.6090002@ipms.fraunhofer.de>
	<47BD3F6F.5080401@control.lth.se>
In-Reply-To: <47BD3F6F.5080401@control.lth.se>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Anders Blomdell <anders.blomdell@control.lth.se>
Cc: linux 1394 development list <linux1394-devel@lists.sourceforge.net>, Michael Scholles <scholles@ipms.fraunhofer.de>

Anders Blomdell wrote:
> Michael Scholles wrote:
>> on 21.2.2008 09:18 Anders Blomdell wrote:
>>> Does this mean:
>>>   1. There are (possibly different) specifications that IEEE 1394 devices
>>>      adhere to.
>>>   2. Each system may implement and enforce their own policies.
>>>
>> IEEE1394 by itself only provides all means to transport data between two nodes 
>> on the bus (and some more information). Device specific definitions are part 
>> of individual specs,
[...]
>> Answer to question 2: not every system, but every device type.
> Which was what I feared (and tried to express in possibilty 1, it was not meant
> as 2 questions, but more like the 2 possibilities I could think of).

Right, but the device types and therefore issues like responsibility for
channel allocation are defined by the mentioned protocol specs, IOW
device type specs, or in IEEE 1212 lingua: unit architecture specs.

>>>   "If re-allocation fails, the streaming must be stopped immediately."
>>>
>>>   How does one know which device is responsible for streaming on that channel,
>>>   and can streaming on any IEEE 1394 device be stopped in a generic way?
>> 
>> There is no generally accessible list that makes a correlation  between 
>> channel numbers and node IDs. The IRM has only the list of all occupied 
>> channels. So it's up to every node to follow that rule. In case of IIDC it's 
>> even a bit more tricky, because the host makes the allocation and sends 
>> information regarding channel number and success of the arbitration to the 
>> camera. After a bus reset, the camera immediately re-starts isoch. 
>> transmission (which is not completely in the sense of IEEE1394), but that's 
>> based on the assumption that re-allocation will succeed, because re-allocation 
>> has precedence over new allocations.
> This implies that the kernel module either assumes thar re-allocations always
> succeed, or that we do the allocations via some pluggable architecture that
> knows how to stop isochronous transmission in case reallocation fails, perhaps
> some userland process like the 5.x autofs.

No, the kernel drivers only provide basic mechanisms which play a part
in the overall implementation of isochronous resource management.  They
don't assume anything.

Since we want highlevel driver functionality reside in userspace (think
of libdc1394 as building blocks for userspace IIDC drivers), an IIDC
aware module for stopping the stream in case of a re-allocation failure
event would most naturally live in libdc1394, and the thread context to
run this module would have to be by the application program or maybe by
an extra process.  The latter would require explicit support by the
kernel ABI though because the respective notification would have to go
to a process other than the process which allocated the resource.  And
that process needs to have a registry of (streamer, protocol type,
channel, bandwidth allocation units).  Depending on the protocol type he
may even have to know the streamer's state.  And your application had to
give up control and possibly even knowledge of the streamer's state.

So, it is all much easier if
  - either the program which controls the streamer also performs
    stopping of the streamer after a re-allocation failure event,
  - or the program irregularly ignores such failures and tries to
    proceed, which may end in over-usage of the bus and thus iso I/O
    ceasing to function.  A generic shutdown and normal restart
    (in the program, or outside by stopping and starting the program)
    will AFAICS be sufficient to recover from that situation.
-- 
Stefan Richter
-=====-==--- --=- =-=-=
http://arcgraph.de/sr/



