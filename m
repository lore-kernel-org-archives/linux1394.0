From: Olaf Hering <olh@suse.de>
Subject: Re: Persistent devices using nodemgr with driver support
Message-ID: <20040214160249.GA21581@suse.de>
References: <20040214144201.GB594@phunnypharm.org> <20040214150724.GA3214@suse.de> <20040214154934.GC594@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20040214154934.GC594@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Feb 14 08:06:07 2004
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

 On Sat, Feb 14, Ben Collins wrote:

> On Sat, Feb 14, 2004 at 04:07:24PM +0100, Olaf Hering wrote:
> >  On Sat, Feb 14, Ben Collins wrote:
> > 
> > > I want to try to implement a way for device nodes to stay persistent
> > > after being disconnected, including ways for the drivers to support
> > > staying bound to such devices.
> > 
> > You mean /dev/sda2 should go and one will mount
> > /dev/ieee1394_sbp2-0001d20000038f29_p2 in the future? I'm all for it.
> > udev does that for you. Today.
> 
> No, that's not what I meant. I mean if you attach a disk, mount it, and
> then detach it, and reattach it, it will stay working.
> 
> I'm not talking about persistent naming, I'm talking about the data
> structures. Right now if you disconnect and reconnect an sbp2 device
> that is mounted, you have to unmount that stale mount reattach it, and
> then remount it.  That's not ideal, IMO.

yes, that sounds much better. I was confused by the 'device nodes'
above.
Go for it!

-- 
USB is for mice, FireWire is for men!

sUse lINUX ag, nÜRNBERG



