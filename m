Message-Id: <200402180018.i1I0IhDT011564@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [SVN-Commits] rev 1136 - trunk
In-Reply-To: <E1AtCuG-00025M-CU@bristol.phunnypharm.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 17 16:24:04 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sf.net>
To: linux1394-devel@lists.sf.net

On 17 Feb, SVN User wrote:
> +		/* Suspend any devices that are no longer connected */
[...]
> +			nodemgr_suspend_ne(ne);

The term 'suspend' is not so well fitting here IMO. Elsewhere in
the kernel and the Linux OS as well as throughout the IEEE 1394
spec, this term is usually associated with power management.
Readers of the source might head for wrong directions.
-- 
Stefan Richter
-=====-=-=-- --=- =--=-
http://arcgraph.de/sr/


