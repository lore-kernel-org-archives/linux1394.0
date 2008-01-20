Message-ID: <4792DF1E.1030305@redhat.com>
Date: Sun, 20 Jan 2008 00:41:50 -0500
From: Jarod Wilson <jwilson@redhat.com>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: fw-sbp2: try to increase reconnect_hold (speed
	up	reconnection)
References: <tkrat.1252198906dd70f1@s5r6.in-berlin.de>
In-Reply-To: <tkrat.1252198906dd70f1@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Ask the target to grant 4 seconds instead of the standard and minimum of
> 1 second window after bus reset for reconnection.  This accelerates
> reconnection if there are more than one targets on the bus:  If a login
> and inquiry to one target blocks the fw-sbp2 workqueue for more than 1s
> after bus reset, we now still can reconnect to the other target.
> 
> Before that, fw-sbp2's reconnect attempts would be rejected with "error
> status: 0:9" (function rejected), and fw-sbp2 would finally re-login.
> All those futile reconnect attemps cost extra time until the target
> which needs re-login is ready for I/O again.
> 
> The reconnect timeout field in the login ORB doesn't have to be honored
> by the target though.  I found that we could get up to
>   - allegedly 32768s from an old OXFW911 firmware
>   - 256s from LSI bridges
>   - 4s from OXUF922 and OXFW912 bridges,
>   - 2s from TI bridges,
>   - only the standard 1s from Initio and Prolific bridges and from
>     Apple OpenFirmware in target mode.
> 
> We just try to get 4 seconds which already covers the case of a few
> HDDs on the same bus quite nicely.
> 
> A minor drawback occurs in the following (rare and impractical) border
> case:
>   - two initiators are there, initiator 1 holds an exclusive login to
>     a target,
>   - initiator 1 goes off the bus,
>   - target refuses login attempts from initiator 2 until reconnect_hold
>     seconds after bus reset.

Looks good to me, similar thing as we were seeing with login -- devices simply
don't respond as quickly as we'd like, so we wait a touch longer and more
things Just Work.

Acked-by: Jarod Wilson <jwilson@redhat.com>

Makes me wonder if the "giving up on config rom" problem might actually turn
out to be another case where we just need to wait longer (still haven't got
around to looking at that code just yet).

-- 
Jarod Wilson
jwilson@redhat.com




