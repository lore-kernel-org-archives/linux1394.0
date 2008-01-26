From: Jarod Wilson <jwilson@redhat.com>
Subject: Re: [PATCH] Use sbp2 device-provided mgt orb timeout for logins
Date: Sat, 26 Jan 2008 16:26:59 -0500
References: <200801252331.12118.jwilson@redhat.com>
	<tkrat.ba56e17a377f6d5a@s5r6.in-berlin.de>
In-Reply-To: <tkrat.ba56e17a377f6d5a@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200801261626.59519.jwilson@redhat.com>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Saturday 26 January 2008 06:05:58 am Stefan Richter wrote:
> Jarod Wilson wrote:
> > To be more compliant with section 7.4.8 of the SBP-2 specification,
> > use the mgt_ORB_timeout specified in the SBP-2 device's config rom
> > for login ORB attempts (though with some sanity checks). A happy
> > side-effect is that certain device and controller combinations that
> > sometimes take more than 20 seconds to get synced up (like my laptop
> > with just about any SBP-2 device) now function more reliably.
>
> I once again found something to complain about.  Is it time for me to
> seek professional help?  ;-)
>
> > @@ -798,6 +802,19 @@ static int sbp2_scan_unit_dir(struct sbp2_target
> > *tgt, u32 *directory, *firmware_revision = value;
> >  			break;
> >
> > +		case SBP2_CSR_UNIT_CHARACTERISTICS:
> > +			/* the timeout value is stored in 500ms units */
> > +			timeout = ((unsigned int) value >> 8 & 0xff) * 500;
> > +			tgt->mgt_orb_timeout = min(SBP2_MAX_LOGIN_ORB_TIMEOUT,
> > +				max(timeout, SBP2_MIN_LOGIN_ORB_TIMEOUT));
>
> It is correct, but triggers a warning from sparse (make C=1 modules):

D'oh.

> drivers/firewire/fw-sbp2.c:809:27: warning: symbol '_x' shadows an earlier
> one drivers/firewire/fw-sbp2.c:809:27: originally declared here
> drivers/firewire/fw-sbp2.c:809:27: warning: symbol '_x' shadows an earlier
> one drivers/firewire/fw-sbp2.c:809:27: originally declared here
> drivers/firewire/fw-sbp2.c:809:27: warning: symbol '_y' shadows an earlier
> one drivers/firewire/fw-sbp2.c:809:27: originally declared here
>
> I will silence sparse this way:
>
> 			timeout = ((unsigned int) value >> 8 & 0xff) * 500;
> 			timeout = max(timeout, SBP2_MIN_LOGIN_ORB_TIMEOUT);
> 			tgt->mgt_orb_timeout =
> 				  min(timeout, SBP2_MAX_LOGIN_ORB_TIMEOUT);
>
> Or does it look too weird?

Nah, that looks fine to me, its actually a bit easier to follow. I think  I 
went the way I did when the timeout vs. tgt->mgt_orb_timeout check was !=, in 
which case the above would have mucked things up a bit.


> > +			if (timeout > tgt->mgt_orb_timeout)
> > +				fw_notify("***** %s: config rom contains %ds "
> > +					  "management ORB timeout, limiting "
> > +					  "to %ds\n", tgt->unit->device.bus_id,
> > +					  timeout / 1000,
> > +					  tgt->mgt_orb_timeout / 1000);
>
> And I will remove the asterisks from the log message.

Works for me.

-- 
Jarod Wilson
jwilson@redhat.com



