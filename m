From: Olaf Hering <olh@suse.de>
Subject: Re: shared drive from another node
Message-ID: <20030610141904.GC20936@suse.de>
References: <20030610113734.GA9053@suse.de> <20030610122920.GI3282@phunnypharm.org> <20030610140753.GB20936@suse.de> <20030610131512.GM3282@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20030610131512.GM3282@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jun 10 07:20:06 2003
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

 On Tue, Jun 10, Ben Collins wrote:

> > Would that 'sbp2_exclusive_login=0' work ok for read-only access, is it
> > only dangerous with write access?
> > Who handles the sharing, harware or software?
> 
> I would only use it with filesystems that support such access. I
> attempted it with ext2, and ext2 hit some assertions because of on-disk
> structures changing out from underneath of in-memory things. This was
> read-only still.

Makes sense.
> There are filesystems that support such sharing. Sharing has to be
> handled by the filesystem. Neither the hardware, nor the SBP-2 driver
> can know how the device is being used.

I meant, how is the drive shared to the other workstation.

drive ->|a
        |  other workstation
  -----<|b
 |
 |cable
 |
  ----->|c
        | my workstation

How does it get from 'a' to 'b', so it is visible on 'c'?
I assume thats part of the firewire spec?


Gruss Olaf

-- 
USB is for mice, FireWire is for men!



