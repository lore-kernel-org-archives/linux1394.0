From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: eth1394 (hpsb_iso_recv_init in interrupt)
Message-ID: <20030328223135.A925@morpheus>
References: <A11077E28200D51182EA00D0B77552530566F772@xin02.india.hp.com> <20030328130027.GI12608@phunnypharm.org> <1048894503.1899.1231.camel@stevek>
Mime-Version: 1.0
In-Reply-To: <1048894503.1899.1231.camel@stevek>; from kinnebergsteve@acmsystems.com on Fri, Mar 28, 2003 at 03:35:02PM -0800
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Mar 28 19:32:14 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

Hi guys - while we are discussing eth1394 - I noticed one little item
working on rawiso - eth1394 has a call to hpsb_iso_recv_init() inside
of ether1394_tx(), which AFAIK might occur in interrupt
context. hpsb_iso_*_init() shouldn't be called from an interrupt
because they need to do a lot of non-trivial memory and page table
management. I'll leave it up to you how to handle this.

If you need the ability to change ISO channels without shutting down
and reinitializing the context, I can add that for you.

Regards,
Dan



