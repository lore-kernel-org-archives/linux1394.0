From: Olaf Hering <olh@suse.de>
Subject: Re: shared drive from another node
Message-ID: <20030610140753.GB20936@suse.de>
References: <20030610113734.GA9053@suse.de> <20030610122920.GI3282@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20030610122920.GI3282@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jun 10 07:08:10 2003
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

 On Tue, Jun 10, Ben Collins wrote:

> On Tue, Jun 10, 2003 at 01:37:34PM +0200, Olaf Hering wrote:
> > Hi,
> > 
> > I have one drive on my workstation and a direct cable between it and
> > another Mac. 
> > To my surprise, the other Mac sees my local drive, but can not access
> > it. A hotplug event for the remote drive is triggered.
> > Is that a feature or a bug?
> 
> > Node[02:1023]  GUID[00010410100036e0]:
> >   Vendor ID: `"DViCO" ' [0x000104]
> >   Capabilities: 0x0083c0
> >   Bus Options:
> >     IRMC(0) CMC(0) ISC(0) BMC(0) PMC(0) GEN(0)
> >     LSPD(2) MAX_REC(2048) CYC_CLK_ACC(255)
> >   Unit Directory 0:
> >     Vendor/Model ID: "DViCO"  [000104] / MOMOBAY CX-1 [001010]
> >     Software Specifier ID: 00609e
> >     Software Version: 010483
> >     Driver: SBP2 Driver
> >     Length (in quads): 7
> 
> The device is claimed by SBP-2 on this host. If you want to sure it to
> the other, you'll need to unload sbp2. If you want both of them to
> access it (could be dangerous unless you know what you are doing) you
> can set sbp2_exclusive_login=0 for the sbp2 modules. This assumes your
> drive supports multiple logins.

That fixed it, thanks.

Would that 'sbp2_exclusive_login=0' work ok for read-only access, is it
only dangerous with write access?
Who handles the sharing, harware or software?


Gruss Olaf

-- 
USB is for mice, FireWire is for men!



