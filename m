From: Bill Fink <billfink@mindspring.com>
Subject: Re: Firewire on LinuxPPC
Message-Id: <20030529211156.1d4ae5cc.billfink@mindspring.com>
In-Reply-To: <Pine.LNX.4.53.0305291633080.640@nemesis.cs.yorku.ca>
References: <Pine.LNX.4.53.0305291633080.640@nemesis.cs.yorku.ca>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu May 29 18:13:01 2003
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Hogue <hogue@cs.yorku.ca>
Cc: linux1394-devel@lists.sourceforge.net

Hi Andrew,

On Thu, 29 May 2003, Andrew Hogue wrote:

> I just wanted to know the status of the firewire support on the PPC
> versions of Linux?  Is Debian 3.0 the best distribution for PPC?
> 
> Does dc1394 work on the PPC properly?

sbp2 works fine on PPC for supporting FireWire disks.  dv1394 for
viewing/capturing DV from camcorder (or video converter such as I
use) had also been working fine, but more recent versions are broken,
probably due to endianness issues (the last working version was from
SVN release 739).  I don't have a digital camera so I don't know
about dc1394.  And I haven't tried eth1394 yet.

						-Bill



