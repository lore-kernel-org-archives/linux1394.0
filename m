From: Jonathan Woithe <jwoithe@localhost>
Message-Id: <200602080450.k184o5OC011317@auster.physics.adelaide.edu.au>
Subject: Re: options for mlock/setscheduler
In-Reply-To: <20060208042939.1744E134F2@sc8-sf-spam2.sourceforge.net> from "linux1394-devel-request@lists.sourceforge.net" at Feb 07, 2006 08:28:32 PM
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb  7 20:49:24 2006
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jonathan Woithe <jwoithe@localhost>, tgriggs@key.net

Hi Travis

> It's like I want fine grained permissions that say "yes, this program is
> allowed to run one of its threads at realtime priority with memory
> locking."

You might like to consider using set_rlimits, a small utility I wrote to
grant these sorts of privileges to selected programs run by selected users. 
Audio work was my main motivation, but from your email I suspect it will
probably do what you want.  You can find it at

  http://www.physics.adelaide.edu.au/~jwoithe/set_rlimits-1.2.0.tgz

There's fairly complete documentation included - see README and the manpage.
It allows you to specify the maximum realtime, nice and mlock limits for
programs as run by different users and/or groups.  The only real requirement
is a 2.6.12 kernel or later (since that's when the realtime limits were 
introduced).  After setting up the configuration file (/etc/set_rlimits.conf)
simply do

  set_rlimits your_program arg1 arg2 ...

to run it.

Alternatively you may like to use the code ideas from set_rlimits to give
your program the native ability to manipulate priority limits and the like. 
However, to do so means your program must run setuid which for a GUI program
- even one which relinquishes privilege early - is not regarded as a wise
thing to do.

Yet another alternative is to configure PAM (or login on a PAM-less system)
to grant elevated realtime/mlock resource limits to your user.  IMHO there
are problems with this (which is why I wrote set_rlimits):

 * not every system runs PAM (eg: Slackware)

 * PAM (and login) grants the elevated limits for *all* programs run by that
   user.  set_rlimits works on a program-by-program basis, with the
   possibility of having different limits for different programs and/or
   users.

 * at least up to a few months back you still had to patch PAM or login so
   they could control the new limits added in kernel 2.6.12.

Regards
  jonathan



