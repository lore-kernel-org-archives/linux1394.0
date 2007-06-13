Message-ID: <466F92FC.501@s5r6.in-berlin.de>
Date: Wed, 13 Jun 2007 08:47:24 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: My initial juJu testing results
References: <200706122233.40989.dan@dennedy.org>
In-Reply-To: <200706122233.40989.dan@dennedy.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Dan Dennedy wrote:
> I am using the juju branch of the linux1394-2.6 git repo (2.6.21-rc3)

I didn't update the Juju branch anymore since it was pulled by Linus
before 2.6.21-rc1.  So there are already some updates in Linus' tree
which are not in the branch.
http://marc.info/?l=linux1394-devel&m=118030235629835
http://marc.info/?l=linux1394-devel&m=118069977017424
I renamed the branch to juju-historic now.  Or maybe I should just
delete it...

But the problems you noticed are most certainly still there.  Another
segfault with test-mpeg2 was also reported at
https://bugzilla.redhat.com/bugzilla/show_bug.cgi?id=240774
-- 
Stefan Richter
-=====-=-=== -==- -==-=
http://arcgraph.de/sr/



