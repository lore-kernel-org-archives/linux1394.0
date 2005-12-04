From: Wolfgang Pfeiffer <roto@gmx.net>
Subject: Re: [PATCH] ieee1394: write broadcast_channel only to select nodes (fixes device recognition)
Message-ID: <20051204172417.GB3188@localhost>
References: <200512041238.jB4CbxFV032049@einhorn.in-berlin.de> <20051204172033.GA3188@localhost>
MIME-Version: 1.0
In-Reply-To: <20051204172033.GA3188@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Dec  4 09:25:01 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Kurt Konolige <konolige@AI.SRI.COM>, Jody McIntyre <scjody@modernduck.com>, Andrew Morton <akpm@osdl.org>

On Sun, Dec 04, 2005 at 06:20:33PM +0100, Wolfgang Pfeiffer wrote:
> BINGO! Stefan :)
> 
> On Sun, Dec 04, 2005 at 01:36:37PM +0100, Stefan Richter wrote:
> > ieee1394: write broadcast_channel only to select nodes (fixes device recognition)
> > 
> > Some old 1394-1995 SBP-2 bridges would hang if they received a broadcast write
> > request to BROADCAST_CHANNEL before the config ROM was read.  Affected devices
> > include Datafab MD2-FW2 2.5" HDD and SmartDisk VST FWCDRW-V8 portable CD writer.
> > The write request is now directed to specific nodes instead of being broadcast
> > to all nodes at once, and it is only performed if a previous read request at
> > this register succeeded.
> > 
> > Fixes an old interoperability problem which was perceived as a 2.6.14-specific
> > regression: http://marc.theaimsgroup.com/?t=113190586800003
> > 
> > Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> > 
> > ---
> > Wolfgang and Kurt, could you test this patch?
> 
> Yes. I patched nodemgr.c, installed the new resulting modules, and
> everything seems being fine here ... :) 
> 
> I even shut down the machine completely, waited about 2 minutes,
> rebooted, switched on the Firewire disk, and TA-TA, TA-TA, the disk
> was automounted by Gnome when I logged into the latter .. IIRC.


I *think* it was GNOME, that automatically mounted the FW disk .... 

Best Regards
Wolfgang

-- 
Wolfgang Pfeiffer
http://profiles.yahoo.com/wolfgangpfeiffer

Key ID: E3037113
Key fingerprint = A8CA 9D8C 54C4 4CC1 0B26  AA3C 9108 FB42 E303 7113



