From: Jonathan Woithe <jwoithe@localhost>
Message-Id: <200606230116.k5N1GXqV009862@auster.physics.adelaide.edu.au>
Subject: Re: [linux-audio-dev] Re: [Freebob-devel] [REQUEST] test the
Date: Fri, 23 Jun 2006 10:46:33 +0930 (CST)
In-Reply-To: <1151024127.17952.28.camel@mindpipe> from "Lee Revell" at Jun 22,
	2006 08:55:26 PM
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Lee Revell <rlrevell@joe-job.com>
Cc: jackit-devel@lists.sourceforge.net, freebob-devel@lists.sourceforge.net, linux1394-devel@lists.sourceforge.net, The Linux Audio Developers' Mailing List <linux-audio-dev@music.columbia.edu>, Jonathan Woithe <jwoithe@localhost>

> On Fri, 2006-06-23 at 10:19 +0930, Jonathan Woithe wrote:
> > At the time I ran the tests there were no other usermode processes
> > running at any RT priority.  Only the latency analyser itself and the
> > ieee stress tester had elevated RT priorities.  Also the system hasn't
> > had priorities of kernel things tuned on startup - the system is a
> > bog-standard 2.6.16-rt25 running as booted. 
> 
> In the -rt kernel IRQ handlers run as user processes with realtime
> priority.  You have to use ps to check.

I see.  I'll check.  Note that in this case I haven't done any tuning, so
the priorities of the kernel IRQ handlers will be whatever an RT kernel sets
them to by default.

Regards
  jonathan



