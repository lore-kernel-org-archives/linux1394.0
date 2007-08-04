Message-ID: <46B4ECDF.9080200@s5r6.in-berlin.de>
Date: Sat, 04 Aug 2007 23:17:19 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: linux1394-2.6.git maintenance note
References: <46ACE527.1060408@s5r6.in-berlin.de>
In-Reply-To: <46ACE527.1060408@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I wrote on 2007-07-29:
> A note to those who track kernel.org's linux1394-2.6.git:
> The linux1394 git repo's master branch has been rebuilt from scratch.
> It is now based on v2.6.23-rc1.

Instead of future messages of this sort to the list:

As a general rule, people who pull from linux1394-2.6.git should expect
a rebase after each -rc1 release from Linus; and a merge from Linus'
tree may happen whenever Linus pulled after a pull request from me.
(Just now I pulled v2.6.23-rc2 in.)  The master branch will basically
always be based on the latest tag found in linux1394-2.6.git/refs/tags.

Sometimes there will get patches to the Juju stack into
linux1394-2.6.git before Kristian reviewed them.  Such commits will be
amended or reverted as necessary after Kristian's review.
-- 
Stefan Richter
-=====-=-=== =--- --=--
http://arcgraph.de/sr/



