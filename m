In-Reply-To: <20050413230113.GE1111@conscoop.ottawa.on.ca>
References: <20050413230113.GE1111@conscoop.ottawa.on.ca>
Mime-Version: 1.0 (Apple Message framework v728)
Message-Id: <D91FDE6F-5859-499D-98D9-C7B1BF01F419@mac.com>
From: Niels <noggin@mac.com>
Subject: Re: CONFIG_IEEE1394_SBP2_PHYS_DMA in sbp2.c
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 13 16:20:35 2005
Content-Type: text/plain; charset=US-ASCII; delsp=yes; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: linux1394-devel@lists.sourceforge.net

On Apr 13, 2005, at 4:01 PM, Jody McIntyre wrote:

> Does anyone know the purpose of CONFIG_IEEE1394_SBP2_PHYS_DMA in  
> sbp2.c?
> It won't work on certain platforms (e.g. ppc64) so it needs to be  
> fixed
> or removed.  What's it needed for?  sbp2 on pcilynx?  Anything else?
>
> I'm also a little concerned that we use OHCI's physical DMA in the  
> first
> place.  Does anyone know the history or rationale behind this?
>

To get maximum performance out of FireWire devices with minimum CPU  
usage? (FireWire devices can transfer data directly to and from the  
RAM of another device with no CPU intervention.)

Is that your question or did I misunderstand?


Niels Gabel -- FireWire CPU Software
Apple Computer, Inc.




