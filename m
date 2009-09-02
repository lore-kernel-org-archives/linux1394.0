Subject: Re: Another broken OHCI 1.1 chip. Remove dual buffer code from 
	firewire-ohci?
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <4A9E7629.60007@s5r6.in-berlin.de>
References: <4A7C34A6.3030306@s5r6.in-berlin.de>
	<1249656488.3886.36.camel@localhost.localdomain>
	<4A7C7749.9080209@s5r6.in-berlin.de>
	<27dd34e60908101608n46156f3eg62b4b5e360a2e79@mail.gmail.com>
	<4A9E7629.60007@s5r6.in-berlin.de>
Date: Wed, 02 Sep 2009 07:49:57 -0700
Message-Id: <1251902998.3383.15.camel@localhost.localdomain>
Mime-Version: 1.0
Reply-To: dcm@acm.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

On Wed, 2009-09-02 at 15:42 +0200, Stefan Richter wrote:
> Dan Dennedy wrote on 2009-08-10:
> > IEC 61883 streams are variable size. They tend to waver between 2
> > sizes due to the empty packets (which still have CIP header), but not
> > necessarily.
> 
> At this point I'm (still) in the dark how the firewire-cdev interface 
> presents streams with interleaved smaller-sized packets to userspace. It 
> all seems to work magically although it shouldn't.  (OK, FFADO audio 
> capture didn't work at all the last time somebody tried it.  I don't 
> remember on which controllers it was tested.)  Maybe we don't hear from 
> people who tried it and failed, and the few people who use it 
> successfully with camcorders and set-top boxes never get any empty 
> packets from their video sources by sheer luck.

libraw1394 works identically between both dual-buffer and
packet-per-buffer kernels because of some clever tricks:

- It queues each receive buffer with a header_length of 4 bytes.  This
means that only one packet will fit in each buffer before moving on to
the next with dual-buffer (because the header fills up).  Dual-buffer
behaves much like packet-per-buffer in this specific case.

- It queues each receive buffer with a payload length equal to a power
of two.  This means that a packet never crosses a page boundary, which
if it did, would require two dual-buffer descriptors and enable two
packets to "sneak into" the space allocated for one in certain
pathological conditions of dual-buffer support.

But you're right that in the general case, it is _very difficult_ for a
general userspace application using firewire-cdev to guarantee identical
behavior under both dual-buffer and packet-per-buffer conditions.  Last
summer I attempted some fix-up code in the kernel to make them behave
the same, but that effort was ultimately unsuccessful because
dual-buffer and packet-per-buffer behave so differently.

-David 




