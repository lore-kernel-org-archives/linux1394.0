From: Ben Collins <bcollins@debian.org>
Subject: Re: Persistent devices using nodemgr with driver support
Message-ID: <20040215171851.GA1990@phunnypharm.org>
References: <200402150215.i1F2FF37027559@einhorn.in-berlin.de> <1076864618.3848.439.camel@dell.kberg.us>
Mime-Version: 1.0
In-Reply-To: <1076864618.3848.439.camel@dell.kberg.us>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb 15 09:34:00 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: 
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

On Sun, Feb 15, 2004 at 09:03:38AM -0800, Steve Kinneberg wrote:
> On Sat, 2004-02-14 at 18:17, Stefan Richter wrote:
> > On 14 Feb, Steve Kinneberg wrote:
> > > Would this limbo host be able to support more than 62 detached devices? 
> > > I think that it would have to support 62 times the number of physical
> > > hosts in the system.  Either that, or you would have to have one limbo
> > > host for each physical host.
> > 
> > The number of hosts (i.e. host bus adapters) is dynamic. Hence
> > the total number of possible "nodes in limbo" is dynamic too.
> > Moreover, much more than 62 individual nodes could be attached to
> > and detached from a bus over time.

Well, the limbo host is kind of pointless. I don't think I'll be able to
relocate nodes to a new host, we will have to only support same-host
connect/disconnect. Problem is caused by not being easy to re-parent a
device under the device layer.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



