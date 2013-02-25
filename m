Date: Mon, 25 Feb 2013 09:12:54 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: "BUG: scheduling while atomic" after "firewire-ohci: Register
	access failure" (was: Zorin failure)
Message-ID: <20130225091254.34f913b4@stein>
In-Reply-To: <20130208153000.36ec6ce9@stein>
References: <20130208153000.36ec6ce9@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Levi Peterson <petersonlevi88@gmail.com>

Forwarded from the list moderation queue:
> Date: Sat, 23 Feb 2013 22:20:10 -0800 (PST)
> From: Levi Peterson <petersonlevi88@yahoo.com>
> To: "linux1394-devel@lists.sf.net" <linux1394-devel@lists.sf.net>
> Subject: Kernel panic
> 
> Was running perfect. Did a second OS install of Zorin and upon reboot,
> gives me this message right after boot
> 
> Sent from Yahoo! Mail on Android

Attached screenshot was too big for the mailinglist; I resized it
and uploaded it to
https://bugzilla.kernel.org/attachment.cgi?id=94031

> Date: Sat, 23 Feb 2013 22:36:44 -0800 (PST)
> From: Levi Peterson <petersonlevi88@yahoo.com>
> To: "linux1394-devel@lists.sf.net" <linux1394-devel@lists.sf.net>
> Subject: Crash
> 
> I have no other choice but to conclude that Zorin is the reason for all
> this. I never had any problems whatsoever and tell I tried to install
> Zorin
> 
> Sent from Yahoo! Mail on Android

Screenshot uploaded to
https://bugzilla.kernel.org/attachment.cgi?id=94041

Whereas the four screenshots from earlier this month were from kernel
Zorin's 3.2.0-32-generic #51-Ubuntu, these two are from Zorin's
3.3.6-solusos #1.  Unfortunately the call traces are not complete so taht
I at least cannot tell what really happened there.  But the last panic
message (id=94041) does contain a register dump; maybe somebody on the
mailinglist can recognize something there.
-- 
Stefan Richter
-=====-===-= --=- ==--=
http://arcgraph.de/sr/



