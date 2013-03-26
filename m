Message-ID: <1364330782.3866.50.camel@thor.lan>
Subject: Re: [PATCH] firewire: Fix 'failed to read phy reg' on FW643 rev8
From: Peter Hurley <peter@hurleysoftware.com>
Date: Tue, 26 Mar 2013 16:46:22 -0400
In-Reply-To: <20130326212242.212a822f@stein>
References: <1364059839-3335-1-git-send-email-peter@hurleysoftware.com>
	<514E26E3.3070608@ladisch.de> <1364082865.3437.10.camel@thor.lan>
	<1364154869.3204.7.camel@thor.lan> <20130326141643.12ab44f7@stein>
	<1364306830.12229.14.camel@thor.lan> <20130326212242.212a822f@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, 2013-03-26 at 21:22 +0100, Stefan Richter wrote:
> On Mar 26 Peter Hurley wrote:
> > the patch also fixes a long-standing problem initializing the FW323 (rev 70)
> > as well.
> > 
> > Regularly but without more specific pattern, when booting the FW323, the
> > BM lock would fail with timeout [1]. I assumed it was the TI at the
> > other end. Nope.
> > 
> > Regards,
> > Peter Hurley
> > 
> > 
> > [1] Typical BM lock failure message
> > 
> > [    6.056022] firewire_core 0000:07:06.0: BM lock failed (timeout), making local node (ffc0) root
> 
> I have yet to check your patch in detail, but if I am going to commit it,
> I should add this information here to the changelog of the patch,
> shouldn't I?

I didn't add that information to the changelog because 1) I didn't
realize the correlation at the time I was writing the commit message and
2) it's unclear to me _why_ this fixes the BM lock problem.

That said, it's ok with me if you put that extra information in (or I
can do it if you'd prefer) because it does actually fix it.

Also, testing the FW323 showed that it latches LPS within 1ms as well.

I was careful to leave the 1ms delay first because I was concerned about
tripping on potentially buggy HCControl register implementation(s).

Regards,
Peter Hurley




