Subject: Re: SMP issues, solid hang
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <1087158660.7202.3.camel@eclerk.csail.mit.edu>
References: <1086994479.5940.19.camel@eclerk.csail.mit.edu>
	 <1087054089.2390.33.camel@kino.dennedy.org>
	 <1087158660.7202.3.camel@eclerk.csail.mit.edu>
Message-Id: <1087161342.30346.6.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jun 13 14:18:36 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jonathan Wolfe <jwolfe@graphics.csail.mit.edu>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Sun, 2004-06-13 at 16:31, Jonathan Wolfe wrote:
> My version of coriander (0.99) never worked with video1394 and I thought
> it was because I have a cheap little webcam.. I upgraded to coriander
> 1.0pre3 just now and video1394 works great on my SMP system.  I wonder
> if you would get solid hangs also if you attempted some video capture
> and switching modes under raw1394..

It would not surprise me as there is another bug report, which I have
reproduced, that I believe is not SMP specific, but related to stopping
and starting DV capture rapidly. This pattern might be similar to that
of switching video modes with coriander as I believe it must restart the
capture engine. Later, when I am more willing to suffer a lockup, I will
test it. Then, to start debugging :-/
 





