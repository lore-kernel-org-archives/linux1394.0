Message-ID: <4375B93A.6020707@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: CONFIG_IEEE1394_SBP2_PHYS_DMA in sbp2.c
References: <20050413230113.GE1111@conscoop.ottawa.on.ca> <D91FDE6F-5859-499D-98D9-C7B1BF01F419@mac.com> <20050413233220.GG1111@conscoop.ottawa.on.ca> <7D60910E-9D0B-4253-A4DE-3B9B3ECD5D8C@mac.com> <20050414151128.GI1111@conscoop.ottawa.on.ca> <4375B81A.5050506@s5r6.in-berlin.de>
In-Reply-To: <4375B81A.5050506@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Nov 12 01:47:01 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jody McIntyre <scjody@modernduck.com>, Bernard Leach <leachbj@bouncycastle.org>, Niels <noggin@mac.com>

I wrote:
> We could also look into per-node phys DMA filtering according to the 
> OHCI spec. But I am afraid that would be awkward and possibly still not 
> really secure.

E.g. a malicious node could pretend to implement an SBP-2 unit and our 
stack would allow phys DMA for it. Or we would start out with phys DMA 
disabled for SBP-2 targets and enable it once sbp2 logged in 
successfully. But then a malicious node could actually implement a real 
SBP-2 target... %-)
-- 
Stefan Richter
-=====-=-=-= =-== -==--
http://arcgraph.de/sr/



