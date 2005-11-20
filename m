From: Jody McIntyre <scjody@steamballoon.com>
Subject: Re: [2.6 patch] drivers/ieee1394/raw1394.c: fix a NULL pointer dereference
Message-ID: <20051120233351.GA20781@conscoop.ottawa.on.ca>
References: <20051120232009.GH16060@stusta.de>
Mime-Version: 1.0
In-Reply-To: <20051120232009.GH16060@stusta.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Nov 20 15:39:07 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Adrian Bunk <bunk@stusta.de>
Cc: bcollins@debian.org, dan@dennedy.org, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org, stable@kernel.org

On Mon, Nov 21, 2005 at 12:20:09AM +0100, Adrian Bunk wrote:
> +	if(cache->filled_head)
> +		kfree(cache->filled_head);

Try again.  kfree() of a NULL pointer is perfectly fine.

Jody



