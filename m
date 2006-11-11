Date: Sat, 11 Nov 2006 14:15:33 -0500
From: Bill Fink <billfink@mindspring.com>
Subject: Re: [RFC PATCH] ieee1394: dv1394: schedule for feature removal
Message-Id: <20061111141533.78f0bf5a.billfink@mindspring.com>
In-Reply-To: <tkrat.9b55ae301e031dec@s5r6.in-berlin.de>
References: <4551ECE4.2050003@s5r6.in-berlin.de>
	<1163048592.7847.16.camel@pisces.mit.edu>
	<200611092127.25974.dan@dennedy.org>
	<tkrat.fe6766440b4428cf@s5r6.in-berlin.de>
	<tkrat.9b55ae301e031dec@s5r6.in-berlin.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: David Moore <dcm@mit.edu>, linux1394-devel@lists.sourceforge.net, Damien Douxchamps <damien@douxchamps.net>, libdc1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

On Sat, 11 Nov 2006, Stefan Richter wrote:

> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> ---
>  Documentation/feature-removal-schedule.txt |   11 +++++++++++
>  drivers/ieee1394/Kconfig                   |   13 ++++---------
>  drivers/ieee1394/dv1394.c                  |    4 ++++
>  3 files changed, 19 insertions(+), 9 deletions(-)
> 
> Index: linux/Documentation/feature-removal-schedule.txt
> ===================================================================
> --- linux.orig/Documentation/feature-removal-schedule.txt	2006-11-11 17:00:35.000000000 +0100
> +++ linux/Documentation/feature-removal-schedule.txt	2006-11-11 18:40:08.000000000 +0100
> @@ -39,6 +39,17 @@ Who:	Dan Dennedy <dan@dennedy.org>, Stef
>  
>  ---------------------------
>  
> +What:	dv1394 driver (CONFIG_IEEE1394_DV1394)
> +When:	March 2007
> +Why:	Replaced by raw1394 + userspace libraries, notably libiec61883.
> +	This shift of application support has been indicated on
> +	www.linux1394.org and developers' mailinglists for quite some time.
> +	Migration of major and	minor application software has made good
> +	progress now.
> +Who:	Dan Dennedy <dan@dennedy.org>, Stefan Richter <stefanr@s5r6.in-berlin.de

What about xine (and presumably other video apps) that use dv1394
to view live DV streams?  I use this capability to watch TV on my
system using a Sony S-Video/DV media converter.

						-Bill



