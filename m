From: Dan Dennedy <dan@dennedy.org>
Subject: Re: [patch] replace modulo operation by branch in libraw1394
References: <4447D45A.90808@joow.be> <4447EC8F.1010003@s5r6.in-berlin.de> <4447FDD2.70806@gmx.net>
In-Reply-To: <4447FDD2.70806@gmx.net>
MIME-Version: 1.0
Message-Id: <200604210052.40948.dan@dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Apr 21 00:59:05 2006
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jens Maurer <Jens.Maurer@gmx.net>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, Pieter Palmers <pieterp@joow.be>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Thursday 20 April 2006 14:32, Jens Maurer wrote:
> Stefan Richter wrote:
> > How about a helper like this?
> >
> > /* more efficient than "i = (i + 1) % w" */
> > #define INCR_AND_WRAP(i, w) do {(i)++; if ((i) >= (w)) (i) = 0;} while
> > (0)
>
> I would rather suggest an inline function.  Macros that evaluate
> their arguments more than once are surprising.

As the maintainer, I would appreciate an updated patch using an inline 
function. Thanks.



