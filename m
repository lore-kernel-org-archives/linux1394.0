Date: Tue, 11 May 2010 15:05:18 -0400
From: Jay Fenlason <fenlason@redhat.com>
Subject: Re: Mysterious FCP request
Message-ID: <20100511190518.GB17282@redhat.com>
References: <20100511162835.GC11700@redhat.com>
	<4BE99F74.6000004@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <4BE99F74.6000004@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, May 11, 2010 at 08:18:28PM +0200, Stefan Richter wrote:
> Jay Fenlason wrote:
> > As soon as I allocate the FCP memmory area and modify my config rom, I
> > get a fcp request of 01ff31ff ffffffff from somewhere.  But there are
> > no devices on the FireWire bus, and I'm not running any other FireWire
> > apps.  Could they be from the firedtv driver?
> 
> firedtv only talks to nodes to which it is being bound to by the driver
> core, and that's only FireDTV devices (recognized by vendor ID etc. in
> the config ROM).
> 
> Is there an FCP-talking hald helper or the likes?

Only if it manages to not have /dev/fw* open whenever I do a lsof.

I'll keep looking.  For now, it's a mysterious mystery.

			-- JF



