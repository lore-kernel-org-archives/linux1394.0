Message-ID: <4390B13C.7080504@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] ieee1394: resume remote ports when starting a host
References: <43887CB2.2030305@s5r6.in-berlin.de> <43906957.4090408@yahoo.com>
In-Reply-To: <43906957.4090408@yahoo.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Dec  2 12:43:06 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Will Dormann <wdormann@yahoo.com>
Cc: linux1394-devel@lists.sourceforge.net

Will Dormann wrote:
> Unfortunately, I haven't had the chance to test your patch yet.  If you
> are still interested, I may be able to get to it this weekend.

Take your time. But please test it eventually since I have no hardware 
to reproduce this myself.

> I have noticed one strange thing, though.   Aside from going into
> suspend when the computer is turned off or restarted (which happens
> every time), the firewire seems to go into suspend mode at other
> seemingly random times, too.   I haven't been able to correlate this
> suspend with any cause, though.   Sometimes it will go a few days,
> sometimes it will happen once a day.

A while ago there was also a report about a FireWire disk enclosure 
which frequently suspended itself but also came back itself. My 
hypothesis is it was because of bias level of the host adapter being 
near tolerance limits and/or because of EMI on the FireWire bus.

> Here are relevant log entries:
> 
> Dec  1 22:30:10 [kernel] saa7115: decoder enable output
> 
> Dec  1 22:56:50 [kernel] ieee1394: Node suspended: ID:BUS[0-02:1023]
> GUID[000f9ffffe0c4af1]
> Dec  1 23:00:10 [kernel] saa7115: decoder set picture bright=127
> contrast=63 saturation=63 hue=0
> 
> 
> Nov 30 02:30:08 [kernel] saa7115: decoder enable output
> 
> Nov 30 19:54:26 [kernel] ieee1394: Node suspended: ID:BUS[0-02:1023]
> GUID[000f9ffffe0c4af1]
> Nov 30 21:58:11 [kernel] saa7115: decoder set picture bright=127
> contrast=63 saturation=63 hue=0

So these events come out of the blue...

> I don't suppose your patch would address this problem, would it?

No. The patch is meant to wake up devices only once right after the host 
adapter driver started up.

What you need is probably to send the resume packet unconditionally 
after every bus reset. I deliberately did not implement it, else the 
functionality of "disable port" by remote command packets would be lost. 
(This functionality is not yet used by the kernel itself, but userspace 
programs could do such things.)

After you tested my patch (and _hopefully_ could confirm that it indeed 
achieved what it is supposed to do...), you could replace the lines

     if (!host->resume_packet_sent && !nodemgr_send_resume_packet(host))
             host->resume_packet_sent = 1;

in drivers/ieee1394/nodemgr.c by a simple

     nodemgr_send_resume_packet(host);

This should wake up the device's port quickly after it went into power 
saving mode. It remains to be seen though if usage of the device can 
continue transparently.

> I think it's more of a case of a misbehaving firewire device, rather
> than an issue with the linux firewire driver.

I too am sure this is a hardware flaw. I have no idea how we could work 
around it somewhat elegantly, not to mention how to prevent it from 
happening at all.

> As a workaround I suppose I could either add the "echo p 0x003c0000 |
> 1394commander" command before my channel change command (so that each
> time I change channels it makes sure the cable box is awake.   Or maybe
> monitor the system log for the suspend line, and then send the resume
> signal when that happens.    Either way seems like a major hack, but as
> long as it works I'll be happy.

The modification above would work like that, just a bit more promptly. 
Of course you would need to modify nodemgr each time you update the kernel.

If more people report the same issue, we could certainly add the 
unconditional sending of a resume packet by way of a module load parameter.
-- 
Stefan Richter
-=====-=-=-= ==-- ---=-
http://arcgraph.de/sr/



