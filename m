From: Ben Collins <bcollins@debian.org>
Subject: Re: An idea for the nodemgr
Message-ID: <20030522235051.GE15796@phunnypharm.org>
References: <1053648470.2156.4154.camel@stevek>
Mime-Version: 1.0
In-Reply-To: <1053648470.2156.4154.camel@stevek>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu May 22 17:38:04 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Thu, May 22, 2003 at 05:07:49PM -0700, Steve Kinneberg wrote:
> I'm looking at converting eth1394 to use the EUI (aka GUID) for the
> hardware address and have some driver specific data that needs to be
> associated with the GUID and would persist across bus resets for nodes
> that were not removed.
> 
> My idea is that struct node_entry be extended in such a way that it
> could reference driver specific data.  I'm not sure what mechanism to
> use to lookup a reference to a driver's data (an O(1) algorithm would be
> ideal).
> 
> Basically, I'm wondering what people think of high level drivers being
> able to store driver specific data with a node and be able to reference
> it by GUID.  Are there any drivers out there other than eth1394 that
> could use such functionality?

SBP-2 already stores driver data in the ud. Since eth1394 relies on a
remote having an IPv4-1394 unit directory, you could do the same. The
mechanism is slightly different between 2.4 and 2.5, but basically the
same idea.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



