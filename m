From: Ben Collins <bcollins@debian.org>
Subject: Re: New sysfs features for ieee1394
Message-ID: <20040219190711.GR456@phunnypharm.org>
References: <20040219155737.GM456@phunnypharm.org> <1077209385.6384.57.camel@stevek.sncorp.intranet.com> <20040219182406.GP456@phunnypharm.org> <1077217361.6384.61.camel@stevek.sncorp.intranet.com>
Mime-Version: 1.0
In-Reply-To: <1077217361.6384.61.camel@stevek.sncorp.intranet.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 19 11:29:02 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Thu, Feb 19, 2004 at 11:02:41AM -0800, Steve Kinneberg wrote:
> On Thu, 2004-02-19 at 10:24, Ben Collins wrote:
> > > For the sbp2 case, would it be possible to make the sbp2 driver have
> > > more of a login on demand type operation?  What I'm thinking is that
> > > sbp2 briefly logs in to get the device characteristics for the SCSI
> > > layer, then logs back out.  When the SCSI layer sends a command to the
> > > device, sbp2 logs back in, performs the command, and logs back out. 
> > > When a partition is mounted or associated device node it opened, sbp2
> > > logs in and stays logged in until, the partition is unmounted or the
> > > device node is closed.  I had started looking into something like this
> > > very briefly and noticed that the SCSI code has a command (primarily for
> > > removable media drives I think) that could be used to determine when
> > > sbp2 should log in and stay logged in.
> > 
> > Don't think we can do this. When you register with the scsi layer, it
> > automatically causes a partition table read, and if we log out, nothing
> > guarantees that the partition table wont change before we try to access
> > the device for the first time.
> 
> Doesn't the same problem exist now for sbp2 drives that allow multiple
> logins?

Why contribute to the problem and make devices that only allow one login
have the same issues? Generally multiple logins are most useful for
read-only devices (like cd/dvd drivers). Anyone using it for wide usage
of read-write devices isn't going to be interested in your feature in
the least.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



