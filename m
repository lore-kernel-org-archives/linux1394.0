Message-ID: <439F2F66.7080205@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] sbp2: delete sbp2scsi_direction_table
References: <200512110149.jBB1nd0o003499@einhorn.in-berlin.de> <20051213040512.GQ19441@conscoop.ottawa.on.ca> <20051213155103.GV19441@conscoop.ottawa.on.ca>
In-Reply-To: <20051213155103.GV19441@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Dec 13 12:33:01 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: linux1394-devel@lists.sourceforge.net, Ben Collins <bcollins@debian.org>

Jody McIntyre wrote:
> Oh yeah, so you want this for 2.6.15 if possible, right?

Not for removal of the table, and not necessarily for the better data 
direction check --- if the SCSI fix for sd_init_command goes in in time. 
I will ask James et al how they plan to handle this.
-- 
Stefan Richter
-=====-=-=-= ==-- -==-=
http://arcgraph.de/sr/



