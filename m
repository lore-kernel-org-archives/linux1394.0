Subject: Re: IP over 1394 XP compatibility
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <AF65BF91C823D511848D00B0D0AAE290A8DBD1@exchange.drives.eurotherm.co.uk>
References: <AF65BF91C823D511848D00B0D0AAE290A8DBD1@exchange.drives.eurotherm.co.uk>
Message-Id: <1039715230.2450.80.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Dec 12 09:48:03 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Wurmsdobler, Peter" <Peter.Wurmsdobler@eurothermdrives.com>
Cc: "'linux1394-devel@lists.sourceforge.net'" <linux1394-devel@lists.sourceforge.net>

Peter,
You are correct in that the current version the eth1394 driver does not
support GASP messages.  It also does not support link fragments either,
nor does it put the proper entry in the configuration rom.  There may be
a few other things that it is missing as well.  I think that it needs to
at the very least support GASP and link fragments before any other RFC
2734 compliant node will have a chance of communicating with it.

This biggest issue is supporting GASP messages.  It requires changes to
the link layer chip drivers and core 1394 stack.  Some of the smaller
infrastructure changes have made it into the SVN trunk (1394a-2000
compliant CSR registers were added).

The changes to the OHCI1394 driver is fairly significant in that it
almost completely restructures how isochronous receive contexts are
allocated.  Previous patches that others have tried has caused problems.

If you would like to take a look at some of the stuff I did I can
probably dig it up and send it to you.  You could also search the list
archives for patches from me; it'll be the same as what I'd send because
it's really all that I have (look in June, July, and November time
frames).  Unfortunately, the project schedule where I work has delayed
me yet again from working on this further.



On Thu, 2002-12-12 at 01:58, Wurmsdobler, Peter wrote:
> Hello,
> 
> I am currently struggling to implement IP over 1394 in an embedded system.
> Following the RFC 2734 in my implementation, I expected that an XP station
> will be able to communicate with my embedded system. However, XP does not
> recognise my system as IP over 1394 enabled. Watching the 1394 traffic by
> FireSpy, I could not see any GASP messages being sent from the XP station,
> but rather Read and Write requests to set up IP over 1394. If I understand
> the RFC correctly, GASP messages should do the job. Or did I miss something?
> 
> Thanks for any advice and hints,
> 
> Peter Wurmsdober
> Eurotherm Drives Ltd.
> Littlehampton, BN17 7RZ, UK
> TEL: +44 19 03 73 73 58
> FAX: +44 19 03 73 71 07
> 
> 
> -------------------------------------------------------
> This sf.net email is sponsored by:
> With Great Power, Comes Great Responsibility 
> Learn to use your power at OSDN's High Performance Computing Channel
> http://hpc.devchannel.org/
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com




