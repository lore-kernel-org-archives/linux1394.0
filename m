Subject: Re: best snv stack version for a 2.4.25 kernel?
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <4061C17E.1080509@controlnet.com>
References: <4061C17E.1080509@controlnet.com>
Message-Id: <1080149538.5201.35.camel@stevek.sncorp.intranet.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 24 09:35:34 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <mknecht@controlnet.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Wed, 2004-03-24 at 09:12, Mark Knecht wrote:
> Hi,
>     I'd like to get as up-to-date as possible on a 2.4 kernel before I 
> report any of the problems I've been seeing. Could the developers 
> provide some guidance on what to use? Thanks.
> 
>     I did a svn checkout yesterday and got a directory structure that 
> looks like:
> 
> 
> ieee1394/
> ieee1394/branches/
> ieee1394/branches/config-rom-2.4/***
This is an experimental branch.  If you need IP over 1394 on a Linux 2.4
system that talks to WinXP, then this is really your only choice.

> ieee1394/branches/incr-bus-scan/***
This is another experimental branch.  It will only work with 2.6
kernels.

> ieee1394/branches/linux-2.4/***
This is the stable 2.4 branch.  It's contents should be nearly identical
to what is in 2.4.25 (or so I would expect).  Only bug fixes will make
their way into here.

> ieee1394/tags/
> ieee1394/trunk/***
This is the 2.6 development code.

> 
> The four directories with '***' appear to have different versions of the 
> Linux 1394 stack. Which one should I use and why?
> 
> I'm using a Gentoo 2.4.25 kernel. The 1394 version in that kernel 
> identifies itself as:
> 
> ohci1394: $Rev: 1045 $ Ben Collins <bcollins@debian.org>
> sbp2: $Rev: 1074 $ Ben Collins <bcollins@debian.org>
> 
> Assuming I didn't make any mistakes, I attempted to build the 
> ieee1394/branches/linux-2.4 version yesterday afternoon but it 
> identifies itself the same way:
> 
> ohci1394: $Rev: 1045 $ Ben Collins <bcollins@debian.org>
> sbp2: $Rev: 1074 $ Ben Collins <bcollins@debian.org>
> 
> mknecht@Gentoo2 ieee1394 $ uname -a
> Linux Gentoo2.controlnet.com 2.4.25-gentoo #3 Tue Mar 23 16:08:47 PST 
> 2004 i686 AMD Athlon(tm) Processor AuthenticAMD GNU/Linux
> mknecht@Gentoo2 ieee1394 $
> 
> So either I made a mistake or there simply was no difference between the 
> two sets of code.
> 
> Would anything else be more appropriate for debugging problems on 2.4.25?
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
-- 
Steve Kinneberg
ACM Systems
(916) 463-7987
kinnebergsteve at acmsystems dot com





