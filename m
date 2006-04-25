From: Dan Dennedy <dan@dennedy.org>
Subject: Re: [patch] replace modulo operation by branch in libraw1394
References: <4447D45A.90808@joow.be> <200604210052.40948.dan@dennedy.org> <444D31DB.50804@joow.be>
In-Reply-To: <444D31DB.50804@joow.be>
MIME-Version: 1.0
Message-Id: <200604250818.00199.dan@dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr 25 08:26:10 2006
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Monday 24 April 2006 13:15, Pieter Palmers wrote:
> Dan Dennedy wrote:
> > On Thursday 20 April 2006 14:32, Jens Maurer wrote:
> >>Stefan Richter wrote:
> >>>How about a helper like this?
> >>>
> >>>/* more efficient than "i = (i + 1) % w" */
> >>>#define INCR_AND_WRAP(i, w) do {(i)++; if ((i) >= (w)) (i) = 0;} while
> >>>(0)
> >>
> >>I would rather suggest an inline function.  Macros that evaluate
> >>their arguments more than once are surprising.
> >
> > As the maintainer, I would appreciate an updated patch using an inline
> > function. Thanks.
>
> Compiler wise, what would be the best: "static inline" or "inline"? I
> recall reading somewhere that only the "static inline" versions are
> really inlined, but I don't recall the specifics.

Logically, I choose 'static' inline to make the symbol private. Inline alone 
should be enough to integrate the function's code into the caller in this 
file, but it also requires usage of an optimization switch/flag. The 'static' 
is also a hint to let the compiler not keep a standalone copy of the function 
if possible. This page is actually very readable: 
http://gcc.gnu.org/onlinedocs/gcc-4.0.0/gcc/Inline.html
I plan to use static inline when I merge the patch.



