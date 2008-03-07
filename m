From: Jarod Wilson <jwilson@redhat.com>
Subject: Re: [PATCH 1/2 update 2] firewire: fw-sbp2: set
	=?iso-8859-1?q?single-phase=09retry=5Flimit?=
Date: Fri, 7 Mar 2008 10:09:33 -0500
References: <200803060015.40357.jwilson@redhat.com>
	<200803070143.01889.jwilson@redhat.com>
	<47D119B1.2010506@s5r6.in-berlin.de>
In-Reply-To: <47D119B1.2010506@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200803071009.34364.jwilson@redhat.com>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Friday 07 March 2008 05:32:17 am Stefan Richter wrote:
> Jarod Wilson wrote:
> > Prior to this change, a hard disk behind an SBP-2 Prolific PL-3507 bridge
> > chip would routinely encounter buffer I/O errors and wind up offlined by
> > the SCSI layer. With this change, I've encountered zero I/O failures
> > moving tens of GB of data around.
>
> Thanks for the fix.  For the list to know:
>
> Jarod saw the following happen with his PL3507 device:
>   - The PC's controller replied with an ack_busy_X in the middle of a
>     series of transactions with data payload.
>   - PL3507 ceased all activity.
>   - After SCSI request timeout, fw-sbp2 writes the fetch agent reset.
>   - PL3507 is still stuck despite the fetch agent reset.
>
> So, there are two things which... impact the user experience:  PL3507
> does not not do outbound transaction retries per default, and PL3507 is
> not reacting on fetch agent reset under some conditions.  Jarod's patch
> fixes the former.
>
> It has to be noted though that PL3507 behaves fully spec conforming WRT
> the first of the two issues.  IEEE 1394-1995 says that the default
> retry_limit is zero, i.e. single phase retry is per default disabled,
> which is even allowed if dual phase retry is disabled as well AFAICS.
> None of the successor specs changed that, except for SBP-3 as described
> in Jarod's post.
>
> We should attempt to eventually also solve the second issue.  I have one
> PL3507 device too and could try to recreate a situation where the driver
> needs to reset the fetch agent but the PL3507 doesn't react on it,
> sometime.
>
> It should also be noted to those who are not familiar with the driver
> code that the old sbp2 driver already has the first issue fixed (well,
> you can see this from the comment removed by Jarod's patch) but is
> equally affected by the second issue.

You had me thinking I'd posted a grossly incomplete summary of the problem, 
but see the [PATCH 0/2] email, I actually did cover most of the above. 
Perhaps not as succinctly though, and I forgot to mention something about the 
continuing fetch agent reset problem... :)

-- 
Jarod Wilson
jwilson@redhat.com



