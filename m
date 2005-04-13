From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: CONFIG_IEEE1394_SBP2_PHYS_DMA in sbp2.c
Message-ID: <20050413233220.GG1111@conscoop.ottawa.on.ca>
References: <20050413230113.GE1111@conscoop.ottawa.on.ca> <D91FDE6F-5859-499D-98D9-C7B1BF01F419@mac.com>
Mime-Version: 1.0
In-Reply-To: <D91FDE6F-5859-499D-98D9-C7B1BF01F419@mac.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 13 16:34:21 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Niels <noggin@mac.com>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, Apr 13, 2005 at 04:19:50PM -0700, Niels wrote:

> >I'm also a little concerned that we use OHCI's physical DMA in the  
> >first
> >place.  Does anyone know the history or rationale behind this?
> >
> 
> To get maximum performance out of FireWire devices with minimum CPU  
> usage? (FireWire devices can transfer data directly to and from the  
> RAM of another device with no CPU intervention.)
> 
> Is that your question or did I misunderstand?

Yes, but isn't that a massive security hole, or am I missing something?
Letting any node on an ieee1394 bus access local memory directly seems
like a bad idea to me, at least on a computer.

Jody

> 
> 
> Niels Gabel -- FireWire CPU Software
> Apple Computer, Inc.

-- 



