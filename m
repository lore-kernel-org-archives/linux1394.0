From: Jody McIntyre <linux1394@modernduck.com>
Subject: Re: Fw: [Bugme-new] [Bug 4004] New: kernel can't detect ipod
Message-ID: <20050113032310.GD25389@conscoop.ottawa.on.ca>
References: <20050112220546.GA25389@conscoop.ottawa.on.ca> <6f1cd7a76054c7578584319c0eedc5ff@localhost>
Mime-Version: 1.0
In-Reply-To: <6f1cd7a76054c7578584319c0eedc5ff@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan 12 19:24:11 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Thu, Jan 13, 2005 at 03:14:58AM +0100, Stefan Richter wrote:
> >>>+EXPORT_SYMBOL_GPL(hpsb_disable_irm);
> >>
> >>Either this, or we extend struct hpsb_host and hpsb_alloc_host().
> ...
> >I don't see a way to access this information from ohci1394_pci_probe()
> >or pcilynx's add_card().
> 
> hosts.c/hpsb_alloc_host:
> 	place info about local features into host structure
>    (would require a new struct member)
> 
> ohci1394.c/ohci1394_pci_probe:
> 	host = hpsp_alloc_host
> 	ohci->host = host
> 	ohci_initialize(ohci)
> 
> ohci1394.c/ohci_initialize:
> 	take capabilities from ohci->host
> 
> pcilynx.c/add_card:
> 	host = hpsp_alloc_host
> 	take capabilities from host

OK.  For somes reason I thought the hpsb_alloc_host calls were after the
part where we needed the flag, but you're right.

> *But*, if we...
> 
> >>I would personally like if the short-term patch did not provide
> >>   "disable_irm: 0, 1 (default 0)"
> >>but rather
> >>   "bus_management_features: 1, 7 (default 7)"
> >>because such a parameter is less likely to become obsolete.
> >>[...]
> >
> >That sounds both more complex to implement and more complex for the 
> >user. 
> >Even if disable_irm goes away in future, setting nonexistant 
> >parameters
> >on module insertion produces a warning only.
> 
> ...keep the parameter as straightforward as you implemented it with 
> your patch, there is no reason to stuff this into the host structure. 
> Forget what I wrote.

OK :)

> BTW, the point "it is more complex for the user" is not very 
> convincing. How should a user guess that "modprobe ieee1394 
> disable_technobubble=1" helps Linux recognize his iPod? There are two 
> ways: Randomly trying all parameters while hoping nothing bursts into 
> flames, or finding a hint in some mailinglist archive or FAQ.

I mean that it's immediately obvious what "disable_irm=1" does: disables
a capability that's "part of the problem", even if you don't know what
an IRM is.  bus_management_features=? requires the user to be motivated
enough to look up what the various numbers do before reaching this
understanding.

I agree that a user is highly unlikely to figure out that
"disable_irm=1" is the workaround they need without a FAQ entry or
mailing list archive.

> Again, thanks for your work. I did not mean to criticize.

Thanks for the comments :)

Jody

> -- 
> Stefan Richter
> -=====-=-=-= ---= -==-=
> http://arcgraph.de/sr/
> 
> 
> 
> -------------------------------------------------------
> The SF.Net email is sponsored by: Beat the post-holiday blues
> Get a FREE limited edition SourceForge.net t-shirt from ThinkGeek.
> It's fun and FREE -- well, almost....http://www.thinkgeek.com/sfshirt
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 



