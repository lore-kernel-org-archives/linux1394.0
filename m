From: Jonathan Woithe <jwoithe@localhost>
Message-Id: <201005231222.o4NCMjML023513@mercury.physics.adelaide.edu.au>
Subject: Re: Removal schedule of the ieee1394 kernel drivers
Date: Sun, 23 May 2010 21:52:45 +0930 (CST)
In-Reply-To: <mailman.442284.1274556958.5237.linux1394-devel@lists.sourceforge.net>
	from "linux1394-devel-request@lists.sourceforge.net" at May 22,
	2010 07:35:58 PM
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: peter@stuge.se, Jonathan Woithe <jwoithe@localhost>

> > not everyone of the FFADO developers has to.  :-)
> 
> Yep! My point is merely that progress would be faster if they were.

Sure it would - assuming that we all had the time to spend debugging obscure
issues in the interaction with ffado, libraw1394 and the new kernel stack.
Unfortunately I don't, as per my previous email.

> I'm also not saying it's a matter of writing code, bug reports to get
> distributions up to date on dependencies could just as well be key.
> Still, someone needs to do it. I wouldn't spend any time on legacy.

Well, that's your choice and in principle I even agree with it.  However, in
my case the reality was that I didn't have that choice.  For most of the
past 12 months ffado has not been reliable under the new stack according to
the reports I kept seeing.  I needed a reliable platform to allow continued
driver development; due to time constraints, if new code failed I needed to
know unambigiously that it was the new code rather than some issue with the
new kernel stack.  I didn't have the time to get involved in debugging the
new stack and/or libraw1394.  While the new stack was broken with respect to
this I simply could not afford to make the switch.

Anyway, this is getting a bit OT.  I'm going to leave it at that.

Regards
  jonathan



