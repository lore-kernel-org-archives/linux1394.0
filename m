Message-ID: <4A7C7749.9080209@s5r6.in-berlin.de>
Date: Fri, 07 Aug 2009 20:49:45 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Another broken OHCI 1.1 chip. Remove dual buffer code from
	firewire-ohci?
References: <4A7C34A6.3030306@s5r6.in-berlin.de>
	<1249656488.3886.36.camel@localhost.localdomain>
In-Reply-To: <1249656488.3886.36.camel@localhost.localdomain>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: dcm@acm.org
Cc: linux1394-devel@lists.sourceforge.net

David Moore wrote:
> On Fri, 2009-08-07 at 16:05 +0200, Stefan Richter wrote:
>> Anyhow.  We should find out whether there are real performance benefits 
>> of dual buffer mode (when it works).  Depending on the outcome, we 
>> should remove dual buffer IR from firewire-ohci.
> 
> IIRC, the purpose of dual buffer was never performance improvements.  It
> was helpful because it allowed you to strip header from payload without
> needing to know the size of packets in advance.

Right, I keep forgetting that.

> packet-per-buffer allows you to split the packets, but you need to know
> their exact size in advance in order for the resulting payloads to be
> put in contiguous memory.
> 
> buffer-fill allows contiguous memory without knowing the packet sizes,
> but does not allow splitting of headers.
> 
> That said, I know of no application that actually needs packet splitting
> and doesn't already know the packet sizes in advance.  IIDC cameras, for
> example, have fixed packet sizes.

I am not sure about the whole range of IEC 61883 based stream formats.
I was under the impression that DV and MPEG2-TS are fixed size though.
And the FFADO folks would rather use multi-channel IR (special case of 
buffer-fill), i.e. audio on juju will add a new DMA mode to 
firewire-ohci eventually.

IP over 1394 broadcast and multicast involves IR with variably sized 
packets.  (Hmm, I have to check back how Jay handled this.)

> I am in favor of making packet-per-buffer the default.  We can still
> provide dual-buffer as an explicit option from userspace that would be
> usable at your own risk.

Sounds OK, mostly.  But who would enable such an option, and how?  The 
user who needs this for his protocol would have to make sure that he has 
got one of those few controllers which implement that, _or_ we would 
have to implement IR for variably sized packets with header splitting in 
a general way --- i.e. with buffer-fill plus memcopy or however, falling 
up to dual-buffer if a believed good controller is present --- but then 
the need for a user-visible or application-visible option to enable 
dual-buffer wouldn't be so useful anymore.
-- 
Stefan Richter
-=====-==--= =--- --===
http://arcgraph.de/sr/



