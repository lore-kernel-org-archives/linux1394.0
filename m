Message-ID: <47932E89.1010804@s5r6.in-berlin.de>
Date: Sun, 20 Jan 2008 12:20:41 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: fw-sbp2: try to increase reconnect_hold (speed
	up	reconnection)
References: <tkrat.1252198906dd70f1@s5r6.in-berlin.de>
	<4792DF1E.1030305@redhat.com>
In-Reply-To: <4792DF1E.1030305@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jarod Wilson wrote:
> Looks good to me, similar thing as we were seeing with login -- devices simply
> don't respond as quickly as we'd like, so we wait a touch longer and more
> things Just Work.

Right, although what this patch addresses is that fw-sbp2 does not
respond as quickly as the target expects it.  Previously, fw-sbp2 told
the target in the login ORB "I need at most one 1s after bus reset to
send my reconnect request to you" (sbp2 does this too).  But then, if
there are several targets on the bus, fw-sbp2 may spend more than 1s
with those other targets (notably for login and INQUIRY) and then still
sends a reconnect request instead of a login request.  The target
properly denies this and the subsequent reconnect attempts, until
fw-sbp2 decides to do the right thing and send a login request.

So, another thing we /could/ do to not harass the target with bogus
reconnect attempts would be
  - store reconnect_hold from the target's login status,
  - before sending a reconnect request, compare the time after last
    bus reset with reconnect_hold, switch to login if appropriate.

However, such a thing would mean to explore new territory; who knows
what exotic firmware bugs turn up if we switch to doing The Right Thing
(i.e. immediately try login if we are theoretically too late for
reconnect --- a buggy firmware might still want to see a reconnect).

Anyway.  As mentioned in the patch log, we wouldn't need the stretched
reconnect_hold if fw-sbp2 would simply try its best to do the reconnect
attempt within the reconnect_hold window.  In fact, it already does so
in many cases thanks to tweaked delays of the workqueue jobs in fw-core.
Unless I'm mistaken, these delays make sure that all update jobs are
performed before any probe jobs.  What I am frequently seeing though is
that a target requires fw-sbp2 to retry a reconnect (ORB retry timed
out), and then a login + INQUIRY job may be scheduled before the
reconnect retry.  Then this reconnect retry would be pushed out of the
reconnect_hold window.

One thing I have been thinking about was to split off the INQUIRY
(__scsi_add_device()) job and schedule that separately.  But still, as
long as we schedule it in the same workqueue thread as the other
protocol work, fw-sbp2 suffers from the two fundamental problems:
  - INQUIRY and the rest of the SCSI highlevel probing takes time
    and clogs the workqueue.
  - We can't react on bus resets and reconnect while the SCSI core
    and highlevel are doing their things in __scsi_add_device().
    This ideally results in __scsi_add_device() to fail, and fw-sbp2
    will retry it.  But often it results in "success" but with the
    scsi_device taken offline.  (Fedora bug 428554)

So, the only working solution is to parallelize reconnects against
__scsi_add_device, not only between several targets but also WRT a
single target.

If we also parallelize logins and reconnects to different targets, we
also won't need this "try to increase reconnect_hold" patch anymore.

The other front we need to work on is that queuecommand calls between
bus reset and reconnect lead to I/O failures and potentially scsi_device
being taken offline (kernel.org bug 9734).

[It's obvious; SBP-2 issues fascinate me more than e.g. isochronous I/O,
userspace libraries,...]

> Makes me wonder if the "giving up on config rom" problem might actually turn
> out to be another case where we just need to wait longer (still haven't got
> around to looking at that code just yet).

So far the timings and retry strategy looked fine to me, but it's better
to have more eyes looking at that.  Maybe there are also issues with bus
reset while reading the ROM.  However, go look at it with an open mind.
And a little bit of debug logging should clue us in.
-- 
Stefan Richter
-=====-==--- ---= =-=--
http://arcgraph.de/sr/



