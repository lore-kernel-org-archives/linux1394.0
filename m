From: "Matt Pujol" <mattp@lsil.com>
Subject: RE: image capture and hubs
Message-Id: <LCEIIHMNDMMNBIKJGOEKEEIJDMAA.matt.pujol@lsil.com>
MIME-Version: 1.0
In-Reply-To: <1055992875.1363.102.camel@dell>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun 19 08:52:28 2003
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kberg@pobox.com>, Bill Fink <billfink@mindspring.com>
Cc: Daniel.A.Christian@NASA.gov, mattp@lsil.com, Linux1394 Devel <linux1394-devel@lists.sourceforge.net>

BTW, the node that advertises that it is cycle master capable must have the
smarts to generate cycle starts on it's own if it becomes root.  The problem
with the hub is that it's most likely simply a multiport PHY with no link
attached, so it doesn't know enough to be a cycle master (check the node
type hierarchy in Ch 6(or 7) of the 1394 spec for info on node
capabilities).  Now, if whoever built the hub tied the CMC line on the PHY
high for some bone headed reason (sometimes it's shared with the link power
on signal), and the hub is sending out selfid packets advertising itself as
cycle master capable, when indeed it is not, then I take back everything
(well, just about everything) I said in my previous email.  Gscanbus ought
show this.

Regards,

Matt

/***********************
Matt Pujol
CoreWare Product Marketing
USB and 1394 CoreWare Technologies
Consumer Custom Solutions Division

LSI Logic
2001 Danfield Court
Fort Collins, Co 80525
970-206-5816
970-206-5116 fax
matt.pujol@lsil.com
***********************/

-----Original Message-----
From: Steve Kinneberg [mailto:kberg@pobox.com]
Sent: Wednesday, June 18, 2003 9:21 PM
To: Bill Fink
Cc: Daniel.A.Christian@NASA.gov; mattp@lsil.com; Linux1394 Devel
Subject: Re: image capture and hubs


I seem to recall that the attempt-root parameter was removed about the
time that a patch was applied to nodemgr that checked the capabilities
of the root node (is it cycle master capable?) and the IRM (is it
compliant with 1394a?) and set the force_root bit in the appropriate
PHY, clear the force_root bit in all other nodes, and issue a bus reset
if necessary.

I'm now wondering if the code that sends the PHY packet that sets/clears
the force_root bit is not working correctly.  Another thing to check is
if the IRM/Bus Manager needs to send the root node a special packet to
start sending cycle start packets (I can't remember if there is such a
PHY packet or not and I won't have access to the specs until morning).


On Wed, 2003-06-18 at 18:17, Bill Fink wrote:
> Hi Dan,
>
> Yeah, I've run into the same type of problem and also noticed there's
> no longer an "attempt-root" parameter.  In my case I was able to
> workaround the problem by using gscanbus to do a bus reset which
> then put the Linux OHCI-1394 node at the top of the tree, and then
> my dv1394 device (a Sony DV media converter) would work once more.
>
> 						-Bill
>
>
>
> On Wed, 18 Jun 2003, Dan Christian wrote:
>
> > How do I do that?
> >
> > There used to be a "attempt-root" parameter, but that isn't there
> > anymore.
> >
> > On Wednesday 18 June 2003 17:07, Matt Pujol wrote:
> > >
> > > Sounds like a root node selection issue to me.  Try forcing the Linux
> > > box to be root.





