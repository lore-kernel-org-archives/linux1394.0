Message-ID: <404DDDA0.5000808@controlnet.com>
From: Mark Knecht <mknecht@controlnet.com>
MIME-Version: 1.0
Subject: Re: Shared Interrupt problems?
References: <404DC97A.3050506@controlnet.com>
In-Reply-To: <404DC97A.3050506@controlnet.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar  9 15:28:05 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <mknecht@controlnet.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Hi,
    OK, this does not seem to really be a shared interrupt problem, or 
at least I cannot prove that it is due to limitations of the system. 
I've moved the card around and removed it and used a different 1394 
card. 1394 is working (maybe) with the other card in. I can see stuff in 
gscanbus at least. But the system goes crazy when this card is in and I 
have verbose debugging turned on.

    Is the card just throwing interrupts and the stack isn't servicing 
it? Or is the card stuck somehow and just generating events over and 
over? How would I help debug this?

    If I turn off verbose debugging then all the sound stuff on this 
card works fine with Alsa, so I don't think the card is completely 
hosed, but the Linux1394 stack certainly isn't happy with it.

Mark



Mark Knecht wrote:
> Hi,
>    Is there any (known) reason why I should see /var/log/syslog filling 
> up with endless messages like this:
> 
> Mar  9 05:22:01 Gentoo2 syslogd 1.4.1: restart.
> Mar  9 05:22:02 Gentoo2 kernel: klogd 1.4.1, log source = /proc/kmsg 
> started.
> Mar  9 05:22:02 Gentoo2 kernel: Cannot find map file.
> Mar  9 05:22:02 Gentoo2 kernel: Loaded 115 symbols from 4 modules.
> Mar  9 05:22:02 Gentoo2 kernel: i1394_0: Got phy packet ctx=0 ... discarded
> Mar  9 05:22:02 Gentoo2 kernel: ohci1394_0: IntEvent: 00000010
> Mar  9 05:22:02 Gentoo2 kernel: ohci1394_0: Got RQPkt interrupt 
> status=0x0000940
> 9
> Mar  9 05:22:02 Gentoo2 kernel: ohci1394_0: Single packet rcv'd
> Mar  9 05:22:02 Gentoo2 kernel: ohci1394_0: Got phy packet ctx=0 ... 
> discarded
> Mar  9 05:22:02 Gentoo2 kernel: ohci1394_0: IntEvent: 00000010
> Mar  9 05:22:02 Gentoo2 kernel: ohci1394_0: Got RQPkt interrupt 
> status=0x0000940
> 9
> Mar  9 05:22:02 Gentoo2 kernel: ohci1394_0: Single packet rcv'd
> Mar  9 05:22:02 Gentoo2 kernel: ohci1394_0: Got phy packet ctx=0 ... 
> discarded
> 
> when my 1394 devices share an interrupt with another device in the system?
> 
> I'm about to tear the box apart and move cards. Is there some debug I 
> should do first?
> 
> I did see that if I rmmod ohci1394 it stops, and if I modprobe ohci1394 
> it starts again.
> 
> Maybe it isn't a shared interrupt problem, but I watched /cat/interrupts 
> and saw the video/1394 shared interrupt count incrementing quickly whe 
> the ohci driver was installed.
> 
> Ran out of disk space over lunch!
> 
> Is there anything I possibly could have done that would be responsible 
> for something like this?
> 
> Thanks,
> Mark
> 
> 
> -------------------------------------------------------
> This SF.Net email is sponsored by: IBM Linux Tutorials
> Free Linux tutorial presented by Daniel Robbins, President and CEO of
> GenToo technologies. Learn everything from fundamentals to system
> administration.http://ads.osdn.com/?ad_id=1470&alloc_id=3638&op=click
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
> 
> 




