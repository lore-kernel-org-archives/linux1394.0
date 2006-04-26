Message-ID: <444FEA4D.202@gmx.net>
From: Jens Maurer <Jens.Maurer@gmx.net>
MIME-Version: 1.0
Subject: Re: [patch] replace modulo operation by branch in libraw1394
References: <4447D45A.90808@joow.be> <1145636040.21176.4.camel@grayson> <444D3A47.4050806@joow.be>
In-Reply-To: <444D3A47.4050806@joow.be>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 26 14:47:02 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: linux1394-devel@lists.sourceforge.net

Pieter Palmers wrote:
> The main issue is that these operations are in a highly active part of 
> the code, as they are executed for every packet sent or received.

> And as a third note: I think that every bit of extra performance that 
> can be obtained in a cross-platform way is worth the effort. If that 
> makes the code less readable, add some comment lines to explain the code.

Usually, a profiler-driven approach to performance optimization is
much more efficient in terms of developer time than just randomly
replacing expensive-looking instructions by cheaper ones.

"oprofile" is a very nice tool to provide system-level profiles that
tell you where the real CPU usage happens.  It is useful to focus
on these areas first.  I haven't seen a multiplication or division
executed 8000 times per second (max) to show up significantly on these
profiles, but general interrupt and memcpy overhead definitely is.

Jens Maurer




