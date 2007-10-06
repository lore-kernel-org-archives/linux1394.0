Message-ID: <47080110.6070100@s5r6.in-berlin.de>
Date: Sat, 06 Oct 2007 23:41:36 +0200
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
>  config FIREWIRE_SBP2
>  	tristate "Support for storage devices (SBP-2 protocol driver)"
> -	depends on FIREWIRE && SCSI
> +	depends on FIREWIRE && SCSI && DMA

AFAICS it's called HAS_DMA.  Ditto in patch 6/7, allow dma-less handling
of isochronous packets.
-- 
Stefan Richter
-=====-=-=== =-=- --==-
http://arcgraph.de/sr/

