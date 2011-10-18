Date: Tue, 18 Oct 2011 12:41:15 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH v2] firewire: ohci: fix isochronous DMA synchronization
Message-ID: <20111018124115.5e146733@stein>
In-Reply-To: <4E99F737.7090002@ladisch.de>
References: <4DC960B2.40406@ladisch.de> <20110510203826.17d1ad91@stein>
	<4DCAAEFF.8060907@ladisch.de> <20110517223618.43633eee@stein>
	<4DD36B16.6040802@ladisch.de> <4E920ABE.8070100@ladisch.de>
	<20111015171523.434f47c8@stein> <4E99E92B.6020408@ladisch.de>
	<4E99F737.7090002@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

On Oct 15 Clemens Ladisch wrote:
> Add the dma_sync_single_* calls necessary to ensure proper cache
> synchronization for isochronous data buffers on non-coherent
> architectures.
> 
> Signed-off-by: Clemens Ladisch <clemens@ladisch.de>
> ---
>  drivers/firewire/ohci.c |   73 +++++++++++++++++++++++++++++++++++++++++++++++
>  1 files changed, 73 insertions(+), 0 deletions(-)
> 
> v2: use dma_sync_single_range_* instead of dma_sync_single_*

Thanks, committed to git://git.user.in-berlin.de/s5r6/linux1394.git master
and for-next.
-- 
Stefan Richter
-=====-==-== =-=- =--=-
http://arcgraph.de/sr/



