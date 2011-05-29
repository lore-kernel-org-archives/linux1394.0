Date: Sun, 29 May 2011 23:44:16 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] Firewire: net: replacing deprecated
	__attribute__((packed)) with __packed
Message-ID: <20110529234416.7f6f2d53@stein>
In-Reply-To: <1306688839-18732-1-git-send-email-august@augustl.com>
References: <1306688839-18732-1-git-send-email-august@augustl.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: August Lilleaas <august@augustl.com>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

On May 29 August Lilleaas wrote:
> Fixing a deprecation, replacing __attribute__((packed)) with __packed.

Who deprecated it and why?

Shouldn't you add "#include <linux/compiler.h>" now?
-- 
Stefan Richter
-=====-==-== -=-= ===-=
http://arcgraph.de/sr/



