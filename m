Message-ID: <4558D553.3080103@s5r6.in-berlin.de>
Date: Mon, 13 Nov 2006 21:28:03 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] provide /sys/bus/ieee1394/drivers/*/module symlinks
References: <20061113171114.GA14786@aepfle.de>
In-Reply-To: <20061113171114.GA14786@aepfle.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Olaf Hering <olaf@aepfle.de>
Cc: linux1394-devel@lists.sourceforge.net

Olaf Hering wrote:
> Create /sys/bus/ieee1394/drivers/*/module symlinks
> This gives config tools a hint about what drivers to load.
> It finally fixes root on firewire drive installations.
> https://bugzilla.novell.com/show_bug.cgi?id=220224
...
Committed to linux1394-2.6.git.
-- 
Stefan Richter
-=====-=-==- =-== -==-=
http://arcgraph.de/sr/



