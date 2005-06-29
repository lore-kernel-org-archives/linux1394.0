Subject: Re: about IPon1394
From: Steve Kinneberg <kberg@pobox.com>
In-Reply-To: <200506292020.j5TKKfb22615@linuxupdserver.utsp.utwente.nl>
References: <200506292020.j5TKKfb22615@linuxupdserver.utsp.utwente.nl>
Message-Id: <1120095585.6774.3.camel@localhost.localdomain>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jun 29 18:40:18 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Zhang Yuchen <y.zhang-4@student.utwente.nl>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, 2005-06-29 at 22:20 +0200, Zhang Yuchen wrote:
> Hi,all,
> 
> in the IPon1394 protocol, it specifies that the eth1394 header only includes
> the "MAC" address of destination node, so the "MAC" address of source node
> is missing. 
> Is there any special reason for that? I.e. if I add source "MAC" address to
> the header, therefore change the implementation in eth1394.c, will it cause
> any other problem?

Yes.  Read RFC 2734.  It defines the encapsulation of IP over 1394.
This includes the ARP1394 packet format.

> 
> Thanks for response!
> 
> Zhang Yuchen
> MSc Student
> Control Engineering Group
> University of Twente
> The Netherlands
>  
> 
> 
> 
> -------------------------------------------------------
> SF.Net email is sponsored by: Discover Easy Linux Migration Strategies
> from IBM. Find simple to follow Roadmaps, straightforward articles,
> informative Webcasts and more! Get everything you need to get up to
> speed, fast. http://ads.osdn.com/?ad_id=7477&alloc_id=16492&op=click
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
-- 
Steve Kinneberg





