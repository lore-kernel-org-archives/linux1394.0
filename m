From: "Matt Pujol" <mattp@lsil.com>
Subject: RE: Cycle master patch
Message-Id: <LCEIIHMNDMMNBIKJGOEKKEEADEAA.mattp@lsil.com>
MIME-Version: 1.0
In-Reply-To: <1035772167.10555.73.camel@kino.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct 27 22:19:02 2002
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Kurt Konolige <konolige@AI.SRI.COM>, Ben Collins <bcollins@debian.org>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

Hi Dan,

In the second part of my post, I rambled on about the reasons for setting
the RHB in the first place.  The number one reason is to make sure there's a
cycle master.  A fully functional 1394 bus really shouldn't be operating
without a cycle master.

The second reason (and from my reading of the spec, this is sequential to
the first reason) is to make sure that an appropriate enhanced isochronous
resource manager capable node becomes the default IRM.  This is ensured by
making certain that the enhanced IRM node becomes root.

My concern with the way the patch was handling the root selection is
two-fold.  First, it doesn't take into account the capabilities of any other
nodes on the bus.  It's more optimal to choose a root that is closest to the
natural root of the tree formed by the bus.  Second, since the handling of
async stream channel 31 stuff isn't inherent in the driver, it's
inappropriate for the Linux driver to assume that it must be the IRM.

To boil it down - I was calling for a little more decision making before
determining that Linux was gonna be root and IRM.  Microsoft tried this kind
of thing in the early Memphis drivers with disaterous results.  They
eventually followed the spec.

I got all this out of the 1394-2000 spec sections 10.27 and 10.28.

Best Regards,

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
From: linux1394-devel-admin@lists.sourceforge.net
[mailto:linux1394-devel-admin@lists.sourceforge.net]On Behalf Of Dan
Dennedy
Sent: Sunday, October 27, 2002 7:29 PM
To: Matt Pujol
Cc: Kurt Konolige; Ben Collins; linux1394-devel
Subject: RE: Cycle master patch


On Thu, 2002-10-24 at 03:24, Matt Pujol wrote:
> Kurt,
>
> I'm not an expert at browsing patches, but while looking at the
> hpsb_check_cycle_master function, I see that you only cause bus resets as
> long as the host is IRM and !root.  I'm assuming that you're trying to get
> the host to be root, but you never set the root holdoff bit before you
cause
> the bus reset.  Or does hpsb_reset_bus set the root holdoff bit before
> causing a bus reset?

Your assertion regarding the condition under which it takes action is
true. However, the patch DOES modify ohci1394's hpsb_reset_bus handler
to set the root holdoff bit. pcilynx does not yet properly handle the
new variations on hpsb_reset_bus. With the patch applied, from what I
can tell, pcilynx will issue a short reset with LONG_RESET_ROOT and
never sets root holdoff with either _ROOT option. It should be a simple
matter for Manfred or someone else with pcilynx to handle the new reset
options and test it.





-------------------------------------------------------
This SF.net email is sponsored by: ApacheCon, November 18-21 in
Las Vegas (supported by COMDEX), the only Apache event to be
fully supported by the ASF. http://www.apachecon.com
_______________________________________________
mailing list linux1394-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux1394-devel




