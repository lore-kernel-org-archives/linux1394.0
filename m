From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: raw1394.h issues
Message-ID: <20021219205050.B5225@morpheus>
References: <20021216014950.A28799@morpheus> <20021216022600.A28893@morpheus> <3E010C23.3030003@ict.tuwien.ac.at> <20021219183721.A5019@morpheus> <1040345570.2663.354.camel@stevek>
Mime-Version: 1.0
In-Reply-To: <1040345570.2663.354.camel@stevek>; from kinnebergsteve@acmsystems.com on Thu, Dec 19, 2002 at 04:52:49PM -0800
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Dec 19 17:52:01 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Manfred Weihs <weihs@ict.tuwien.ac.at>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

* Steve Kinneberg (kinnebergsteve@acmsystems.com) wrote:
> Would there be anything wrong with having a symlink in
> include/linux/ that points to drivers/ieee1394/raw1394.h?  It'd be a
> way of having the best of both worlds.

That is a good idea, which I would agree with... However, my guess is
that linux-kernel folks would be opposed to it.

I'm willing to bet that somebody somewhere is going to object to
symlinks in the kernel tarball... I'm also willing to bet that Linus
will say "user-visible API headers are isolated for a reason: I don't
want them changing with every release." 

But, I guess it wouldn't hurt to try asking :). Should I do it?

Regards,
Dan



