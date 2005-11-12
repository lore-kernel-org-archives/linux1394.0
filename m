Message-ID: <4375B81A.5050506@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: CONFIG_IEEE1394_SBP2_PHYS_DMA in sbp2.c
References: <20050413230113.GE1111@conscoop.ottawa.on.ca> <D91FDE6F-5859-499D-98D9-C7B1BF01F419@mac.com> <20050413233220.GG1111@conscoop.ottawa.on.ca> <7D60910E-9D0B-4253-A4DE-3B9B3ECD5D8C@mac.com> <20050414151128.GI1111@conscoop.ottawa.on.ca>
In-Reply-To: <20050414151128.GI1111@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Nov 12 01:42:01 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jody McIntyre <scjody@modernduck.com>, Bernard Leach <leachbj@bouncycastle.org>, Niels <noggin@mac.com>

Jody McIntyre wrote to linux1394-devel on 2005-04-14:
> The kernel needs to build on ppc64.  Currently it doesn't if
> CONFIG_IEEE1394_SBP2_PHYS_DMA is on.  This option handles requests that
> would normally be handled by physical DMA by converting the bus address
> to a virtual address and doing a memcpy() on that.  This is not possible
> on some platforms, such as ppc64. 

I haven't paid attention to this in the meantime. Is the problem still 
present? If so, which other platforms might be affected?
(Thread archive: http://marc.theaimsgroup.com/?t=111343342600004 )

> AFAICT it's only actually _required_
> for chipsets that don't support physical DMA (pcilynx), but it will be
> used if the user turns off physical DMA in ohci1394 too.

I.e. sbp2 _must_ be built with CONFIG_IEEE1394_SBP2_PHYS_DMA=Y if the 
controller doesn't support phys DMA? That's what I understood now when I 
re-read Bernard's post from April.

> It looks like the correct fix is to make the functions work on all
> platforms (by determining the virtual address some other way) and build
> them all the time (drop the CONFIG_IEEE1394_SBP2_PHYS_DMA option).

If the option only served debugging purposes, it could even stay as it 
is for the time being. But if the option must be activated for some host 
adapter chips, then we should not only come up with a minimal build fix 
but we should implement something to automatically handle it on the 
basis of the adapter's capabilities --- without requiring either a build 
option or module load parameter for sbp2. Ideally even systems with 
several adapters with different capabilities should be supported.

> If this works well, I'd even consider disabling physical DMA by default
> in ohci1394 so that users who need the speed boost and are aware of
> the security implications can enable it.

I am opposed to that. IMO the default "for home and office use" should 
be phys DMA enabled, while we educate users/ admins to use ohci1394's 
option to disable phys_dma if they are concerned that a FireWire node 
with untrusted software might get connected to their host computer.

We could also look into per-node phys DMA filtering according to the 
OHCI spec. But I am afraid that would be awkward and possibly still not 
really secure.
-- 
Stefan Richter
-=====-=-=-= =-== -==--
http://arcgraph.de/sr/



