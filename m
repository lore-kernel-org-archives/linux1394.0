Message-Id: <200507010949.j619nYb05898@linuxupdserver.utsp.utwente.nl>
From: "Zhang Yuchen" <y.zhang-4@student.utwente.nl>
Subject: RE: about IPon1394
MIME-Version: 1.0
In-Reply-To: <200507010852.j618qPb30799@linuxupdserver.utsp.utwente.nl>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jul  1 02:54:50 2005
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: 'Zhang Yuchen' <y.zhang-4@student.utwente.nl>, 'Steve Kinneberg' <kberg@pobox.com>
Cc: 'Niels' <noggin@mac.com>, linux1394-devel@lists.sourceforge.net

> HI,Niels,
> 
> > Yuchen,
> > I probably should have asked this first:  Which header are you 
> > referring to?  Each layer adds its own header.  Because IP 
> over 1394 
> > uses both asynchronous streams (for broadcast
> > packets) and asynchronous transactions (for point to point data 
> > transfers, there are 2 different firewire headers used.
> > Also, when sending broadcast packets, there is a header for 
> the GASP 
> > format.  Then there is the IP over 1394 headers.
> > Finally, the IP stack puts its headers in there as well
> > (eth1394 is out of the loop for this though).  The ARP packet is 
> > handled specially because of its special format defined by RFC 2734 
> > (the "standard" for IP over 1394).
> > 
> I am referring to the "eth1394hdr" see eth1394.h in Linux1394 
> stack. This header is integrated into FireWire packet, so 
> behind the FireWire headers. 
> I think ARP packet is not really related to my question:) 
> Because what I want is to deploy a network protocol which 
> uses the source "MAC" of "eth1394hdr", and this is not based 

sorry for the typo, obviously should be "this is based...."

> on the normal IPover1394 packet (non-ARP). Then the problem 
> is "eth1394hdr" does not contain the source "MAC". So my 
> question is if it is possible to add source MAC to eth1394hdr. 
> 
> Thanks anyway for response. 
> 
> Yuchen 
> 
> > 
> > On Thu, 2005-06-30 at 11:13 +0200, Zhang Yuchen wrote:
> > > > I think the real question would be why are you trying to
> > do this?  
> > > > What is your application/problem to be solved?
> > > > 
> > > > .niels
> > > > 
> > > 
> > > In my case, I need to port a network protocol to 
> IPover1394, which 
> > > uses the source MAC address in header and already works on
> > real Ethernet.
> > > 
> > > > 
> > > > Niels Gabel -- FireWire CPU Software Apple Computer, Inc.
> > > > 
> > > > On Jun 29, 2005, at 6:39 PM, Steve Kinneberg wrote:
> > > > 
> > > > > On Wed, 2005-06-29 at 22:20 +0200, Zhang Yuchen wrote:
> > > > >
> > > > >> Hi,all,
> > > > >>
> > > > >> in the IPon1394 protocol, it specifies that the eth1394
> > > > header only
> > > > >> includes the "MAC" address of destination node, so the
> > > > "MAC" address
> > > > >> of source node is missing.
> > > > >> Is there any special reason for that? I.e. if I add
> > source "MAC"  
> > > > >> address to
> > > > >> the header, therefore change the implementation in
> > > > eth1394.c, will it
> > > > >> cause any other problem?
> > > > >>
> > > > >
> > > > > Yes.  Read RFC 2734.  It defines the encapsulation of
> > IP over 1394.
> > > > > This includes the ARP1394 packet format.
> > > > >
> > > 
> > > But my question is: why Eth1394 header must not include the
> > source MAC
> > > address? It seems I can just increase the lenght of Eth1394
> > header to
> > > 18, and it can include the source MAC also. Will that work?
> > > 
> > > Thanks.
> > > 
> > > Yuchen
> > > 
> > > > >> -------------------------------------------------------
> > > > >> SF.Net email is sponsored by: Discover Easy Linux Migration 
> > > > >> Strategies from IBM. Find simple to follow Roadmaps,
> > > > straightforward
> > > > >> articles, informative Webcasts and more! Get everything
> > > > you need to
> > > > >> get up to speed, fast. 
> > > > >> http://ads.osdn.com/?ad_id=7477&alloc_id=16492&op=click
> > > > >> _______________________________________________
> > > > >> mailing list linux1394-devel@lists.sourceforge.net
> > > > >> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
> > > > >>
> > > > > --
> > > > > Steve Kinneberg
> > > > >
> > > > >
> > > > >
> > > > >
> > > > > -------------------------------------------------------
> > > > > SF.Net email is sponsored by: Discover Easy Linux Migration
> > > > Strategies
> > > > > from IBM. Find simple to follow Roadmaps, straightforward 
> > > > > articles, informative Webcasts and more! Get everything
> > you need
> > > > > to get up to speed, fast. 
> > > > > http://ads.osdn.com/?ad_id=7477&alloc_id=16492&op=click
> > > > > _______________________________________________
> > > > > mailing list linux1394-devel@lists.sourceforge.net
> > > > > https://lists.sourceforge.net/lists/listinfo/linux1394-devel
> > > > >
> > > > 
> > > 
> > --
> > Steve Kinneberg
> > 
> > 
> 
> 
> 
> -------------------------------------------------------
> SF.Net email is sponsored by: Discover Easy Linux Migration 
> Strategies from IBM. Find simple to follow Roadmaps, 
> straightforward articles, informative Webcasts and more! Get 
> everything you need to get up to speed, fast. 
> http://ads.osdn.com/?ad_id=7477&alloc_id=16492&op=click
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
> 




