From: Ben Collins <bcollins@debian.org>
Subject: Re: sbp2: initial bus scan gone
Message-ID: <20030427013934.GV2774@phunnypharm.org>
References: <200304270030.h3R0TxVO012036@hirsch.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200304270030.h3R0TxVO012036@hirsch.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Apr 26 18:58:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sun, Apr 27, 2003 at 02:30:29AM +0200, Stefan Richter wrote:
> I just tested the current sbp2 of the 2.4 branch and noticed that
> the initial SCSI bus scan is not performed anymore. This
> behaviour has been changed by the Rev 906 update. Bug or feature?

Currently it is a "consequence". Prior to 906, sbp2 could cause oopses
very frequently because it did not interface well with the limited
hotplug features of the scsi subsystem in 2.4.

To get around that, the new logic doesn't autoscan on sbp2 load, so you
need to use the infamous rescan-scsi-bus.sh scipt. I plan on trying to
fix this sometime soon, but for now it was better to get sbp2 stable.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



