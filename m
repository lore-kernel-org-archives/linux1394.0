Message-ID: <467B9BE6.1000302@s5r6.in-berlin.de>
Date: Fri, 22 Jun 2007 11:52:38 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: firewire BUG on libiec61883/test-mpeg2
References: <200706212234.08746.dan@dennedy.org>
In-Reply-To: <200706212234.08746.dan@dennedy.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Dan Dennedy wrote:
> To continue my juju testing tonight I pulled linux1394-2.6 git master and 
> libraw1394 git juju.

I'm sorry to say that the code movement in the repo is currently quite
unpredictable...  I stuffed the important fix that Kristian sent this
week only into the for-linus branch (Linus already pulled from it, so
the fix is also in upstream git) but was too lazy to also copy it into
master or rebase master onto for-linus.  I will do so later today.

The fix ("Only set client->iso_context if allocation was successful.")
hopefully gets rid of the oops in fw_iso_context_destroy.
http://git.kernel.org/?p=linux/kernel/git/torvalds/linux-2.6.git;a=commitdiff_plain;h=24315c5e6f508edd84e996d67daef3d1bcc72f8b

I am not sure how I can reduce the trouble with linux1394-2.6.git for
easier public consumption.  It has to be possible anytime to generate a
git diff from Linus' latest to master that can be applied to Linus'
latest without rejects, compile-time issues, or run-time issues.  That's
because master's primary purpose is to feed akpm's -mm.

When 2.6.22 is released, I could for example add a branch which
basically duplicates master but (a) is based on final 2.6.22 rather than
some -rcX or -rcX-gitY and (b) is always only linearly appended, never
rebased or reset or so.

Also, I could try to keep master's base stuck on the last -rc1 and also
append to master only linearly (no rebase, no reset).  But I'm not sure
if this will work for -mm all the time.  In theory it may work because
no bigger changes, especially infrastructure changes, should occur in
Linus' tree between -rc1 and final release.

Are there other ideas, wishes...?

> My DV device still has trouble just being recognized: no 
> device file, no sys info, bad results in async reads (e.g. EUID), unable to 
> interact with it. Is it because S100?

S100 shouldn't be a problem.  Well, I don't have an S100 device, but...
Juju fetches the bus info block always at S100.  In Linus' tree it also
fetches the rest of the ROM at S100 and uses higher speeds according to
the selfID based topology information (with code 3 interpreted as S800).
 In git master there is a conditional speed probe inserted between
fetching of the bus info block and reading the rest of the ROM, in order
to get the correct speed of 1394b Beta-mode connections and of nodes
with link slower than PHY.  (The speed probe is not performed if the bus
info block's link speed is the same or bigger than the selfID based
speed and we are sure that no Beta connection is in the way.)  Then, the
rest of the ROM is fetched at what was determined as best speed, like
with any other subsequent asynchronous requests.

I'm not 100% sure in which exact order the old and the new stack fetch
ROMs.  At least Juju fetches recursively, but I think there is also
recursion in the old stack.  A very buggy firmware might perhaps have
trouble with unexpected order of ROM access.

Also, some (old?) firmwares get into trouble if unexpected CSRs are
accessed.  This was a problem in the old stack before 2.6.15 with write
access to CSR_BROADCAST_CHANNEL.  But the new stack doesn't do such
things in the first place, unless I'm missing something.

One thing that only the old stack does and that we should add to Juju is
to send a resume packet once to each bus, to wake up any auto-suspended
PHYs.  However this is apparently not what you need, because the node
would be invisible at the PHY level if it had its PHY suspended.  I.e.
it wouldn't even send a selfID.  The resume packet feature was added to
the old stack in 2.6.15, notably for Motorola cable receivers.

Of course one big difference of Juju is the bus management code.  Hence
it generates bus resets on different occasions than the old stack.

Maybe the async transactions (already in ROM reading?) trip over bus
resets.  The fw-sbp2 driver probe, i.e. SBP-2 login and SCSI inquiry,
definitely has trouble in this department.  The old sbp2 has problems
there too but IME less than fw-sbp2.
-- 
Stefan Richter
-=====-=-=== -==- =-==-
http://arcgraph.de/sr/



