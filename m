From: Ben Collins <bcollins@debian.org>
Subject: Re: possible bug in hpsbpkt_thread
Message-ID: <20040615005024.GA4956@phunnypharm.org>
References: <1087188341.1787.15.camel@localhost> <20040614142002.GC2150@phunnypharm.org> <1087260720.1579.11.camel@localhost>
Mime-Version: 1.0
In-Reply-To: <1087260720.1579.11.camel@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jun 14 18:14:28 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Konrath <ben@bagu.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Mon, Jun 14, 2004 at 08:52:00PM -0400, Ben Konrath wrote:
> On Mon, 2004-06-14 at 10:20, Ben Collins wrote:
> > On Mon, Jun 14, 2004 at 12:45:42AM -0400, Ben Konrath wrote:
> > > Hi all,
> > > 
> > > I was doing some heavy I/O on my firewire drive when the ieee1394
> > > connection bailed on me. Here is the output:
> > 
> > Kernel version of ieee1394 revision info would be nice.
> 
> Doh! Sorry it was late. I am using a vanilla 2.6.6 kernel. If you want
> anymore info, just let me know. If it happens again, do you want the
> output again?

Try 2.6.7-rc latest, or get the trunk from linux1394.org and replace
drivers/ieee1394/

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



