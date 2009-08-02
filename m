Date: Sun, 2 Aug 2009 17:08:31 +0200 (CEST)
From: Olivier Cloirec <olivier.cloirec@free.fr>
Message-ID: <2105366842.3498731249225711771.JavaMail.root@zimbra1-e1.priv.proxad.net>
In-Reply-To: <200908020414.n724EPxb013290@mercury.physics.adelaide.edu.au>
Subject: Re: nosy with PCILynx (not v2)
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jonathan Woithe <jwoithe@localhost>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net


> > > Are you running the newer firewire-core and firewire-ohci drivers instead 
> > > of raw1394 + ieee1394 + ohci1394? ... 
> > 
> > It is the old layer, with raw1394. I haven't try the new core yet. 
> 
> That sounds good - stick with this as stefan suggested. 
I'm sorry, I was running raw1394 + ieee1394 + ohci1394 but ffado was compiled against libraw 2.0.
That's a reason for the SPLIT_TIMEOUT set failure. Now this is ok with libraw 1.3.

--
Olivier



