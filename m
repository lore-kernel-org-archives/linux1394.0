Mime-Version: 1.0 (Apple Message framework v622)
In-Reply-To: <1119291019.4917.27.camel@kino.dennedy.org>
References: <f3cb67fb75f7331c3fe340244a181032@key.net> <1119291019.4917.27.camel@kino.dennedy.org>
Message-Id: <732b4ec720bf43261be6f4e530e0dc3c@key.net>
From: Travis Griggs <tgriggs@key.net>
Subject: Re: xmit isoch hangs
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jun 20 14:23:46 2005
Content-Type: text/plain;
	charset="US-ASCII";
	format="flowed"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Jun 20, 2005, at 11:10, Dan Dennedy wrote:

> On Fri, 2005-06-17 at 11:12 -0700, Travis Griggs wrote:
>> I've been doing a bunch of testing with the latest 2.6.11.12 and most
>> recent versions of both the driver and libraw. What I'm seeing is that
>> from time to time, xmit over isoch hangs. Usually, a poll() call with 
>> a
>> timeout catches the case where it's going to hang. It just times out. 
>> A
>> variety of bandaids such as reseting the bus, or a sequence of
>> stop/shutdown/init/start will often get it restarted. To make it worse
>> though, I just had a case this morning where the poll passed, but then
>> it hung/blocked indefinitely on the iterate. It's pretty frustrating,
>> because sometimes it may take as long as 6 or 8 hours of heavy duty
>> xmission before it stalls. The receive is known to be able to go days
>> on end without problems. I'm curious what this might indicate to any 
>> of
>> those more in the know about the guts of the driver.
>
> I am thinking DMA may be going into an inactive state when the rawiso
> ring buffer is full. ohci1394 only awakes DMA when it enqueues the next
> buffer, but it does not enqueue additional buffers when its queue is
> full. Give me some to try to reproduce or to think of what to suggest.

Thanks for the response Dan.

I've been looking at some output from the Firewire Inspector (these are 
really nifty devices). Our system has some interesting devices on the 
firewire bus (besides the Linux box where I'm seeing the problems with 
stalled xmission). The devices that product data (xmit it) are able to 
do something really interesting, something I can't do with the Linux 
driver when _it's_ xmitting, and it's got me wondering how legal it is 
what they do and whether it's actually what is causing the Linux xmit 
to go south. A sample data stream might look something like:

Cycle Header
Iso400 tag: 0 len: 24 channel: 40 (produced by the Linux box)
Cycle Header
Iso400 tag: 2 len: 0 channel: 40 (produced by the Linux box)
Cycle Header
Iso400 tag: 0 len: 24 channel: 40 (produced by the Linux box)
Cycle Header
Iso400 tag: 2 len: 0 channel: 40 (produced by the Linux box)
Cycle Header
Iso400 tag: 0 len: 24 channel: 40 (produced by the Linux box)
Iso400 tag: 0 len: 256 channel: 0 (produced by Device, read by Linux 
box)
Iso400 tag: 0 len: 0 channel: 16 (produced by Device, read by Linux box)
Cycle Header
Iso400 tag: 2 len: 0 channel: 40 (produced by the Linux box)
Cycle Header
Iso400 tag: 0 len: 24 channel: 40 (produced by the Linux box)
Cycle Header
Iso400 tag: 2 len: 0 channel: 40 (produced by the Linux box)
Cycle Header
Iso400 tag: 0 len: 24 channel: 40 (produced by the Linux box)
Iso400 tag: 0 len: 256 channel: 0 (produced by Device, read by Linux 
box)
Iso400 tag: 0 len: 0 channel: 16 (produced by Device, read by Linux box)
Iso400 tag: 0 len: 256 channel: 1 (produced by Device, read by Linux 
box)
Iso400 tag: 0 len: 0 channel: 16 (produced by Device, read by Linux box)

So, the interesting thing about this stream.... my xmit stream from the 
Linux box is only interested in a 4kHz data rate, so we play games with 
the length and tag every other cycle to acheive this, but it STILL 
produces a packet of some sort each cycle.

But these other devices, they produced them intermittently (I can't 
even really simulate this with the driver as is). Is that really legal? 
The other question is something in the last set of packets there. The 
whole sending packets of 0 length on channel 16 is an "interesting" 
aspect of these devices. Sometimes, it's possible that we get multiple 
0 length packets on channel 16, all from different devices. Is that 
legal? Or would it maybe violate some sort of state machine in the 
driver?

We're running tests right now, changing these two aspects to see if it 
makes any difference.

--
Travis Griggs
Objologist
My Other Machine runs OSX. But then... so does this one.


-----------------------------------------
DISCLAIMER: This email is bound by the terms and conditions described
at
http://www.key.net/disclaimer.htm




