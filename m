Message-ID: <4623C47C.7060108@s5r6.in-berlin.de>
Date: Mon, 16 Apr 2007 20:46:20 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: 2.6.20.7/sbp2 Cannot suspend to disk
References: <3aa654a40704151734pc941680m74a29700ed9fb88b@mail.gmail.com>
In-Reply-To: <3aa654a40704151734pc941680m74a29700ed9fb88b@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Avuton Olrich <avuton@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net, Ben Collins <bcollins@debian.org>

Avuton Olrich wrote:
> Just for information, I got the following when trying to suspend after
> hooking up my drive.

That's a pity.  I hoped to have the 1394 subsystem's suspend/resume
issues fixed in Linux 2.6.21-rc1, but I tested the respective updates
only with APM-driven suspend to RAM, not with any other suspend method,
and only briefly on top of Linux 2.6.19, and not with any other upper
layer driver than sbp2.  The old test machine is back to its usual duty
as dust catcher but I plan to set up a newer machine for this kind of
tests RSN.

> From here on, I'll rmmod it prior to suspending.

Under 2.6.20.y and older you have to unload ohci1394 before suspend
anyway (and in many situations, any upper 1394 drivers like sbp2 before
ohci1394) because they don't resume properly.

BTW, in case if you wonder if you should try 2.6.21-rcX:  I believe it
won't help; the small changes in 2.6.21-rcX vs. 2.6.20 address only
resume issues, not the suspend phase.

> If anything is needed, please let me know; but as I said, it's just
> for information, it's not critical for me.

I saved a copy of your report, including .config and lspci output, for
when I am able to attempt to reproduce this.  Thanks.
-- 
Stefan Richter
-=====-=-=== -=-- =----
http://arcgraph.de/sr/



