From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: CONFIG_IEEE1394_SBP2_PHYS_DMA in sbp2.c
Message-ID: <20050414151128.GI1111@conscoop.ottawa.on.ca>
References: <20050413230113.GE1111@conscoop.ottawa.on.ca> <D91FDE6F-5859-499D-98D9-C7B1BF01F419@mac.com> <20050413233220.GG1111@conscoop.ottawa.on.ca> <7D60910E-9D0B-4253-A4DE-3B9B3ECD5D8C@mac.com>
Mime-Version: 1.0
In-Reply-To: <7D60910E-9D0B-4253-A4DE-3B9B3ECD5D8C@mac.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr 14 08:13:44 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Niels <noggin@mac.com>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, Apr 13, 2005 at 04:44:12PM -0700, Niels wrote:
> Well, if someone can physically access your computer in the first  
> place...
> 
> The FireWire stack in Mac OS checks for an Open Firmware setting and  
> disables physical access accordingly.

We have a similar option.  Physical DMA can also be disabled without
a reboot if ieee1394 is built as modules.

> I found these pages:
> 
> http://pacsec.jp/advisories.html
> http://rentzsch.com/macosx/securingFirewire
> 
> Is there some specific ppc64 hardware you're trying to support?

The kernel needs to build on ppc64.  Currently it doesn't if
CONFIG_IEEE1394_SBP2_PHYS_DMA is on.  This option handles requests that
would normally be handled by physical DMA by converting the bus address
to a virtual address and doing a memcpy() on that.  This is not possible
on some platforms, such as ppc64.  AFAICT it's only actually _required_
for chipsets that don't support physical DMA (pcilynx), but it will be
used if the user turns off physical DMA in ohci1394 too.

It looks like the correct fix is to make the functions work on all
platforms (by determining the virtual address some other way) and build
them all the time (drop the CONFIG_IEEE1394_SBP2_PHYS_DMA option).  If
this works well, I'd even consider disabling physical DMA by default in
ohci1394 so that users who need the speed boost and are aware of the
security implications can enable it.

Jody

> 
> .n



