From: Arne Caspari <arnem@informatik.uni-bremen.de>
Subject: Re: raw1394 bandwidth allocation
Message-ID: <20040204085633.GB14732@localhost>
Reply-To: linux1394 devel <linux1394-devel@lists.sourceforge.net>
References: <20040203083815.GA29630@localhost> <200402032228.i13MSDI4013670@einhorn.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200402032228.i13MSDI4013670@einhorn.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb  4 00:57:16 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394 devel <linux1394-devel@lists.sourceforge.net>

Reply to the mail from Stefan Richter (stefanr@s5r6.in-berlin.de):

> On  3 Feb, Arne Caspari wrote:
> >   1) There can be situations where the application is not able to
> >      reclaim resources in time. It could be swapped out, [...]
> 
> Is it possible to mark processes non-swappable under vanilla Linux?

Sure enough this can only be done by root. Not desirable, is it?

Also it would require interaction of the application developer and this is what I want to avoid.

Finally in my case the whole process may allocate some 100 megabytes since it copes with streaming 
video and image data. Try to lock this :-)

Beside that, mlockall() is the function you are looking for.


 -Arne






