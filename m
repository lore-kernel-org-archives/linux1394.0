From: "sean darcy" <seandarcy@hotmail.com>
Subject: Re: does anyone have 1394 working on 2.6.9-rcX?   Works in 2.6.8!
Mime-Version: 1.0
Message-ID: <BAY9-F11zZXCkDDRqVf00017a51@hotmail.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct  3 10:59:10 2004
Content-Type: text/plain; charset="utf-8"; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

>If in_bus_reset is always 1, then this would seem to be the source
>of your problem, since I assume it indicates you"re in a bus reset
>loop.  This could be caused I guess by either a kernel driver bug
>or a hardware or physical cabling issue.
>
>						-Bill

Thanks for the response.

I tried two cameras - each with two different cables.

Both cables and both cameras WORK with the Fedora  kernel-2.6.8-1.541.

No combination works with 2.6.9-rcx.

Also, with kernel-2.6.8-1.541 in_bus_reset is 0, just as you suspected.

Let's hope we can fix this before 2.6.9 goes out. I suppose the way to find 
this is to backstep through the various 2.6.9 snapshots until it starts 
working again. Is there  an easy way of finding which snapshots had ieee1394 
patches? I'm out all week, but I can try next weekend.

sean





