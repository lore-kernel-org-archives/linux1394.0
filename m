From: Ben Collins <bcollins@debian.org>
Subject: Re: about IPon1394
Message-ID: <20050711005250.GL14956@phunnypharm.org>
References: <200506292020.j5TKKfb22615@linuxupdserver.utsp.utwente.nl>
Mime-Version: 1.0
In-Reply-To: <200506292020.j5TKKfb22615@linuxupdserver.utsp.utwente.nl>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jul 10 17:54:52 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Zhang Yuchen <y.zhang-4@student.utwente.nl>
Cc: linux1394-devel@lists.sourceforge.net

Wont cause a problem as long as you only use eth1394 on all ends.

On Wed, Jun 29, 2005 at 10:20:39PM +0200, Zhang Yuchen wrote:
> Hi,all,
> 
> in the IPon1394 protocol, it specifies that the eth1394 header only includes
> the "MAC" address of destination node, so the "MAC" address of source node
> is missing. 
> Is there any special reason for that? I.e. if I add source "MAC" address to
> the header, therefore change the implementation in eth1394.c, will it cause
> any other problem?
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
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
SwissDisk  - http://www.swissdisk.com/



