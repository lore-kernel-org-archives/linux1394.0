Date: Wed, 3 Jan 2007 21:29:49 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [2.6 patch] the scheduled IEEE1394_EXPORT_FULL_API removal
In-Reply-To: <20070102215657.GB20714@stusta.de>
Message-ID: <tkrat.ec886bbdc5e889bc@s5r6.in-berlin.de>
References: <20070102215657.GB20714@stusta.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Adrian Bunk <bunk@stusta.de>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

On  2 Jan, Adrian Bunk wrote:
> This patch contains the scheduled IEEE1394_EXPORT_FULL_API removal.
> 
> Signed-off-by: Adrian Bunk <bunk@stusta.de>
> 
> ---
> 
>  Documentation/feature-removal-schedule.txt |    8 -------
>  drivers/ieee1394/Kconfig                   |    7 ------
>  drivers/ieee1394/ieee1394_core.c           |   22 ---------------------
>  3 files changed, 37 deletions(-)
...

Committed to linux1394-2.6.git with the proper section of
feature-removal-schedule.txt pulled out.
-- 
Stefan Richter
-=====-=-=== ---= ---==
http://arcgraph.de/sr/




