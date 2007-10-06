Message-ID: <47081ED3.80106@s5r6.in-berlin.de>
Date: Sun, 07 Oct 2007 01:48:35 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 4/7] firewire: tune dependencies for firewire support.
References: <20071006194144.29219.90068.stgit@gandelf.nowhere.earth>
	<20071006202341.29219.71024.stgit@gandelf.nowhere.earth>
In-Reply-To: <20071006202341.29219.71024.stgit@gandelf.nowhere.earth>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Yann Dirson <ydirson@altern.org>
Cc: linux1394-devel@lists.sf.net

Yann Dirson wrote:
> --- a/drivers/ieee1394/Kconfig
> +++ b/drivers/ieee1394/Kconfig
> @@ -1,5 +1,4 @@
>  menu "IEEE 1394 (FireWire) support"
> -	depends on PCI || BROKEN
>  
>  source "drivers/firewire/Kconfig"
>  

Just so you know, the S390 guys added this dependency.  The dependency
is incorrect because we have of course stuff in the menu which doesn't
depend on PCI (fw-core that is; and the old ieee1394 could be trivially
converted to not depend on PCI).  But since none of the mainline
FireWire/ IEEE 1394 drivers is currently useful on PCI-less
architectures, I didn't veto against this dependency.

http://git.kernel.org/?p=linux/kernel/git/torvalds/linux-2.6.git;a=commit;h=eeca7a36a86db8bfc1945dd7f6f0c22a6b66b31d
-- 
Stefan Richter
-=====-=-=== =-=- --===
http://arcgraph.de/sr/

