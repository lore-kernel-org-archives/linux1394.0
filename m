Message-ID: <4B274B4A.4040608@ladisch.de>
Date: Tue, 15 Dec 2009 09:39:38 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [RFC PATCH firewire] Add support for buffer-fill and multichannel
	receive ISO modes
References: <20091211221829.GE15837@redhat.com>	<4B22E745.3010301@s5r6.in-berlin.de>	<20091214180514.GB25080@redhat.com>
	<4B26A676.6060500@s5r6.in-berlin.de>
In-Reply-To: <4B26A676.6060500@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>

Stefan Richter wrote:
> The only way that a multichannel listener would go against that is if it
> is careless or malicious.  However, an environment in which there are
> multiple independent users who do isochronous FireWire data acquisition
> and who cannot trust each other is
>   (a) purely hypothetical, without practical relevance,
>   (b) prone to so many different issues --- for example, unfair
>       bus resource acquisition --- that it doesn't make any sense
>       at all to even think for a second that the kernel could
>       effectively play cop here.

It's useful to protect against programming errors.

> Jay Fenlason wrote:
>> On Sat, Dec 12, 2009 at 01:43:49AM +0100, Stefan Richter wrote:
>>>   - We should probably never offer buffer-fill as an option on its own
>>>     in the ABI.  At most, we should offer multichannel IR which
>>>     necessarily needs to be buffer-fill.
>> 
>> buffer-fill has the advantage of being zero-copy all the way to
>> userspace, which may be an important consideration for systems with
>> memory bandwidth limitations.  Oh wait, that's almost all of them
>> these days.  And I like the nice simple DMA program too.
> 
> Zero-copy is impossible with a variety of stream formats anyway (IEC
> 61883 related ones like MPEG2-TS and audio as far as I have seen).

It's possible for userspace programs that understand those formats
(i.e., that act as drivers), like FFADO; and ALSA would be flexible
enough to describe the PCM parts of AMDTP streams.

> On the other hand, if your stream format is simple enough to allow for
> zero-copy handling in the first place (some IIDC formats presumably),
> then this can be accomplished with any one of the three DMA modes.
> 
> In some corner cases, zero-copy is possible with dual-buffer but not
> with either packet-per-buffer or buffer-fill.  However, only somebody
> with full control over which controller hardware is going to be present
> on the systems which will run his application could make use of that.

Using dual-buffer mode is an optimization that can be used when it's
available.  I certainly plan to implement it as such in the audio
kernel driver.

However, in that case I'd need other features like scatter-gather
support, and the ability to query the current buffer fill position even
between interrupts (if I don't want to take an interrupt for every
packet), so this looks like it requires a somewhat different API anyway.

>>>     However, multichannel should not be added to the ABI before we
>>>     _know_ that it is going to be needed there.  Even if an audio
>>>     kernel streaming component is being added and that brings
>>>     multichannel, we should not add it automatically to the ABI.

Is there actually any application that might want to use multichannel?
I don't think this is possible with audio; even if the driver wanted to
use multiple devices at once, sending data would require one IT context
per device.  (The biggest problem that I have with AMDTP is that it
multiplexes PCM and MIDI data in the same iso channel.)


Best regards,
Clemens



