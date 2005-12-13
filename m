From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: [PATCH] sbp2: delete sbp2scsi_direction_table
Message-ID: <20051213203930.GA19441@conscoop.ottawa.on.ca>
References: <200512110149.jBB1nd0o003499@einhorn.in-berlin.de> <20051213040512.GQ19441@conscoop.ottawa.on.ca> <20051213155103.GV19441@conscoop.ottawa.on.ca> <439F2F66.7080205@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <439F2F66.7080205@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Dec 13 12:42:04 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Ben Collins <bcollins@debian.org>

On Tue, Dec 13, 2005 at 09:30:30PM +0100, Stefan Richter wrote:
> 
> Not for removal of the table, and not necessarily for the better data 
> direction check --- if the SCSI fix for sd_init_command goes in in time. 
> I will ask James et al how they plan to handle this.

It's in his "scsi-rc-fixes-2.6" git tree, so hopefully Linus will pick
it up in time.

Cheers,
Jody

> -- 
> Stefan Richter
> -=====-=-=-= ==-- -==-=
> http://arcgraph.de/sr/

-- 



