Subject: Re: selfid in bus reset behavior in ohci1394
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20021126024843.GI533@phunnypharm.org>
References: <1038277151.19637.192.camel@kino.dennedy.org>
	 <20021126024843.GI533@phunnypharm.org>
Message-Id: <1038282166.19637.230.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov 25 19:52:02 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Mon, 2002-11-25 at 21:48, Ben Collins wrote:
> > 	SelfID received, but NodeID invalid
> 
> I think the general idea is that another reset should be coming down the
> pipe. We changed this part of the code recently to prevent reset storms
> from locking the machine up.

I see; I recall the recent thread. So, in my case, maybe that means
another bus reset did not actually occur?

I notice the old code simply delayed and re-fetched the node_id and
assumed it was good while the new code does not even retry. I just
re-added this single retry while keeping the subsequent failure test,
and it helps for one of the devices that causes my problem. On the other
hand, my other device, which I have been using and seeing the problem
for a long time continues to cause my problem (0 nodecount) regardless
of any changes in this area.

Now, I just did another test with nodemgr disabled, and the problem goes
away completely used in conjunction with a retry and a failure test with
the jump target as it currently is near the bottom.

Time to investigate nodemgr interaction....






