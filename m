From: Ben Collins <bcollins@debian.org>
Subject: Re: [PATCH] Link Fragmentation support for eth1394
Message-ID: <20030509142139.GT679@phunnypharm.org>
References: <A11077E28200D51182EA00D0B775525306A57DD2@xin02.india.hp.com>
Mime-Version: 1.0
In-Reply-To: <A11077E28200D51182EA00D0B775525306A57DD2@xin02.india.hp.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri May  9 07:55:09 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "KR,RAMAPRASAD (HP-India,ex2)" <ramaprasad.kr@hp.com>
Cc: 'Steve Kinneberg' <kinnebergsteve@acmsystems.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>, 'Ramanathan' <rajamd@india.hp.com>

On Fri, May 09, 2003 at 08:05:25PM +0530, KR,RAMAPRASAD (HP-India,ex2) wrote:
> Hi Ben,
> 
> > 
> > I'd like to see the eth1394 driver add it's own IP/1394 unit directory
> > to whatever host it is using. Putting things like this in OHCI-1394 is
> > not the proper thing to do since ohci1394 by itself is not IP/1394
> > capable. Loading eth1394 should enable this unit-directory.
> > 
> 
> Yes, that would be the correct (and should be the final) solution to the 
> problem. We tried that out to see if it works. I feel in the current 
> code-base there's no generic config-rom manipulation API which allows 
> a driver to do something like:
>   get host's config-rom
>   add unit-directory
>   add textual leaf
>   ....
>   update host's config-rom.

We had something like this at one time, but it never matured enough to
be included. I forget who had done it, but maybe they'll pipe up on the
list.

At one time, I was doing an entire P1212 implementation for inclusion,
but that fell fatal to time constraints.

What I would really like to see is a P1212 parser/generator built into
the kernel, so the nodemgr could use it for probe, and the same engine
would be used by drivers to register/unregister unit directories. Other
good examples would be a simulated SBP-2 device driver, or simulated
DV device driver.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



