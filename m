Message-ID: <47911061.1020705@s5r6.in-berlin.de>
Date: Fri, 18 Jan 2008 21:47:29 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: current fw-sbp2 stability
References: <478D49F6.6000201@s5r6.in-berlin.de> <4791083D.2080203@redhat.com>
In-Reply-To: <4791083D.2080203@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jarod Wilson wrote:
> Stefan Richter wrote:
>>   - fw-sbp2 can't login to a very old CD-R/W of mine (when I tested
>>     last time).
> 
> So it sounds like we've traced the root cause of this to a very low management
> orb timeout value in the fw-sbp2 code -- its only 2 seconds, vs. 20 seconds in
> the sbp2 code. Some discussion on it today in the RH bugzilla:
> 
> https://bugzilla.redhat.com/show_bug.cgi?id=238606
> 
> Both stacks should ultimately handle the mgt_ORB_timeout value (if present) in
> each device's config rom, but for a short-term fw-sbp2 fix, we could simply
> slap an extra zero onto SPB2_ORB_TIMEOUT to give it the same value as the old
> stack.

Or multiply it by ten if it is for a login ORB.

2s should be fine for reconnect; sbp2 uses 1s there.
logout should also have at most 2s timeout, better 1s.

...
> I think its about time I get a bugzilla.kernel.org account set up and add
> myself to the cc on some of these...

When you got an account there, you can also take
drivers_ieee1394@kernel-bugs.osdl.org onto your watch list if you like
to get spammed when component IEEE1394 gets a new bug.

>>   - When an Apple PC boots from a FireWire disk, the OpenFirmware is
>>     already logged in but does apparently not log out after it loaded
>>     the kernel image.  When then the fw-sbp2 logs in, the target may
>>     deny access.  Has been observed with Momobay CX-1; other firmwares
>>     are more forgiving.
...
> Want to file a bug somewhere for this one too?

It's on the ToDo list at wiki.linux1394.org, this should suffice.
To solve this, one needs an affected device for hands-on experiments.
(I've got the CX-1.)

...
>>   - not directly SBP-2 related:  fw-core unable to read the config
>>     ROM: https://bugzilla.redhat.com/show_bug.cgi?id=238606 (see later
>>     comments from Will Woods).  I got a similar report about a FireWire
>>     scanner.
> 
> I've seen this one a few times, I think its next on my own list of things to
> focus on.

Simple step to start with:  Add printk()s to show for what reason the
read request failed, and dump everything what was read up until the failure.
-- 
Stefan Richter
-=====-==--- ---= =--=-
http://arcgraph.de/sr/



