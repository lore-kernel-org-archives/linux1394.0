Subject: Re: Persistent devices using nodemgr with driver support
From: Steve Kinneberg <kberg@[66.93.44.164]>
In-Reply-To: <200402150215.i1F2FF37027559@einhorn.in-berlin.de>
References: <200402150215.i1F2FF37027559@einhorn.in-berlin.de>
Message-Id: <1076864618.3848.439.camel@dell.kberg.us>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb 15 09:07:02 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Ben Collins <bcollins@debian.org>, linux1394-devel@lists.sourceforge.net

On Sat, 2004-02-14 at 18:17, Stefan Richter wrote:
> On 14 Feb, Steve Kinneberg wrote:
> > Would this limbo host be able to support more than 62 detached devices? 
> > I think that it would have to support 62 times the number of physical
> > hosts in the system.  Either that, or you would have to have one limbo
> > host for each physical host.
> 
> The number of hosts (i.e. host bus adapters) is dynamic. Hence
> the total number of possible "nodes in limbo" is dynamic too.
> Moreover, much more than 62 individual nodes could be attached to
> and detached from a bus over time.

Maybe limbo hosts could be instantiated as the number of nodes that go
into limbo exceeds 62.

Another thing to keep in mind is that number of nodes in limbo cannot be
allowed to grow without bound.  I think it would also be dangerous to
depend on a user or some user space daemon to clean up the limbo
devices.





