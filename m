Message-ID: <3E9F93C9.1060005@keyww.com>
From: Travis Griggs <tgriggs@keyww.com>
MIME-Version: 1.0
Subject: Do I have an IRM problem?
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr 17 22:58:04 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 <linux1394-devel@lists.sourceforge.net>

I know really only vaguely what this IRM stuff means. I do know that I 
do isochronous communications a bit. And I have had good success in 
making multiple Linux CPUs, sometimes with multiple cards per, talking 
with each other on lots of channels. But lately, I've started 
integrating with some embedded 1394 devices and today I saw some weird 
things.

These embedded devices are FPGA programmed and use a datamover device to 
integrate with a 1394 chip. One of them acts as a receiver, while a full 
fledged P4 running linux spews data at it. I've done all kinds of 
simulations, using a 2nd full CPU to simulate the recieving end. It's 
been working fine. But I could not get the linux box to talk to this 
device. It would drain one buffer worth of DMA, and then halt at the 
second loop iterate. I've got the reset code in their wich responds to 
cables being hot swapped. As soon as I removed the cable, the linux box 
would begin to report that it was spewing data (basically it was a 
single node bus unto itself). Plug the device back in and it would stop. 
What was weirder, is that it didn't matter what channels I was trying to 
write on, even if it didn't match that of the supposed recieving side, 
it would just stop going through cycles. Then I plugged it into the 
simulated receiver and it would fire right up and succeed in sending. 
Went back and forth a couple of times. The embedded device has some 
led's that let me know if its seeing anything, and it wasn't.

Then, I tried something different, I plugged both reception nodes (real 
and linux simulation in), and then it kept going. Moreover, the led's 
started flickering showing the embedded card was now getting data. It 
was like it needed the simulator on the bus to "prime the pump." What 
was even weirder, was that I continued playing with (un)plugging 
connections, and somewhere in there, the linux emitter to embedded 
reciever, without the linux simulator on the bus, kept working. It was 
like the responsibility of keeping the bus cycles going had moved from 
the simulator to the sender. I know the sparkies (electronics hardware 
guys) doing the embedded board design, have said that their devices 
won't do any of the "higher level" bus management facilities, and that 
the linux box will have to assume those. But its kind of unclear to us 
just which parts of those higher level manager facilities we need to 
assure are in place. Does this sound like an IRM issue? Or something 
else? TIA.

Oh yeah, I'm using kernel 2.4.19 with a libraw version that was about 
102 I think.

-- 
Travis Griggs
Key Technology
One Man's Pink Plane is Another Man's Blue Plane




