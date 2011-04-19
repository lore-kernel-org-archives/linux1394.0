Date: Tue, 19 Apr 2011 20:07:34 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: ohci: optimize find_branch_descriptor()
Message-ID: <20110419200734.61ece193@stein>
In-Reply-To: <4DA3E933.4080502@ladisch.de>
References: <4DA3E933.4080502@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Committed to linux1394-2.6.git master:

Clemens Ladisch (3):
      firewire: ohci: do not start DMA contexts before link is enabled
      firewire: ohci: avoid separate DMA mapping for small AT payloads
      firewire: ohci: optimize find_branch_descriptor()

 drivers/firewire/ohci.c |   45 +++++++++++++++++++++++++++------------------
 1 files changed, 27 insertions(+), 18 deletions(-)

Thanks,
-- 
Stefan Richter
-=====-==-== -=-- =--==
http://arcgraph.de/sr/



