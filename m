Date: Mon, 9 Apr 2012 14:26:33 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: use module_pci_driver
Message-ID: <20120409142633.718209a8@stein>
In-Reply-To: <1333418821.18133.8.camel@phoenix>
References: <1333418821.18133.8.camel@phoenix>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Axel Lin <axel.lin@gmail.com>
Cc: Kristian Hoegsberg <krh@bitplanet.net>, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

On Apr 03 Axel Lin wrote:
> This patch converts the drivers in drivers/firewire/* to use module_pci_driver()
> macro which makes the code smaller and a bit simpler.

Committed to linux1394.git.  Thanks,
-- 
Stefan Richter
-=====-===-- -=-- -=--=
http://arcgraph.de/sr/



