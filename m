Subject: Re: SMP issues, solid hang
From: Jonathan Wolfe <jwolfe@graphics.csail.mit.edu>
In-Reply-To: <1087054089.2390.33.camel@kino.dennedy.org>
References: <1086994479.5940.19.camel@eclerk.csail.mit.edu>
	 <1087054089.2390.33.camel@kino.dennedy.org>
Message-Id: <1087158660.7202.3.camel@eclerk.csail.mit.edu>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jun 13 13:32:14 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

My version of coriander (0.99) never worked with video1394 and I thought
it was because I have a cheap little webcam.. I upgraded to coriander
1.0pre3 just now and video1394 works great on my SMP system.  I wonder
if you would get solid hangs also if you attempted some video capture
and switching modes under raw1394..

On Sat, 2004-06-12 at 11:28, Dan Dennedy wrote:
> On Fri, 2004-06-11 at 18:54, Jonathan Wolfe wrote:
> > Still trying to track down some SMP issues.. I get a solid hang
> > switching video modes in Coriander, works fine with 1 processor.  The
> > latest I tried was 2.6.7-rc2, the same thing has been happening since
> > 2.4.21.
> 
> I use an SMP system with digital camera and coriander. I mainly still
> use kernel 2.4.22, and I can switch video modes just fine. Are you using
> video1394 or raw1394 for capture? I use video1394 almost exclusively as
> do most folks using digital camera applications.
> 




