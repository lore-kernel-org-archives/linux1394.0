Message-ID: <4B26A676.6060500@s5r6.in-berlin.de>
Date: Mon, 14 Dec 2009 21:56:22 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [RFC PATCH firewire] Add support for buffer-fill and multichannel
	receive ISO modes
References: <20091211221829.GE15837@redhat.com>
	<4B22E745.3010301@s5r6.in-berlin.de>
	<20091214180514.GB25080@redhat.com>
In-Reply-To: <20091214180514.GB25080@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jay Fenlason wrote:
> On Sat, Dec 12, 2009 at 01:43:49AM +0100, Stefan Richter wrote:
>> Jay Fenlason wrote:
>>> Should we restrict MULTICHANNEL receive to root?  It can interfere
>>> with other receive contexts by stealing their packets.
>> No restriction necessary.  The clients figure out who wants to receive
>> which channel, and then they do so.
>>
>> (An isochronous reception mode that is available to root only would be
>> useless anyway.  Nobody wants root to perform FireWire data acquisition.)
> 
> The problem I'm imagining is a user using a channel, then another
> user enables multichannel and starts receiving that channel, which
> will cause the first user to suddenly not get their packets anymore.
> (The OHCI spec says that when a dedicated context and the multichannel
> context are both listening to the same channel, only the multichannel
> context gets the packets.)

How do clients decide to which channel to listen to?  There is always an
 agent somewhere which determines the channel, typically with assistance
by the IRM which keeps book of bus resource allocations.  This
effectively means that clients for unrelated applications will listen to
different streams.

The only way that a multichannel listener would go against that is if it
is careless or malicious.  However, an environment in which there are
multiple independent users who do isochronous FireWire data acquisition
and who cannot trust each other is
  (a) purely hypothetical, without practical relevance,
  (b) prone to so many different issues --- for example, unfair
      bus resource acquisition --- that it doesn't make any sense
      at all to even think for a second that the kernel could
      effectively play cop here.

> For that matter, we should ensure that CREATE_ISO_CONEXT fails if two
> transmit/receive contexts are created using the same channel.

This does already happen with current IR contexts.  /If/ we are going to
add multichannel IR to the ABI (and that might not happen), we could
make the channel mask of the multichannel IR context mutual exclusive
with the channel mask of all other IR contexts.

> Transmitting more than one packet on the same channel in the same
> cycle is against the spec,

We don't check for exclusivity of channels in IT contexts though.

> and OHCI says that having two receive
> contexts listening on the same channels causes undefined behavior.

Which is why there is struct fw_ohci.ir_context_channels in place.

[...]
>> Anyway.  I for one am more interested in keeping things down to the
>> actually required minimum.  Which means:
>>
>>   - RSN I am going to send a patch which removes dualbuffer.  This is in
>>     order to make the IR part of the ABI 100% predictable, and it
>>     reduces code size.  In addition (but that does your patch too), it
>>     removes a DMA mode from the default way of operation which
>>     dangerously little tested by hardware engineers.
>>
>>     If somebody needs dualbuffer back in the future, he can get the code
>>     back very easily by starting with a reverting patch, then make it an
>>     explicit option similar to your patch.
>>
>>   - We should probably never offer buffer-fill as an option on its own
>>     in the ABI.  At most, we should offer multichannel IR which
>>     necessarily needs to be buffer-fill.
> 
> buffer-fill has the advantage of being zero-copy all the way to
> userspace, which may be an important consideration for systems with
> memory bandwidth limitations.  Oh wait, that's almost all of them
> these days.  And I like the nice simple DMA program too.

Zero-copy is impossible with a variety of stream formats anyway (IEC
61883 related ones like MPEG2-TS and audio as far as I have seen).  On
the other hand, if your stream format is simple enough to allow for
zero-copy handling in the first place (some IIDC formats presumably),
then this can be accomplished with any one of the three DMA modes.

In some corner cases, zero-copy is possible with dual-buffer but not
with either packet-per-buffer or buffer-fill.  However, only somebody
with full control over which controller hardware is going to be present
on the systems which will run his application could make use of that.

Furthermore, memory bandwidth is of concern only if you acquire several
streams simultaneously, and by that I mean video streams, not audio
streams.  But again, buffer-fill does not buy you anything with relevant
stream formats:  Either packet-per-buffer is already sufficient for a
zero-copy implementation, or buffer-fill is quite likely as insufficient
as packet-per-buffer is.
-- 
Stefan Richter
-=====-==--= ==-- -===-
http://arcgraph.de/sr/



