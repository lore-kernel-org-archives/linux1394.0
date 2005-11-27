From: Wolfgang Pfeiffer <roto@gmx.net>
Subject: Re: Addendum III (Promised: the last one :) Re: [PPC] 2.6.14.1: Loading FireWire disk fails. [ ... ]"
Message-ID: <20051128030002.GC2899@localhost>
References: <20051113181401.GA3038@localhost> <20051126204300.GB2901@localhost> <20051126221454.GD2901@localhost> <4389C6EE.1070800@s5r6.in-berlin.de> <20051127171731.GA2899@localhost> <438A4476.9010601@s5r6.in-berlin.de>
MIME-Version: 1.0
In-Reply-To: <438A4476.9010601@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Nov 27 19:01:01 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Mon, Nov 28, 2005 at 12:42:46AM +0100, Stefan Richter wrote:

> 
> Wolfgang, could you do me another favor? Take the original sources of 
> Linux 2.6.14.x, open the file drivers/ieee1394/nodemgr.c in an editor, 
> go to the function nodemgr_do_irm_duties, enclose the lines
> >	hpsb_write(host, LOCAL_BUS | ALL_NODES, get_hpsb_generation(host),
> >		   (CSR_REGISTER_BASE | CSR_BROADCAST_CHANNEL),
> >		   &bc, sizeof(quadlet_t));
> in comment signs:
> >/*	hpsb_write(host, LOCAL_BUS | ALL_NODES, get_hpsb_generation(host),
> >		   (CSR_REGISTER_BASE | CSR_BROADCAST_CHANNEL),
> >		   &bc, sizeof(quadlet_t));
> >*/
> and recompile and reload the modules without the disable_irm parameter. 

           [ ... ]

> 
> BTW, what is the manufacturer and model of the disk enclosure? Do you 
> know what chips are in there?
> 


In short: I'll be back with answers around Wednesday this week ... :)

Until then

Best Regards
Wolfgang

-- 
Wolfgang Pfeiffer
http://profiles.yahoo.com/wolfgangpfeiffer

Key ID: E3037113
Key fingerprint = A8CA 9D8C 54C4 4CC1 0B26  AA3C 9108 FB42 E303 7113



