Message-ID: <4AA2AB03.10608@s5r6.in-berlin.de>
Date: Sat, 05 Sep 2009 20:16:35 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: libraw1394 and kernel API/ABI
References: <1249656488.3886.36.camel@localhost.localdomain>	<4A7C7749.9080209@s5r6.in-berlin.de>	<27dd34e60908101608n46156f3eg62b4b5e360a2e79@mail.gmail.com>	<4A9E7629.60007@s5r6.in-berlin.de>	<1251902998.3383.15.camel@localhost.localdomain>	<4A9FF6D6.6000706@s5r6.in-berlin.de>	<20090905125304.29552.qmail@stuge.se>	<tkrat.02a6faaa74790deb@s5r6.in-berlin.de>	<20090905135518.8676.qmail@stuge.se>	<4AA27972.5010905@s5r6.in-berlin.de>
	<20090905163252.4085.qmail@stuge.se>
In-Reply-To: <20090905163252.4085.qmail@stuge.se>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Peter Stuge wrote:
> Stefan Richter wrote:
>> I think I wanted to say that the raw1394 kernel ABI was (probably) 
>> designed with the intention to hide it behind the library, while
>> the firewire-cdev ABI was not geared towards any specific library
>> from the outset.
> 
> That's good - I know little about firewire-cdev and even less about
> raw1394. I've only done some testing with libraw1394 but I certainly
> don't have a strong preference to keep using it if there's a kernel
> interface which is as easy, easier, or more powerful yet still not
> much more difficult to use.
> 
> 
>> The difficulties with the isochronous part of the firewire-cdev ABI
>> were to a large degree caused by mine and Kristian's unawareness of
>> the fact that dual buffer IR DMA is not available on about half of
>> all hardware, and buggy on some of the hardware which offers it.
> 
> I think this is a very valuable experience.

I agree.  Alas it cost time and user frustration.

> It would further help me
> personally to have a means of determining this capability at run
> time.
> 
> 
>>> My use of 1394 is for video transport.
>> I'd personally encourage new development to be based on
>> firewire-cdev rather than libraw1394, because of the mentioned
>> deficiencies of libraw1394 v1...v2's API.
> 
> Cool! I'll look into that, then. I still go in the aspiring developer
> category I think..
> 
> 
>> boring boiler plate code,
> 
> So is there currently an example of how to use firewire-cdev?
> (Ouch, that name is so long..)

"Juju (ABI)" perhaps?  (Opposed to Juju (the drivers).)

Besides the libraw1394 and libdc1394 juju backends, there are some 
possibly outdated tools at 
http://cgit.freedesktop.org/~krh/juju/tree/test.  David, Jay, and I 
occasionally hacked up throw-away unpublished client code when we tested 
ABI extensions.

>> So, are you using IT or IR or both?
> 
> I want to use IR first and foremost. IT is interesting too, but not
> immediately important.
> 
> 
>> If IR, are you dealing with a stream format with variable packet
>> size?
> 
> How to find out? I ideally want to handle any arbitrary DV camera
> that is attached, be id SD or HD, PAL or NTSC. :)

As Dan noted recently, DV and HDV (MPEG2-TS) are variably sized.  Normal 
packets are of a constant size actually, but there may be short packets 
thrown in occasionally which carry a CIP header but no video payload. 
This is IEC 61883's way to map from the video's bitrate to IEEE 1394's 
8kHz isochronous cycle.  Have a look at page 3 of 
http://grouper.ieee.org/groups/802/3/re_study/public/200505/teener_1_0505.pdf 


>> If yes, how would you like to have a choice between dual-buffer
>> (where it works) and a necessarily CPU intensive fallback (where
>> dual-buffer doesn't work) be presented to userspace?  (Should the
>> fallback be implemented in userspace or in kernelspace?)
> 
> In my case I'm creating an appliance, so I could pick hardware with
> the best performance for my task. Everyone loves easy interfaces, and
> having the fallback live in kernelspace is convenient. It might also
> make more sense from a performance perspective, because the kernel
> has much higher timer resolution?

A kernelspace fallback would of course simplify the interface.  I'm not 
sure whether there are performance/ latency benefits of having it in the 
kernel; perhaps it could allow operating with smaller buffers, I'm not sure.

>> Would application programmers want a choice to use
>> packet-per-buffer even on hardware on which dual-buffer is
>> available?
> 
> I want video data quickly, so maybe I would opt for
> packet-per-buffer even if it would waste some memory?

AFAICS, the choice of packet-per-buffer would more be about a certain 
expectation on buffer layout, i.e. if the client simply wants it as an 
array of packets.

If the client needs to reassemble "source packets" by simply putting 
1394 packet payloads continuously together (like the controller would do 
it in dual-buffer DMA mode without CPU assistance), then a choice 
between packet-per-buffer as we have it now and a CPU intensive 
dual-buffer lookalike wouldn't buy the client anything performance-wise, 
I presume.  In that case it would just go with dual-buffer lookalike for 
simplicity, or true dual-buffer when available.

>> (Input from other active or former or aspiring application
>> developers to this subject would be very appreciated as well of
>> course.)
> 
> I'm not sure where they are, if there are any. I have looked around a
> bit to find others doing things similar to mine, but found nothing
> which still seems active..

Another thought about IEC 61883 based video reception:  As Dan noted 
quite a while ago, instead of tweaks to <linux/firewire-cdev.h> related 
kernelspace and userspace, a kernel module which presents a V4L2 
interface might be the more useful way to go.

Connection management and device control is better off in userspace 
though if more than rudimentary connection management is required.

Also, there is CUSE now:  Character device file drivers implemented in 
userspace.  I wonder if it is possible to build a V4L2 loopback driver 
with that, similar to the out-of-tree and AFAIK unmaintained vloopback 
facility.  Apparently only mmap() doesn't work with CUSE driver 
character device files yet; might that be a showstopper for a V4L2 
interface?
http://lwn.net/Articles/308445/ (overview)
http://userweb.kernel.org/~tj/ossp/ (OSS to ALSA loopback driver in 
userspace, using CUSE)
The mmap issue aside, this would of course not exactly be the first 
choice for a FireWire video interface on a resource constrained appliance.
-- 
Stefan Richter
-=====-==--= =--= --=-=
http://arcgraph.de/sr/



