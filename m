Message-ID: <AD3AFCD57EBBD411B23D0008C791789C0FE53334@elmer.westbrook.idexx.com>
From: "Beaulieu, David" <david-beaulieu@idexx.com>
Subject: RE: Minimum hardware for linux 1394/libraw1394/libavc1394
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 14 13:17:02 2002
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: 'Alan Perry' <alanp@snowmoose.com>, linux1394-devel@lists.sourceforge.net

>Are there any Windows tools for reading the config ROM, displaying bus
>topology, etc.?

I use a Dap Design FireSpy analyzer (Windows hosted software) which I 
think works great...it's around $4000-$5000 USD.

There's a sample project in the Win2000/XP DDK that illustrates how to
work with the 1394 stack under Windows...I worked with it for a while
and actually wrote an app around it for a custom camera but the Linux
stuff is *much* easier to work with.  I switched to Linux for good since
they broke the 1394diag.sys kernel mode driver in the transition from 
Win2000 SP2 to SP3.

Dave



