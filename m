Message-ID: <42714578.2010804@joow.be>
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: memory mapped I/O / DMA for ISO streams
References: <42653884.8000706@joow.be> <1113942113.5016.86.camel@kino.dennedy.org>
In-Reply-To: <1113942113.5016.86.camel@kino.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr 28 13:21:53 2005
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Dan Dennedy wrote:

> <...>

>>I've been thinking about this sync problem for some weeks now, but I 
>>don't see a solution with the current API. How do I control the output rate?
>>    
>>
>
>The output rate is controlled by the iso data rate (S100, S200, or
>S400), the packet size, and empty packets. This is all encapsulated with
>libiec61883. 
>  
>
I assume that this is true for the packet rate, but the problem is that 
I need to control the 'frame rate' (one frame = 1 audio sample for each 
channel).
This frame rate is controlled by the 'sync master' device in the system 
(which is not the computer). This 'sync master' doesn't have to be the 
ISO cycle master or so. It just generates the clock that is used to 
sample the audio signal. All 'slave' devices get sync to this clock and 
use it for their data converters. This 'audio clock' doesn't have to be 
related to the firewire clock. This is e.g. the case when the input 
signal to the audio device is a SPDIF stream, which already includes a 
clock and therefore imposes an 'audio clock' to the system. (If not one 
should convert the sample rate between the SPDIF signal clock and the 
system audio clock, which isn't always possible. e.g. you don't know how 
to resample an AC3 pass-through stream).

OK, so basically I have two clocks in this system: the 'audio clock' 
that determines the frame rate, and the 'firewire clock' that determines 
the packet rate. The way to adapt the frame rate to the packet rate is 
using a variable amount of frames per packet.

So now for my problem:
My device expects as many frames back as it sent (playback 
framerate=capture framerate). What I would like to do is:
while(1) {
- read X frames from the device (possibly blocking, or poll()-ing, 
doesn't matter)
- process these X frames
- write X frames back to the device
}
This is basically how jackd works.

On the receive end I solve this by calling raw_loop_iterate() untill 
enough frames are present. The receive callback handler puts the 
received frames into a ringbuffer and increments a frame counter. This 
frame counter is checked after every poll() to see if enough frames (say 
X frames) are received.
Once X frames are received I want to write the same amount of frames 
back to the device. Suppose I have a buffer containing X processed 
frames to be written back.
I have no way to send exactly X frames using libiec61883.
I could use the same approach as I use to receive: call raw_loop_iterate 
and read out the buffer in the callback routing.
The problem is that the playback frame rate is fixed in libiec61883, 
which results in the transmit callback requesting a certain amount of 
frames at once (e.g. 5 or 6). So if the buffer happens not to have 
enough frames available a problem occurs.

Basically the problem comes down to this:
The framerate of the incoming stream is determined by the audio device, 
the frame rate of the outgoing stream is determined by the PC. I have no 
way to sync the outgoing stream to the incoming stream. Or do I?

Some side notes:
- It would be nice to have a non-callback based way to read/write. My 
problem is much easier to solve if I could just wait until enough 
frames/packets are available, read them all at once, and write the 
outgoing packets all at once. (but I already told you I guess).
- the irq_interrupt parameter doesn't do what it is supposed to do (to 
my understanding). If I specify a value of e.g. 50, the poll() still 
returns after 15 packets or so. It just doesn't make sense to me.

Greets,

Pieter





