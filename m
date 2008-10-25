Message-ID: <4902EEAD.4080905@s5r6.in-berlin.de>
Date: Sat, 25 Oct 2008 12:02:21 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: iso in juju
References: <1224264622.1465.45.camel@dcm.evryx.com>
	<48F8EACC.2060803@joow.be> <48FB09B6.2050807@s5r6.in-berlin.de>
	<27dd34e60810241428w3f4cf43aqabe329b6c1809bdc@mail.gmail.com>
	<4902DB72.7080501@s5r6.in-berlin.de>
	<20081025092938.GJ2784@ltw.loris.tv>
In-Reply-To: <20081025092938.GJ2784@ltw.loris.tv>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Adrian Knoth <adi@drcomp.erfurt.thur.de>
Cc: David Moore <dcm@mit.edu>, linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>, Pieter Palmers <pieterp@joow.be>

Adrian Knoth wrote:
> On Sat, Oct 25, 2008 at 10:40:18AM +0200, Stefan Richter wrote:
> 
>>> Even more interesting is a kernel module for IEC 61883 so that DV and
>> Sounds plausible.  There are some 61883 bits bound to go into the kernel 
>> anyway due to the FireDTV DVB driver, some of them generic.
>>
>> What could & should be the scope of such a driver?  (mini)DV and HDV 
>> camcorders and tape decks, analogue TV set top boxes, and TV sets?
> 
> What about IEC61883-6/AM824/AMDTP? Some soundcards use it (i.e. DICE
> devices, but Pieter surely has more details).
> 
> I wonder if a kernel-based amdtp audio streaming interface would have
> advantages regarding stability or latency.

An AMDTP-to-ALSA driver would be interesting for consumer audio devices 
such as Griffin FireWave (discontinued product) and LaCie FireWire 
Speakers (niche product).  I don't know how feasible such a driver would 
be for professional audio equipment.

AFAIU, AMDTP is plagued by the same problem as digital TV tuners:  There 
are lots of vendor specific opcodes which differ from device to device, 
aren't there?  For example, I seem to remember that the mentioned 
FireWave needs custom commands to be used in 5.1 mode.  Also, 
ffado.org's device database has several entries which are flagged as 
AMDTP but "unknown" or "unsupported" status.

> There used to be such a
> kernel module, but it has been removed years ago. Isn't it flexible
> enough?

This driver had its very own character device file ABI which was 
abandoned in favor of the generic raw1394 ABI.  Likewise, the new 
firewire stack should only provide a single generic IEEE 1394 related 
character device file interface.  A set of high-level protocol specific 
or stream format specific kernel-to-userspace ABIs would be hard to 
maintain and hard to get widely supported in userspace.

An alternative to the generic IEEE 1394 related ABI would only be the 
use of other already existing and well established kernel-to-userspace 
ABIs, such as ALSA, V4L2, DVB...
-- 
Stefan Richter
-=====-==--- =-=- ==--=
http://arcgraph.de/sr/



