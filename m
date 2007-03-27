Message-ID: <46094186.4010306@s5r6.in-berlin.de>
Date: Tue, 27 Mar 2007 18:08:38 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: raw1394 on juju
References: <m3vehc6b2b.fsf@dinky.bitplanet.net>		<45F11BD7.5010406@jenoptik.com>	<59ad55d30703090946g135ec790td9316faf2c4b1fc9@mail.gmail.com>
	<46092476.3020305@jenoptik.com>
In-Reply-To: <46092476.3020305@jenoptik.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Christian Steineck <christian.steineck@jenoptik.com>
Cc: linux1394-devel@lists.sourceforge.net

Christian Steineck wrote:
> i have got a test system now for trying your libraw1394 compatibility 
> layer. First here are the system specifications:
> 
> - Linux Kernel 2.6.20.1 with 1394 patchset from 
> http://me.in-berlin.de/~s5r6/linux1394/updates/2.6.20.y/
> - libraw 1.2.1 with patch which was attached to the list by you (had to 
> comment out "create.tags=FW_CDEV_ISO_CONTEXT_MATCH_ALL_TAGS" in function 
> " raw1394_iso_recv_init" to compile it against the current juju headers)

Perhaps one thing to note would be the version number of the patchkit,
so that I could give Kristian an idea what kind of software you run
there. :-)  Or better yet, do a "bzcat your_copy_of_the_patch.bz2 | grep
'firewire:' | head".  If you used the quilt variant, then it's "grep
'firewire:' patches/series | tail".

I hope Kristian and I can find some kind of release management for
kernel patches /and/ library patches (or library tarballs).  And maybe I
really should stop to provide backports.  At least for dedicated test
boxes, current 2.6.21-rc is already OK.
-- 
Stefan Richter
-=====-=-=== --== ==-==
http://arcgraph.de/sr/



