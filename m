Subject: Re: [linux-audio-dev] Re: [Freebob-devel] [REQUEST] test the
From: Lee Revell <rlrevell@joe-job.com>
In-Reply-To: <200606230049.k5N0nuhw007732@auster.physics.adelaide.edu.au>
References: <200606230049.k5N0nuhw007732@auster.physics.adelaide.edu.au>
Date: Thu, 22 Jun 2006 20:55:26 -0400
Message-Id: <1151024127.17952.28.camel@mindpipe>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jonathan Woithe <jwoithe@localhost>
Cc: jackit-devel@lists.sourceforge.net, linux1394-devel@lists.sourceforge.net, The Linux Audio Developers' Mailing List <linux-audio-dev@music.columbia.edu>, freebob-devel@lists.sourceforge.net

On Fri, 2006-06-23 at 10:19 +0930, Jonathan Woithe wrote:
> At the time I ran the tests there were no other usermode processes
> running at any RT priority.  Only the latency analyser itself and the
> ieee stress tester had elevated RT priorities.  Also the system hasn't
> had priorities of kernel things tuned on startup - the system is a
> bog-standard 2.6.16-rt25 running as booted. 

In the -rt kernel IRQ handlers run as user processes with realtime
priority.  You have to use ps to check.

Lee




