Date: Fri, 20 Jun 2008 14:10:37 -0600
From: Jonathan Corbet <corbet@lwn.net>
Subject: Re: bkl-removal: drivers/firewire and drivers/ieee1394 patches can
	be reverted/ dropped
Message-ID: <20080620141037.0012a200@bike.lwn.net>
In-Reply-To: <tkrat.08d683698d08913b@s5r6.in-berlin.de>
References: <tkrat.08d683698d08913b@s5r6.in-berlin.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

On Thu, 12 Jun 2008 22:17:49 +0200 (CEST)
Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:

> please revert commits
> 
> "firewire: cdev lock_kernel() pushdown"
> aabbc0e478bf1e82e7f4a9ec61abb8a1a259175b
> http://git.kernel.org/?p=linux/kernel/git/sfr/linux-next.git;a=commitdiff;h=aabbc0e478bf1e82e7f4a9ec61abb8a1a259175b
> 
> "ieee1394: cdev lock_kernel() pushdown"
> 8fff9d8cda2b288231fd100333fed26b9bb2042f
> http://git.kernel.org/?p=linux/kernel/git/sfr/linux-next.git;a=commitdiff;h=8fff9d8cda2b288231fd100333fed26b9bb2042f
> 
> and drop them before mainline submission.

Better late than never - those commits are now history.  Thanks for
looking at the code.

jon



