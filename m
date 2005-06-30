Message-Id: <200506300913.j5U9Du5Y009777@netlx050.vf.utwente.nl>
From: "Zhang Yuchen" <y.zhang-4@student.utwente.nl>
Subject: RE: about IPon1394
MIME-Version: 1.0
In-Reply-To: <3D0ECF47-9C85-4906-9173-A82E37F7F76F@mac.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun 30 02:15:57 2005
Content-Type: text/plain;
	charset="US-ASCII"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: 'Niels' <noggin@mac.com>, 'Steve Kinneberg' <kberg@pobox.com>
Cc: linux1394-devel@lists.sourceforge.net

> I think the real question would be why are you trying to do this?  
> What is your application/problem to be solved?
> 
> .niels
> 

In my case, I need to port a network protocol to IPover1394, which uses the
source MAC address in header and already works on real Ethernet. 

> 
> Niels Gabel -- FireWire CPU Software
> Apple Computer, Inc.
> 
> On Jun 29, 2005, at 6:39 PM, Steve Kinneberg wrote:
> 
> > On Wed, 2005-06-29 at 22:20 +0200, Zhang Yuchen wrote:
> >
> >> Hi,all,
> >>
> >> in the IPon1394 protocol, it specifies that the eth1394 
> header only 
> >> includes the "MAC" address of destination node, so the 
> "MAC" address 
> >> of source node is missing.
> >> Is there any special reason for that? I.e. if I add source "MAC"  
> >> address to
> >> the header, therefore change the implementation in 
> eth1394.c, will it 
> >> cause any other problem?
> >>
> >
> > Yes.  Read RFC 2734.  It defines the encapsulation of IP over 1394.
> > This includes the ARP1394 packet format.
> >

But my question is: why Eth1394 header must not include the source MAC
address? It seems I can just increase the lenght of Eth1394 header to 18,
and it can include 
the source MAC also. Will that work?

Thanks.

Yuchen  

> >> -------------------------------------------------------
> >> SF.Net email is sponsored by: Discover Easy Linux Migration 
> >> Strategies from IBM. Find simple to follow Roadmaps, 
> straightforward 
> >> articles, informative Webcasts and more! Get everything 
> you need to 
> >> get up to speed, fast. 
> >> http://ads.osdn.com/?ad_id=7477&alloc_id=16492&op=click
> >> _______________________________________________
> >> mailing list linux1394-devel@lists.sourceforge.net
> >> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
> >>
> > --
> > Steve Kinneberg
> >
> >
> >
> >
> > -------------------------------------------------------
> > SF.Net email is sponsored by: Discover Easy Linux Migration 
> Strategies 
> > from IBM. Find simple to follow Roadmaps, straightforward articles, 
> > informative Webcasts and more! Get everything you need to get up to 
> > speed, fast. http://ads.osdn.com/?ad_id=7477&alloc_id=16492&op=click
> > _______________________________________________
> > mailing list linux1394-devel@lists.sourceforge.net
> > https://lists.sourceforge.net/lists/listinfo/linux1394-devel
> >
> 




