Message-Id: <200402011135.i11BZb20031850@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: raw1394 bandwidth allocation
In-Reply-To: <401CD669.5070901@informatik.uni-bremen.de>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb  1 03:36:06 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On  1 Feb, Arne Caspari wrote:
[react on bus reset within 1 second]
> While you can easily achieve this in the module, it is impossible for 
> the application. Not only it has to make sure it is not busy for more 
> than a second for another task - it can also be suspended on user 
> request.

Plain Linux is no real time OS. It is very propable but still not
guaranteed that the kernel handles a bus reset within 1s, is it?
Furthermore, if there are latency restrictions in the application,
why not consequently implement the application program in a way
that it tries to fulfil the restrictions? (IOW have a bus reset
handler that preempts other processing.)

Also, if the user suspends the application program --- or
terminates it irregularly --- he better knows what he does and
how to recover the application.

And regarding buggy applications that hang or crash: This looks
like quite a weak reason to put application functionality into
the kernel just for user's comfort. :-)
-- 
Stefan Richter
-=====-=-=-- --=- ----=
http://arcgraph.de/sr/




