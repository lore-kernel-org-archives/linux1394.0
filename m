From: Ben Collins <bcollins@debian.org>
Subject: Re: 2.64+ Firewire sbp2 problem - Was: [2.6.7-mm1] Firewire sbp2 problem
Message-ID: <20040622000638.GA29346@phunnypharm.org>
References: <200406210125.23577.andre@eisenbach.com> <200406211659.24495.andre@eisenbach.com> <20040621230451.GA29103@phunnypharm.org> <200406211702.14960.andre@eisenbach.com>
Mime-Version: 1.0
In-Reply-To: <200406211702.14960.andre@eisenbach.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jun 21 17:36:00 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andre Eisenbach <andre@eisenbach.com>
Cc: Andrew Morton <akpm@osdl.org>, linux1394-devel@lists.sourceforge.net, linux-acpi@intel.com

On Mon, Jun 21, 2004 at 05:02:14PM -0700, Andre Eisenbach wrote:
> Am Montag 21 Juni 2004 16:04 schrieb Ben Collins:
> > I'm pretty sure this is an issue in ieee1394, but for the sake of
> > argument, can you try 2.6.3, but replace drivers/ieee1394 with the one
> > from 2.6.4? The ieee1394 changes between 2.6.3 and 2.6.4 are fairly
> > large, so if you could test like 2.6.3-test1... aswell, that would also
> > be helpful.
> 
> I remopiled 2.6.3 with the drivers/ieee1394 directory from 2.6.4 but I get:
> FATAL: Error inserting sbp2 
> (/lib/modules/2.6.3/kernel/drivers/ieee1394/sbp2.ko): Invalid module format
> when I try to insert the sbp2 module.

Are you sure you did a clean before recompiling those?

http://ftp.kernel.org/pub/linux/kernel/v2.6/testing/patch-2.6.3-rc1.bz2

-rc 2,3,4 are also there. You can apply this patch directly to 2.6.3
(you'll have to patch -R before applying -rc2 and such).

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



