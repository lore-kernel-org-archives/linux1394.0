Message-ID: <47447333.1010802@joow.be>
Date: Wed, 21 Nov 2007 19:04:35 +0100
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: [PATCH] OHCI 1.0 Isochronous Receive support (juju stack)
References: <473B8193.4020503@redhat.com>
	<4743400D.2060508@s5r6.in-berlin.de>	<47434DDD.3050807@redhat.com>
	<4743D47A.5030603@s5r6.in-berlin.de>
	<59ad55d30711210849o255b1306y58afa2a27f86de0e@mail.gmail.com>
In-Reply-To: <59ad55d30711210849o255b1306y58afa2a27f86de0e@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

Kristian Høgsberg wrote:
> On Nov 21, 2007 1:47 AM, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
>> Jarod Wilson wrote:
>>> I'd have to try some captures with the ieee1394 stack while watching top
>>> to tell if the CPU load was considerably higher or not. My xeon box is
>>> somewhere in low single-digit cpu % usage and my EPIA M10k (1GHz via c3)
>>> is less than 30% utilized during capture, which seems reasonable enough
>>> at first glance.
>> Yes, looks OK, although I too have no comparison with the old stack
>> (yet).  Then the packet drops and artifacts remain as target for
>> optimizations (or if necessary ABI extensions or changes).
> 
> We've been discussing two changes to the ioctl interface: 1) have
> userspace specify the max packet size to expect and 2) return cycle
> time for each packet.  The first change is to allow a better software
> fallback implementation and it turns out to be a complicated affair
> due to the way dual-buffer descriptors work.  But in short, the juju
> API lets userspace specify a number of bytes for receiving headers and
> a number of bytes for receiving payload.  If we have to break this
> down into a number of packet-per-buffer descriptors, we need to know
> how much payload to allocate per descriptor.  The second change is to
> better support the audio use case that we discussed a while back, and
> I think it's pretty straight forward.
> 
> We can do this in two ways: either add a new iso_receive ioctl that
> takes the payload size and returns the iso cycle timestamps, or we can
> just change the existing ioctl.  I think it makes more sense to just
> add a new ioctl, even though it's probably just fedora that uses the
> new stack at this point.

I haven't looked at the juju API yet, but I guess it's now I have to ask...

Does Juju have an API that allows me to specify a set of buffers to copy 
the packets in? i.e. one buffer into which all headers are put, and one 
where the payload is put as one big uninterrupted 'stream'?

That's what would be optimal for my application.

Greets,

Pieter



