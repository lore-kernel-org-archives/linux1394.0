Subject: RE: Cycle master patch
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <LCEIIHMNDMMNBIKJGOEKKEBIDEAA.mattp@lsil.com>
References: <LCEIIHMNDMMNBIKJGOEKKEBIDEAA.mattp@lsil.com>
Message-Id: <1035772167.10555.73.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct 27 18:36:03 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Matt Pujol <mattp@lsil.com>
Cc: Kurt Konolige <konolige@AI.SRI.COM>, Ben Collins <bcollins@debian.org>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

On Thu, 2002-10-24 at 03:24, Matt Pujol wrote:
> Kurt,
> 
> I'm not an expert at browsing patches, but while looking at the
> hpsb_check_cycle_master function, I see that you only cause bus resets as
> long as the host is IRM and !root.  I'm assuming that you're trying to get
> the host to be root, but you never set the root holdoff bit before you cause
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






