From: "Matt Pujol" <mattp@lsil.com>
Subject: RE: Cycle master patch
Message-Id: <LCEIIHMNDMMNBIKJGOEKKEBIDEAA.mattp@lsil.com>
MIME-Version: 1.0
In-Reply-To: <002301c27af3$9bd319e0$2b416b82@ai.sri.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Oct 24 00:25:05 2002
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kurt Konolige <konolige@AI.SRI.COM>, Ben Collins <bcollins@debian.org>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

Kurt,

I'm not an expert at browsing patches, but while looking at the
hpsb_check_cycle_master function, I see that you only cause bus resets as
long as the host is IRM and !root.  I'm assuming that you're trying to get
the host to be root, but you never set the root holdoff bit before you cause
the bus reset.  Or does hpsb_reset_bus set the root holdoff bit before
causing a bus reset?

The optimal case for this situation is to determine which node on the bus is
the most appropriate candidate to be IRM/cyclemaster (i.e. cyclemaster
capable and closest to the natural root of the bus) and set that node's root
holdoff bit before initiating the bus reset.  I don't believe the 1394
standard requires the cyclemaster to be IRM capable.  It's just nicer if the
IRM is root (at least the natural root) because it makes competition for
bandwidth and  channels fairer.

Just my 2 cents.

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
[mailto:linux1394-devel-admin@lists.sourceforge.net]On Behalf Of Kurt
Konolige
Sent: Wednesday, October 23, 2002 6:24 PM
To: Ben Collins
Cc: linux1394-devel
Subject: RE: Cycle master patch


I revised it and resent it.  The call to handle_selfid now comes after the
bus reset int is reset, and the hpsb call contains the cycle master check,
so pcilynx should find it if it calls the hpsb routines.

Just for reference, I've attached the patch again.  I also took out the size
= 0 check in video1394, as unnecessary.


Kurt

> -----Original Message-----
> From: linux1394-devel-admin@lists.sourceforge.net
> [mailto:linux1394-devel-admin@lists.sourceforge.net]On Behalf Of Ben
> Collins
> Sent: Wednesday, October 23, 2002 4:37 PM
> To: Kurt Konolige
> Cc: linux1394-devel
> Subject: Re: Cycle master patch
>
>
> On Wed, Oct 23, 2002 at 03:44:57PM -0700, Kurt Konolige wrote:
> > I just checked, and the cycle master patch I re-submitted
> hasn't been put
> > into the SVN repository.  Is it going to be added soon?
>
> I thought it was fairly obvious that it wasn't suitable as is.
>
> --
> Debian     - http://www.debian.org/
> Linux 1394 - http://www.linux1394.org/
> Subversion - http://subversion.tigris.org/
> Deqo       - http://www.deqo.com/
>
>
> -------------------------------------------------------
> This sf.net email is sponsored by: Influence the future
> of Java(TM) technology. Join the Java Community
> Process(SM) (JCP(SM)) program now.
> http://ads.sourceforge.net/cgi-bin/redirect.pl?sunm0002en
>
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel




