From: Ben Collins <bcollins@debian.org>
Subject: Re: 2.5.67-mm3: Bad: scheduling while atomic with IEEE1394 then hard freeze ( lockup on CPU0)
Message-ID: <20030417024910.GV16706@phunnypharm.org>
References: <20030416000501.342c216f.philippe.gramoulle@mmania.com> <20030415160530.2520c61c.akpm@digeo.com> <20030416004933.GI16706@phunnypharm.org> <20030416184528.19c20372.philippe.gramoulle@mmania.com> <1050514375.589.1843.camel@stevek> <20030417003031.2b603167.philippe.gramoulle@mmania.com> <20030416224800.A706@morpheus>
Mime-Version: 1.0
In-Reply-To: <20030416224800.A706@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 16 19:58:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, Apr 16, 2003 at 10:48:00PM -0400, Dan Maas wrote:
> > Since then, i only got these "reset storms" versions over versions.
> 
> Jim Radford's nodemgr back-off patch fixes the reset storms, for me at
> least. (check the list archives, he posted it a few weeks ago).
> 
> It should definitely be applied, but I would hold off until we fix the
> nodemgr crash bug, since Jim's patch masks (but does not eliminate) it.
> I'd rather force people to deal with the nodemgr crash :)
> 
> (if nobody picks up the torch on nodemgr, I'll try myself in a few
> days - I'm too busy now but boy I want it FIXED! :)

(cleaning up the Cc)

The more the merrier. nVidia sent me an ASUS board with their nForce2
chipset so I can address the rtl8801 issues. I'll be using 2.4.x to do
this, so hopefully I can address the same issue.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



