Message-ID: <459B0E2F.8050303@s5r6.in-berlin.de>
Date: Wed, 03 Jan 2007 03:00:15 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [2.6 patch] the scheduled IEEE1394_OUI_DB removal
References: <20070102215653.GA20714@stusta.de>
In-Reply-To: <20070102215653.GA20714@stusta.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Adrian Bunk <bunk@stusta.de>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Adrian Bunk wrote:
> This patch contains the scheduled IEEE1394_OUI_DB removal.
> 
> Signed-off-by: Adrian Bunk <bunk@stusta.de>
> 
> ---
> 
>  Documentation/feature-removal-schedule.txt |    8 
>  drivers/ieee1394/Kconfig                   |   14 
>  drivers/ieee1394/Makefile                  |   10 
>  drivers/ieee1394/nodemgr.c                 |   39 
>  drivers/ieee1394/oui.db                    | 7048 ---------------------
>  drivers/ieee1394/oui2c.sh                  |   22 
>  6 files changed, 7141 deletions(-)

Thanks.

We can now also delete drivers/ieee1394/.gitignore. I'll do so when I
commit your patch, if nobody objects.
-- 
Stefan Richter
-=====-=-=== ---= ---==
http://arcgraph.de/sr/



