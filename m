Message-Id: <200402042111.i14LB5Sq011719@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: raw1394 bandwidth allocation
In-Reply-To: <20040204085633.GB14732@localhost>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb  4 13:12:37 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On  4 Feb, Arne Caspari wrote:
>> Is it possible to mark processes non-swappable under vanilla Linux?
> 
> Sure enough this can only be done by root. Not desirable, is it?

Indeed. Though if you go the route with a resource manager daemon,
this could perhaps be tolerable as a privileged process. This looks
still safer than kernel code, does it not?

> Also it would require interaction of the application developer and
> this is what I want to avoid.

You cannot put any real-time problem into the hand of developers
that do not understand RT problems and their solutions anyway.
Hence if you plan to write a library, you could not have any
portions in it that solve RT problems. You must shift all these
portions into the kernel (hardly acceptable for any high-level
stuff) or into ready-made stand-alone programs like this daemon.

> Finally in my case the whole process may allocate some 100 megabytes
> since it copes with streaming video and image data. Try to lock this :-)

I understand you can have both locked and unlocked pages in a
process. The event handler must steer clear from the big unlocked
memory chunk.
-- 
Stefan Richter
-=====-=-=-- --=- --=--
http://arcgraph.de/sr/




