Message-ID: <20030523063011.50657.qmail@web12001.mail.yahoo.com>
From: Bradley Klinkradt <b_klinkradt@yahoo.com>
Subject: Re: An idea for the nodemgr
In-Reply-To: <1053651131.589.4164.camel@stevek>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu May 22 23:31:04 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>, Ben Collins <bcollins@debian.org>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

I am a little out of date with the current eth1394
implementation, but as I recall it is currently
functioning as an Ethernet emulation.  That is the ARP
tables see the network driver as an Ethernet device,
which does the required conversions between RFC 2734,
and conventional Ethernet packets. Is this correct?

I have previously attempted to use a 64-bit address
(GUID) within the ARP tables but did not have much
success.  This resulted in the creation of a few
simple routines to provide address resolution routines
which required some basic house-keeping after a bus
reset.  But worked quite nicely.  This does mean
throwing out the provided ARP routines...unless some
sort of double resolution is done where the
RFC2734-ARP resolves to an Ethernet address.  But this
seems a little obscure and unnecessary.  

Just my 2c worth!

Regards,
Brad

--- Steve Kinneberg <kinnebergsteve@acmsystems.com>
wrote:
> On Thu, 2003-05-22 at 16:50, Ben Collins wrote:
> > On Thu, May 22, 2003 at 05:07:49PM -0700, Steve
> Kinneberg wrote:
> > > I'm looking at converting eth1394 to use the EUI
> (aka GUID) for the
> > > hardware address and have some driver specific
> data that needs to be
> > > associated with the GUID and would persist
> across bus resets for nodes
> > > that were not removed.
> > > 
> > > My idea is that struct node_entry be extended in
> such a way that it
> > > could reference driver specific data.  I'm not
> sure what mechanism to
> > > use to lookup a reference to a driver's data (an
> O(1) algorithm would be
> > > ideal).
> > > 
> > > Basically, I'm wondering what people think of
> high level drivers being
> > > able to store driver specific data with a node
> and be able to reference
> > > it by GUID.  Are there any drivers out there
> other than eth1394 that
> > > could use such functionality?
> > 
> > SBP-2 already stores driver data in the ud. Since
> eth1394 relies on a
> > remote having an IPv4-1394 unit directory, you
> could do the same. The
> > mechanism is slightly different between 2.4 and
> 2.5, but basically the
> > same idea.
> 
> Thanks.  The unit directory method is much better
> way to handle this
> than the way I was think of myself.  (Looks like
> eth1394 ConfigROM
> support just got bumped up on my priority list).
> 
> -- 
> Steve Kinneberg
> ACM Systems
> 3034 Gold Canal Drive
> Rancho Cordova, CA  95670
> Phone: (916) 463-7987
> Email: kinnebergsteve at acmsystems dot com
> 
> 
> 
>
-------------------------------------------------------
> This SF.net email is sponsored by: ObjectStore.
> If flattening out C++ or Java code to make your
> application fit in a
> relational database is painful, don't do it! Check
> out ObjectStore.
> Now part of Progress Software.
> http://www.objectstore.net/sourceforge
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
>
https://lists.sourceforge.net/lists/listinfo/linux1394-devel


__________________________________
Do you Yahoo!?
The New Yahoo! Search - Faster. Easier. Bingo.
http://search.yahoo.com



