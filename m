Subject: Re: Arrggghhh!
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <1056675655.729.26.camel@lappy2.localdomain>
References: <1056675655.729.26.camel@lappy2.localdomain>
Message-Id: <1056722454.22429.46.camel@dan>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jun 27 07:08:08 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: tal <tal@vextech.net>
Cc: linux1394-devel@lists.sourceforge.net

On Thu, 2003-06-26 at 21:00, tal wrote:
> Two weeks ago I had no problems capturing from a camera, and using a dvd
> burner. Not now though. E.g. Kino tells me there's no camera attached,
> or it's powered off. Going back to basics with gscanbus I get:

> Reading the archives implies I should be using a later kernel. Well, I
> was on 2.4.21 with the preempt patch. In desperation I've resorted to a
> vanilla 2.4.21. Same results. I've also tried a few -pre and -rc patches
> on 2.4.20. Still no joy.
> 

Recent versions are not working correctly with my DV camera. The DV
camera tries to become root (it is cycle master capable), but linux1394
nodemgr sees that it is not fully IRM, and it issues a bus reset from
which it loops and never recovers. I'll have to test this again when I
get a chance and see what can be done. Maybe the same thing is
happenning for you. This results in an error in dmesg of "The root node
is not cycle master capable" Another developer submitted a patch to our
Subversion 3 days ago that affects this piece of code; so I definitely
need to retest.








