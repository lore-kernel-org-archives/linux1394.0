Subject: Re: An idea for the nodemgr
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20030522235051.GE15796@phunnypharm.org>
References: <1053648470.2156.4154.camel@stevek> 
	<20030522235051.GE15796@phunnypharm.org>
Message-Id: <1053651131.589.4164.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu May 22 17:53:05 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Thu, 2003-05-22 at 16:50, Ben Collins wrote:
> On Thu, May 22, 2003 at 05:07:49PM -0700, Steve Kinneberg wrote:
> > I'm looking at converting eth1394 to use the EUI (aka GUID) for the
> > hardware address and have some driver specific data that needs to be
> > associated with the GUID and would persist across bus resets for nodes
> > that were not removed.
> > 
> > My idea is that struct node_entry be extended in such a way that it
> > could reference driver specific data.  I'm not sure what mechanism to
> > use to lookup a reference to a driver's data (an O(1) algorithm would be
> > ideal).
> > 
> > Basically, I'm wondering what people think of high level drivers being
> > able to store driver specific data with a node and be able to reference
> > it by GUID.  Are there any drivers out there other than eth1394 that
> > could use such functionality?
> 
> SBP-2 already stores driver data in the ud. Since eth1394 relies on a
> remote having an IPv4-1394 unit directory, you could do the same. The
> mechanism is slightly different between 2.4 and 2.5, but basically the
> same idea.

Thanks.  The unit directory method is much better way to handle this
than the way I was think of myself.  (Looks like eth1394 ConfigROM
support just got bumped up on my priority list).

-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve at acmsystems dot com




