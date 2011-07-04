Date: Mon, 4 Jul 2011 08:55:03 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: ohci: skip soft reset retries after card
	ejection
Message-ID: <20110704085503.4d2fce9e@stein>
In-Reply-To: <CADmzSSh2eJNdMqSZiPceOg_G2nSFrWe0pA2mZ6MfZkNn_Fy7AA@mail.gmail.com>
References: <CADmzSSj4ky4g0MPMJwi0TZAkvC+7NpJswwUdxuLHsTvzFOgJ8Q@mail.gmail.com>
	<20110703165932.624c9fcf@stein> <20110703173926.2bfa60b8@stein>
	<CADmzSSh2eJNdMqSZiPceOg_G2nSFrWe0pA2mZ6MfZkNn_Fy7AA@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Carl Karsten <carl@personnelware.com>
Cc: linux1394-devel@lists.sourceforge.net

On Jul 03 Carl Karsten wrote:
> Is this in a public repo I can clone?

Not yet; but you can save this and
http://user.in-berlin.de/~s5r6/linux1394/pending/1281-firewire-ohci-reduce-potential-context_stop-latency.patch
http://user.in-berlin.de/~s5r6/linux1394/pending/1299-firewire-ohci-fix-phy-reg-access-after-card-ejection.patch
and apply them with "git am".  All prior current firewire patches are
available in linux1394-2.6.git master at kernel.org, which is currently
based on 2.6.39-rc7.  If you want to use an older base, you can fetch
patches.tar.bz2 from http://user.in-berlin.de/~s5r6/linux1394/updates/ and
apply with "git quiltimport".
-- 
Stefan Richter
-=====-==-== -=== --=--
http://arcgraph.de/sr/



