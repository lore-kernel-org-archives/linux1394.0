Message-ID: <469E93AF.3080202@s5r6.in-berlin.de>
Date: Thu, 19 Jul 2007 00:26:55 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [GIT PULL] FireWire updates
References: <tkrat.f5ba2b840fcda9e5@s5r6.in-berlin.de>
In-Reply-To: <tkrat.f5ba2b840fcda9e5@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>, linux1394-devel@lists.sourceforge.net, Linus Torvalds <torvalds@linux-foundation.org>, linux-kernel@vger.kernel.org

>       firewire: fw-ohci: flush MMIO write before msleep
>       firewire: fw-ohci: fix "scheduling while atomic"
>       firewire: remove bogus check in fw_core_handle_request
>       firewire: fix memory leak of fw_request instances
>       firewire: fw-sbp2: convert to new SCSI data buffer accessors

PS:  Kudos to Jay Fenlason for doing the difficult and time-consuming
parts of it, the memleak debugging.
-- 
Stefan Richter
-=====-=-=== -=== =--==
http://arcgraph.de/sr/



