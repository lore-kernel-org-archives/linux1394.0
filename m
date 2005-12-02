Message-ID: <4390DD9E.6070600@yahoo.com>
From: Will Dormann <wdormann@yahoo.com>
MIME-Version: 1.0
Subject: Re: [PATCH] ieee1394: resume remote ports when starting a host
References: <43887CB2.2030305@s5r6.in-berlin.de> <43906957.4090408@yahoo.com> <4390B13C.7080504@s5r6.in-berlin.de>
In-Reply-To: <4390B13C.7080504@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Dec  2 15:50:02 2005
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Take your time. But please test it eventually since I have no hardware
> to reproduce this myself.

I was just able to test your patch, and it works great.  I can power
down the PC, and when it comes back up I can see the cable box via
firewire.  Thanks!


> So these events come out of the blue...

As far as I can see, yes.


> After you tested my patch (and _hopefully_ could confirm that it indeed
> achieved what it is supposed to do...), you could replace the lines
> 
>     if (!host->resume_packet_sent && !nodemgr_send_resume_packet(host))
>             host->resume_packet_sent = 1;
> 
> in drivers/ieee1394/nodemgr.c by a simple
> 
>     nodemgr_send_resume_packet(host);

OK, I've made this change to my system.   Only time will tell if the
problem is fixed.  (Since it's intermittent)


> If more people report the same issue, we could certainly add the
> unconditional sending of a resume packet by way of a module load parameter.

If anything, this problem would be seen by other MythTV folks.  For
example, here's a post from somebody saying that the firewire would stop
working at times, but worked again after a cable unplug and re-plug:

http://www.gossamer-threads.com/lists/mythtv/users/110624#110624

Thanks again for your help!
-WD



