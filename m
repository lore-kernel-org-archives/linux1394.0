From: Ben Collins <bcollins@debian.org>
Subject: Re: [PATCH] nodemgr may miss changed ROM of a 1394-1995 device
Message-ID: <20050625215735.GI30169@phunnypharm.org>
References: <200506252152.j5PLqVMV012561@einhorn.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200506252152.j5PLqVMV012561@einhorn.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jun 25 14:58:05 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Sat, Jun 25, 2005 at 11:52:29PM +0200, Stefan Richter wrote:
> I wrote:
> > According to 1394a section 8.3.2.5.4, 1394-1995 devices show always
> > a ROM generation of 0. Nodemgr mistakes that for a ROM that did not
> > change upon last bus reset. Nodemgr should re-probe a device if
> > busopt.generation == 0.
> 
> This seems to affect quite many devices, even ones that are supposed to
> be 1394a-2000 compliant. So with this patch we get much more traffic due
> to nodemgr_update_node().
> 
> But please evaluate the specification. Devices that comply to 1394a-2000
> and may ever change their ROM must set a ROM generation of 0x2...0xf.
> Devices that comply to 1394a-2000 and never change their ROM must set a
> generation of 0x1. In case of generation == 0x0, we cannot assume that
> the ROM did not change.

Then maybe we need something more. Possibly, the nodemgr in cases where it
does reread the rom because of being 0x0, it should read the new rom to a
tmp place, and then compare it to the old rom it read last time. Only
then, if things really did change, should it cause reprobes of protocol
drivers.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
SwissDisk  - http://www.swissdisk.com/



