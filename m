Message-ID: <4228DFBF.5000706@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: 1394a link layer with 1394b PHY and speed map
References: <B774920D825C2D4880A3C1B0D6EF941803472E77@ssdmx.ssd.fsi.com>
In-Reply-To: <B774920D825C2D4880A3C1B0D6EF941803472E77@ssdmx.ssd.fsi.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Mar  4 14:24:28 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Baker, Billy wrote:
 > Has anyone else run across this issue? I can certainly make
 > mods to the kernel module but wanted to hear what others had
 > to say first.

See also my posting from Feb. 26th 2004 (last year), subject "problem
with 1394b nodes". The speedmap as it is implemented and used now, does
not work correctly with 1394b nodes. It does by luck work for S800
nodes, but this more a coincidence. 1394 nodes with slower PHYs (e.g.
all POF or CAT5 PHYs) will not work with linux1394.

Manfred



