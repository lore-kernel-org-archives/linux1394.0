Message-ID: <4061C17E.1080509@controlnet.com>
From: Mark Knecht <mknecht@controlnet.com>
MIME-Version: 1.0
Subject: best snv stack version for a 2.4.25 kernel?
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 24 09:14:03 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Hi,
    I'd like to get as up-to-date as possible on a 2.4 kernel before I 
report any of the problems I've been seeing. Could the developers 
provide some guidance on what to use? Thanks.

    I did a svn checkout yesterday and got a directory structure that 
looks like:


ieee1394/
ieee1394/branches/
ieee1394/branches/config-rom-2.4/***
ieee1394/branches/incr-bus-scan/***
ieee1394/branches/linux-2.4/***
ieee1394/tags/
ieee1394/trunk/***

The four directories with '***' appear to have different versions of the 
Linux 1394 stack. Which one should I use and why?

I'm using a Gentoo 2.4.25 kernel. The 1394 version in that kernel 
identifies itself as:

ohci1394: $Rev: 1045 $ Ben Collins <bcollins@debian.org>
sbp2: $Rev: 1074 $ Ben Collins <bcollins@debian.org>

Assuming I didn't make any mistakes, I attempted to build the 
ieee1394/branches/linux-2.4 version yesterday afternoon but it 
identifies itself the same way:

ohci1394: $Rev: 1045 $ Ben Collins <bcollins@debian.org>
sbp2: $Rev: 1074 $ Ben Collins <bcollins@debian.org>

mknecht@Gentoo2 ieee1394 $ uname -a
Linux Gentoo2.controlnet.com 2.4.25-gentoo #3 Tue Mar 23 16:08:47 PST 
2004 i686 AMD Athlon(tm) Processor AuthenticAMD GNU/Linux
mknecht@Gentoo2 ieee1394 $

So either I made a mistake or there simply was no difference between the 
two sets of code.

Would anything else be more appropriate for debugging problems on 2.4.25?

Thanks,
Mark



