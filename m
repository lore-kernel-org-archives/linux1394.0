Subject: Re: Linux 2.4 nodemgr's ConfigROM parsing
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20031111021030.GK7904@phunnypharm.org>
References: <1068512015.10169.49.camel@stevek.sncorp.intranet.com>
	 <20031111021030.GK7904@phunnypharm.org>
Message-Id: <1068569754.10169.55.camel@stevek.sncorp.intranet.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov 11 08:57:03 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

I did a quick check myself, and it appears that a similar change went
into trunk around revision 1026.  The change to trunk was based on a
patch sent in an email by Jim Radford on August 6.


On Mon, 2003-11-10 at 18:10, Ben Collins wrote:
> On Mon, Nov 10, 2003 at 04:53:35PM -0800, Steve Kinneberg wrote:
> > Ben,
> > I noticed that the Linux 2.4 version of nodemgr_update_node() updates
> > ne->generation after it attempts to re-parse the ConfigROMs if they have
> > changed.  This is a problem because hpsb_read() (called by
> > nodemgr_read_quadlet) fails due to a generation mismatch.
> > 
> > Since, the linux-2.4 branch is frozen, I've attached a patch for your
> > consideration.  If you want, I can commit it myself.  If you decide it
> > should not be committed, I'd still like to commit it to the
> > config-rom-2.4 branch.
> 
> I have a red flag triggering in the back of my mind about this issue and
> when ne->generation. If I recall, there's a reason it is where it is,
> and it was similar to the problem you are explaining.
> 
> Let me check back in the commit logs to see if I can track down my
> concern.
-- 
Steve Kinneberg
ACM Systems
(916) 463-7987
kinnebergsteve at acmsystems dot com





