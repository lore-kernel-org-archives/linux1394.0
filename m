Date: Tue, 19 Nov 2013 19:05:56 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: A question about DV in linux
Message-ID: <20131119190556.62ee412f@stein>
In-Reply-To: <CAKx5OMZob+uNS9kPpEs+P4hoZz7MLZLOxZLucDh84RKKpZTM3Q@mail.gmail.com>
References: <CAKx5OMZob+uNS9kPpEs+P4hoZz7MLZLOxZLucDh84RKKpZTM3Q@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Vladimir Romanov <blueboar2@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

On Nov 18 Vladimir Romanov wrote:
> Recently i am used dvgrab program, and it is working perfectly (well, there
> was a bug, but nevermind, it was fixed). So, i want to ask, is there a
> method to work in another direction - a have a grabbed .dv file, how can i
> sent it to my dv camcoder? For example, i want to save a video on tape, or
> send video through IEEE1394 to some other device?

Have a look at:
  https://ieee1394.wiki.kernel.org/index.php/Applications
  https://ieee1394.wiki.kernel.org/index.php/Utilities

Not sure whether you will find something there which fits your
purpose /and/ is still working with current kernels.  Some tools of this
sort might have been using special-purpose kernel interfaces which had
been removed from the kernel in later times.
-- 
Stefan Richter
-=====-===-= =-== =--==
http://arcgraph.de/sr/



