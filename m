Message-ID: <3E8B8B34.7080004@keyww.com>
From: Travis Griggs <tgriggs@keyww.com>
MIME-Version: 1.0
Subject: Re: affect of plugging/unplugging running isoc apps
References: <3E8B125E.2010408@keyww.com> <20030402133126.A13127@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr  2 17:19:25 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 <linux1394-devel@lists.sourceforge.net>

Dan Maas wrote:
> * Travis Griggs (tgriggs@keyww.com) wrote:
>  > I *believe* I have observed that with an app that is generating isoc
>  > data, when the cable was unpulled, though the app _acted_ like it could
>  > start and stop and still send data, it was not being received. And
>  > remained in that state, until i unloaded/reloaded the 1394 modules.
> 
> The best thing to do in this case is to stop and restart the iso
> transmission. You can detect bus resets by registering a bus reset
> handler with libraw1394.
> 
> Although Mark's comments are all correct, there is a more basic issue
> with the OHCI chipset: it freezes all iso DMA contexts after a bus
> reset. So you must manually stop and start all transmissions and
> receptions, otherwise everything will remain frozen after the bus
> reset.
> 
> Let me know if stopping and starting doesn't work for you. As a
> fallback you can always completely shut down and reinitialize the iso
> contexts, which will always work, but I don't think such drastic
> measures are necessary. Simply stopping and re-starting should do it.

Thank you (and Mark too).

Using this info, I was able to build a modified version of 
howdysend/howdyget, which properly resumes when the cable is pulled for 
a while and then is plugged back in. This was all in one machine between 
two cards. After I send this, I'll do a sanity check between two 
different machines. And then try to figure out why our primitive all in 
FPGA 1394 device doesn't seem as well behaved when I hotplug.

Making the changes led to a number of questions though. :)

1) raw1394_set_bus_reset_handler(handle, myResetHandler) is of the "old 
school" api. The kind where you set it and it returns the old handler, 
rather than returning any sort of error condition, like the 
iso_xmit_init does. Would be eventually preferrable to have all of the 
handler setting functions behave similiarily (preferrably along the 
rawiso api lines)?

2) As near as I can tell from reading the libraw source, there is an 
initial handler which makes the sole call:

raw1394_update_generation(handle, generation);

If I do my own handler, do I need to include this line? I only have a 
vague notion of what the generation does; I'll go read the book after I 
run my 2 machine test. It didn't seem to matter in my tests, but it is 
an open question for me.

3)  there is a raw1394_busreset_notify(handle, notify_off_on) api. I did 
not seem to need to call it? When would I. What's it for? Does it 
default to on? Or is it an attribute of the card? Ahh... setting it to 
OPF, makes it so my set handler does not get called. So, I guess the 
question is... is it defaulted on, or should I always force it ON 
regardless?

4) Dan, you mentioned that the send AND receive contexts freeze up on 
bus reset. I'm only seeing the transmission ones affected. At least I 
think. I've only had to add a reset handler to howdysend for hotplugs to 
properly resume transmission. We'll see what happens in the 2 CPU scenario.

5) Finally, my handler is calling the iso_shutdown, and then xmit_int 
and xmit_start. I haven't tried doing just a stop and a start. I'll try 
that in a second. My real point, is that I'm only vaguely recalling that 
the shutdown is the parallel for the init... Is there any way we could 
begin to put some documentation together for the raw1394 apis. They've 
remained pretty stable for a while now. I'd be happy to try and even 
write some of the documentation; may problem is in not knowing where to 
start. A free format wiki would be the coolest. I've never written a man 
page before, but am willing to do a poor but first stab at them, if 
someone points me to how.

-- 
Travis Griggs
Key Technology
One Man's Pink Plane is Another Man's Blue Plane




