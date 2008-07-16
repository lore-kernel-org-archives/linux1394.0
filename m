Message-ID: <487DACB8.9040408@joow.be>
Date: Wed, 16 Jul 2008 10:09:28 +0200
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: Iso header timestamp
References: <1215920480.17963.35.camel@pisces.mit.edu>	<4879E537.5070807@s5r6.in-berlin.de>	<1215966984.17963.55.camel@pisces.mit.edu>	<487A50C9.8060907@s5r6.in-berlin.de>	<1215984773.7646.3.camel@pisces.mit.edu>	<487B20A4.10509@joow.be>	<487B919D.2010008@s5r6.in-berlin.de>
	<487C696C.5030909@joow.be> <487CCCAC.6090506@s5r6.in-berlin.de>
In-Reply-To: <487CCCAC.6090506@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: David Moore <dcm@MIT.EDU>, linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Pieter Palmers wrote:
>> Stefan Richter wrote:
>>> "Motherboard implementations" (whatever that is) are not required to 
>>> implement it.  And if it is implemented, it can only be globally enabled 
>>> or disabled during driver initialization.  It cannot for example be 
>>> selectively set for a specific isochronous or asynchronous DMA context 
>>> alone.
>> I don't see this as a problem. A potential implementation would check 
>> whether it is available and use it, or not use it when not available.
> 
> Let me expand on the caveats:
> 
> You have to set the flag when you initialize the controller.  If a
> protocol driver (userspace or kernelspace driver, doesn't matter) wants
> to change the flag, then the driver stack needs to ask the OHCI driver
> to shut the chip down and reinitialize it.  I.e. the FireWire bus has to
> be switched off and on again.  Or you implement it as a read-only module
> parameter of firewire-ohci, but then it's not straight-forward for an
> application program to request activation of that feature.  Both ways to
> do it are not impossible, but quite awkward.
I'm not proposing to do it on a per protocol basis, but just for 
everyone. Instead of defining that the data is in big endian format, we 
define the data to be in host endian format. The low level OHCI driver 
takes care of this, either by enabling the flag when supported, or by 
doing the byteswap in software if that's not possible.

> 
> Furthermore, if protocol driver A (userspace or kernelspace) decided
> that the flag should be 1 instead of 0, then all other drivers including
> the core driver have to live with it and adapt their own behavior to it.
> This means we would have conditional code everywhere were payloads are
> touched.  Also not impossible, but... very awkward.  Needless to say,
> whenever the flag is 1, it's a performance killer for SBP-2 and for IP
> over 1394.
I don't see why it should be a performance killer... but then again I 
don't know SBP-2 nor IP-over-1394. I would assume that they also have to 
byte-swap their payload, so I don't really see the performance hit.

> 
> We would also need to conditionally byteswap all data for application
> clients which are unaware of the byteswap flag.  Not impossible to do
> either but a performance drain again.
I'm really talking about switching the complete semantics to 
host-endianness. Most likely you don't want to do that (anymore), but 
IMHO that's a shame. Thinks like byte order should not be a concern of 
userspace applications. The amount of boilerplate code present at the 
moment to make everything work on big- and little endian machines is 
unnecessary. And why?

> 
>> The only thing I propose is that we keep the option open. It has the 
>> potential of saving quite some cycles (esp. in embedded systems).
> 
> Well, OK, this feature may make a lot of sense in embedded systems which
> run only a single FireWire application-level protocol driver (no SBP-2,
> no IP over 1394, no video grabber which is unaware of the feature or
> can't sensibly use this feature for whatever reason).

If you put it this way, it's even more important that this stuff should 
be considered now. The number of applications using the new firewire 
stack directly is rather limited, so there might still be a chance to 
change some semantics.

Greets,

Pieter



