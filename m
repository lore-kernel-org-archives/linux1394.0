Message-ID: <4B289EF7.7020202@ladisch.de>
Date: Wed, 16 Dec 2009 09:48:55 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [RFC PATCH firewire] Add support for buffer-fill and multichannel
	receive ISO modes
References: <20091211221829.GE15837@redhat.com>	<4B22E745.3010301@s5r6.in-berlin.de>	<20091214180514.GB25080@redhat.com>
	<4B26A676.6060500@s5r6.in-berlin.de> <4B274B4A.4040608@ladisch.de>
	<4B27E211.1040407@s5r6.in-berlin.de>
In-Reply-To: <4B27E211.1040407@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>

Stefan Richter wrote:
> Clemens Ladisch wrote:
>> Stefan Richter wrote:
>>> The only way that a multichannel listener would go against that is if it
>>> is careless or malicious.  However, an environment in which there are
>>> multiple independent users who do isochronous FireWire data acquisition
>>> and who cannot trust each other is
>>>   (a) purely hypothetical, without practical relevance,
>>>   (b) prone to so many different issues --- for example, unfair
>>>       bus resource acquisition --- that it doesn't make any sense
>>>       at all to even think for a second that the kernel could
>>>       effectively play cop here.
>> 
>> It's useful to protect against programming errors.
> 
> The kernel can't guess whether anybody filled in a channel number in
> error or with malicious intent.

I thought about the normal case where the application would be
responsible for allocating the channel at the IRM and where the kernel
could check that it did, but there are indeed other cases.

[...]
>> Using dual-buffer mode is an optimization that can be used when it's
>> available.  I certainly plan to implement it as such in the audio
>> kernel driver.
> 
> In what way does dual-buffer IR DMA make any sense for audio?
> 
> In general, each FireWire stream contains several sound or music
> streams, hence the controller can't assemble the sound or music streams
> for you anyway.

As for PCM samples, having multiple channels in one stream is the norm,
and ICE1712-based devices already do this even for all their analog,
digital, and monitoring channels.  In fact, for applications like Jack
it is easier to have all channels in one device than having to collect
them together from multiple streams.

This optimization is not possible for MIDI streams, so the kernel driver
would have to access the buffer while some MIDI port is open.


Best regards,
Clemens



