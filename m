From: "Matt Pujol" <mattp@lsil.com>
Subject: RE: Cycle master patch
Message-Id: <LCEIIHMNDMMNBIKJGOEKIEDJDEAA.mattp@lsil.com>
MIME-Version: 1.0
In-reply-to: <3DBA5065.6070902@ict.tuwien.ac.at>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct 27 00:17:02 2002
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <weihs@ict.tuwien.ac.at>, Kristian Hogsberg <hogsberg@users.sourceforge.net>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

Hi,

Typing "PCILynx" in the search field at www.ti.com yields
http://focus.ti.com/docs/sitesearch/sitesearch.jhtml?site=sc&searchScope=tex
as+instruments&query=pcilynx.

It's just about everything you'd ever want to know about PCILynx.

The reason for OHCI was somewhat political and somewhat technical.  I'm not
sure I'd refer to OHCI as technically inferior, just different.  And while I
won't recall the exchange that Mr. Pirker and I had here a couple of years
ago (you can read it in the archive), I do understand the concerns of
content owners over spoofing and snooping (the real reason you can't snoop
on OHCI).  Then there's always the fact that Microsoft didn't really like
having to support Pele and PCILynx.

If you really want to make a decent bus analyzer, you really have to shell
out the bucks for a custom link architecture.

Regards,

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
From: linux1394-devel-admin@lists.sourceforge.net
[mailto:linux1394-devel-admin@lists.sourceforge.net]On Behalf Of Manfred
Weihs
Sent: Saturday, October 26, 2002 2:21 AM
To: Kristian Hogsberg
Cc: linux1394-devel
Subject: Re: Cycle master patch


Kristian Hogsberg wrote:
> Yeah it's a shame that ohci has become the de-facto standard - I've
> just started reading the pcilynx specs and the pcilynx controller
> seems much more flexible and powerful...

Yes. The main feature is, that it would be possible to build a bus
analyzer using pcilynx cards (using the snoop mode).

> in fact, too powerful in
> certain companies opinion, which is why only ohci is supported by
> default in windows, which in turn is why pcilynx cards are now few and
> far between... or am I just paranoid?

I think so. The main reason for some (rather artificial than really
technically justified) constraints ohci etstblishes are just political.

> I've had a PCI pcilynx card for a while, and I've just ordered a
> cardbus pilynx card, so I'm joining the pcilynx club now :-)

Fine.

> However,
> I did spend quite some time searching for the specs on the TI website,
> with no luck and when I asked on the list earlier I got no response.

Sorry. For some reason I obviously did not read your posting (maybe it
was during my vacation, after which I tried to catch up quickly the
mailing list and therefore did not read the postings very
thoroughly...). I have had the specification on my harddisk for a while,
I could have mailed to you...

Manfred




-------------------------------------------------------
This SF.net email is sponsored by: ApacheCon, November 18-21 in
Las Vegas (supported by COMDEX), the only Apache event to be
fully supported by the ASF. http://www.apachecon.com
_______________________________________________
mailing list linux1394-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux1394-devel




