Message-Id: <200402150215.i1F2FF37027559@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Persistent devices using nodemgr with driver support
In-Reply-To: <1076789037.3848.110.camel@dell.kberg.us>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Feb 14 18:19:03 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: 
Cc: bcollins@debian.org, linux1394-devel@lists.sourceforge.net

On 14 Feb, Steve Kinneberg wrote:
> Would this limbo host be able to support more than 62 detached devices? 
> I think that it would have to support 62 times the number of physical
> hosts in the system.  Either that, or you would have to have one limbo
> host for each physical host.

The number of hosts (i.e. host bus adapters) is dynamic. Hence
the total number of possible "nodes in limbo" is dynamic too.
Moreover, much more than 62 individual nodes could be attached to
and detached from a bus over time.
-- 
Stefan Richter
-=====-=-=-- --=- -====
http://arcgraph.de/sr/




