From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: Proposed debugging changes
Message-ID: <20050407013837.GE1111@conscoop.ottawa.on.ca>
References: <20050405203445.GX1111@conscoop.ottawa.on.ca> <20050406005728.07bc6c7f.billfink@mindspring.com>
Mime-Version: 1.0
In-Reply-To: <20050406005728.07bc6c7f.billfink@mindspring.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr  6 18:39:40 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bill Fink <billfink@mindspring.com>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, Apr 06, 2005 at 12:57:28AM -0400, Bill Fink wrote:

> I was going to ask about eth1394 but in checking its source code it
> seems it doesn't have any debug prints.

Not so far.  There's plenty of (reserved) for it :)  Nobody is working
on that driver at the moment anyway.

> If you go with the above, how about merging the ohci1394 and pcilynx
> cases to save some bits for other future use.

Good idea.  I can't think of a situation where you would want one but
not the other.

> Actually I think it would be better to have separate debug control for
> each driver rather than a messy bitmask, something along the lines of:
> 
> 	/sys/bus/pci/drivers/ohci1394/debug
> 	/sys/bus/pci/drivers/pcilynx/debug
> 	/sys/bus/ieee1394/debug				[for core/nodemgr]
> 	/sys/bus/ieee1394/drivers/raw1394/debug
> 	/sys/bus/ieee1394/drivers/video1394/debug
> 	/sys/bus/ieee1394/drivers/dv1394/debug
> 	/sys/bus/ieee1394/drivers/sbp2/debug
> 
> I think that might be easier to use.  The individual debug settings
> could have values differentiating the breakdowns you gave above.

True, but then you need a whole pile of default debug masks if you want
to control what happens on boot (which I think is important.)  If it's
too confusing for people, I could write a simple shell script to
control it.

Jody

> In any event what you are proposing is a major improvement over the
> current situation.
> 
> 						-Bill

-- 



