From: Ben Collins <bcollins@debian.org>
Subject: Re: shared drive from another node
Message-ID: <20030610132255.GN3282@phunnypharm.org>
References: <20030610113734.GA9053@suse.de> <20030610122920.GI3282@phunnypharm.org> <20030610140753.GB20936@suse.de> <20030610131512.GM3282@phunnypharm.org> <20030610141904.GC20936@suse.de>
Mime-Version: 1.0
In-Reply-To: <20030610141904.GC20936@suse.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jun 10 07:21:07 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Olaf Hering <olh@suse.de>
Cc: linux1394-devel@lists.sourceforge.net

> I meant, how is the drive shared to the other workstation.
> 
> drive ->|a
>         |  other workstation
>   -----<|b
>  |
>  |cable
>  |
>   ----->|c
>         | my workstation
> 
> How does it get from 'a' to 'b', so it is visible on 'c'?
> I assume thats part of the firewire spec?

Yeah, that's just normal topology. The "b" host acts as sort of a
bridge.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



