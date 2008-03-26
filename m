Message-ID: <27dd34e60803261017y20684fa2idf158d29184dc902@mail.gmail.com>
Date: Wed, 26 Mar 2008 10:17:47 -0700
From: "Dan Dennedy" <dan@dennedy.org>
Sender: ddennedy@gmail.com
Subject: Re: [PATCH] [libraw1394] Check for EINTR in loop_iterate
In-Reply-To: <47EA5BA2.9020704@southpole.se>
MIME-Version: 1.0
References: <47EA5BA2.9020704@southpole.se>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jonas Bonn <jonas@southpole.se>
Cc: linux1394-devel@lists.sourceforge.net

hmm

On Wed, Mar 26, 2008 at 7:20 AM, Jonas Bonn <jonas@southpole.se> wrote:
> The following concerns libraw1394:
>
>  The function raw1394_loop_iterate should check for EINTR if the read
>  primitive returns -1.  Failing to do so can cause things to get out of
>  sync as the req.tag will be returned on a subsequent call, AFTER the
>  memory it references has been recycled.

I am not yet denying it, but I am wondering why that problem has gone
undetected for literally years. Did something change in kernel to
allow this to happen? What kernel version(s) are you seeing this on?

>  Error sequence example:
>
>  raw1394_read:
>         declares raw1394_reqhandle "rh" locally
>         raw1394_read_start is called, rh is stored in "tag"
>  raw1394_loop_iterate:
>         read is interrupted, e.g. by SIGCHLD
>         returns
>  raw1394_read:
>         returns, thus freeing "rh"

Do you have a simple program that can reproduce the problem?

>  On subsequent read, raw1394_loop_iterate will get the previous "rh" in
>  req.tag; as this reqhandle is no longer valid, bad things may happen (I
>  was seeing a segfault).
>
>  The attached patch rectifies this and works for me.

One thing that worries me about the patch is the potential for a tight
busy loop on repeated returns of EINTR. Do you agree that it is a
valid concern?

-- 
+-DRD-+



