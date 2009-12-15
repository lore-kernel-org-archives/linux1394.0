Message-ID: <4B27E211.1040407@s5r6.in-berlin.de>
Date: Tue, 15 Dec 2009 20:22:57 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [RFC PATCH firewire] Add support for buffer-fill and multichannel
	receive ISO modes
References: <20091211221829.GE15837@redhat.com>	<4B22E745.3010301@s5r6.in-berlin.de>	<20091214180514.GB25080@redhat.com>
	<4B26A676.6060500@s5r6.in-berlin.de> <4B274B4A.4040608@ladisch.de>
In-Reply-To: <4B274B4A.4040608@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>

Clemens Ladisch wrote:
> Stefan Richter wrote:
>> The only way that a multichannel listener would go against that is if it
>> is careless or malicious.  However, an environment in which there are
>> multiple independent users who do isochronous FireWire data acquisition
>> and who cannot trust each other is
>>   (a) purely hypothetical, without practical relevance,
>>   (b) prone to so many different issues --- for example, unfair
>>       bus resource acquisition --- that it doesn't make any sense
>>       at all to even think for a second that the kernel could
>>       effectively play cop here.
> 
> It's useful to protect against programming errors.

The kernel can't guess whether anybody filled in a channel number in
error or with malicious intent.

The kernel can really only do as it is told; who uses what channel needs
to be sorted out at the application layer.  The kernel only has to
regulate access to hardware resources, which just means that no more
than one single-channel IR DMA context should be created per channel in
order to avoid undefined behaviour.  (It takes care of that already.)

[...]
>> Zero-copy is impossible with a variety of stream formats anyway (IEC
>> 61883 related ones like MPEG2-TS and audio as far as I have seen).
> 
> It's possible for userspace programs that understand those formats
> (i.e., that act as drivers), like FFADO; and ALSA would be flexible
> enough to describe the PCM parts of AMDTP streams.
> 
>> On the other hand, if your stream format is simple enough to allow for
>> zero-copy handling in the first place (some IIDC formats presumably),
>> then this can be accomplished with any one of the three DMA modes.
>> 
>> In some corner cases, zero-copy is possible with dual-buffer but not
>> with either packet-per-buffer or buffer-fill.  However, only somebody
>> with full control over which controller hardware is going to be present
>> on the systems which will run his application could make use of that.
> 
> Using dual-buffer mode is an optimization that can be used when it's
> available.  I certainly plan to implement it as such in the audio
> kernel driver.

In what way does dual-buffer IR DMA make any sense for audio?

In general, each FireWire stream contains several sound or music
streams, hence the controller can't assemble the sound or music streams
for you anyway.

> However, in that case I'd need other features like scatter-gather
> support, and the ability to query the current buffer fill position even
> between interrupts (if I don't want to take an interrupt for every
> packet), so this looks like it requires a somewhat different API anyway.
> 
>>>>     However, multichannel should not be added to the ABI before we
>>>>     _know_ that it is going to be needed there.  Even if an audio
>>>>     kernel streaming component is being added and that brings
>>>>     multichannel, we should not add it automatically to the ABI.
> 
> Is there actually any application that might want to use multichannel?
> I don't think this is possible with audio; even if the driver wanted to
> use multiple devices at once, sending data would require one IT context
> per device.  (The biggest problem that I have with AMDTP is that it
> multiplexes PCM and MIDI data in the same iso channel.)

Pieter Palmers once mentioned that multichannel IR DMA could be useful
to avoid running into DMA context limits too early with repsectively
many devices.
-- 
Stefan Richter
-=====-==--= ==-- -====
http://arcgraph.de/sr/



