From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: 2.5.67-mm3: Bad: scheduling while atomic with IEEE1394 then hard freeze ( lockup on CPU0)
Message-ID: <20030416224800.A706@morpheus>
References: <20030416000501.342c216f.philippe.gramoulle@mmania.com> <20030415160530.2520c61c.akpm@digeo.com> <20030416004933.GI16706@phunnypharm.org> <20030416184528.19c20372.philippe.gramoulle@mmania.com> <1050514375.589.1843.camel@stevek> <20030417003031.2b603167.philippe.gramoulle@mmania.com>
Mime-Version: 1.0
In-Reply-To: <20030417003031.2b603167.philippe.gramoulle@mmania.com>; from philippe.gramoulle@mmania.com on Thu, Apr 17, 2003 at 12:30:31AM +0200
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 16 19:49:04 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Philippe Gramoull? <philippe.gramoulle@mmania.com>
Cc: Steve Kinneberg <kinnebergsteve@acmsystems.com>, Ben Collins <bcollins@debian.org>, Andrew Morton <akpm@digeo.com>, linux-kernel@vger.kernel.org, Greg KH <greg@kroah.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

> Since then, i only got these "reset storms" versions over versions.

Jim Radford's nodemgr back-off patch fixes the reset storms, for me at
least. (check the list archives, he posted it a few weeks ago).

It should definitely be applied, but I would hold off until we fix the
nodemgr crash bug, since Jim's patch masks (but does not eliminate) it.
I'd rather force people to deal with the nodemgr crash :)

(if nobody picks up the torch on nodemgr, I'll try myself in a few
days - I'm too busy now but boy I want it FIXED! :)

Regards,
Dan



