From: Ben Collins <bcollins@debian.org>
Subject: Re: [PATCH] Link Fragmentation support for eth1394
Message-ID: <20030509133719.GO679@phunnypharm.org>
References: <A11077E28200D51182EA00D0B775525306A57DCE@xin02.india.hp.com>
Mime-Version: 1.0
In-Reply-To: <A11077E28200D51182EA00D0B775525306A57DCE@xin02.india.hp.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri May  9 07:10:05 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "KR,RAMAPRASAD (HP-India,ex2)" <ramaprasad.kr@hp.com>
Cc: 'Steve Kinneberg' <kinnebergsteve@acmsystems.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>, 'Ramanathan' <rajamd@india.hp.com>

> The attached patch file contains modifications to ohci1394.c to add the
> IP/1394 unit directory to the Config-Rom. And another change was
> required to make it work with XP (& Mac as well): while "registering
> our limits" by calling ether1394_register_limits(), we had to swap the
> quadlets which form the sender_unique_ID. These 2 changes were required
> to make it work with XP.

I'd like to see the eth1394 driver add it's own IP/1394 unit directory
to whatever host it is using. Putting things like this in OHCI-1394 is
not the proper thing to do since ohci1394 by itself is not IP/1394
capable. Loading eth1394 should enable this unit-directory.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



