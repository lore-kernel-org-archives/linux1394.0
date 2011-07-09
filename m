Date: Sat, 9 Jul 2011 17:05:06 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: cdev: ABI documentation enhancements
Message-ID: <20110709170506.5e036f86@stein>
In-Reply-To: <20110709164737.53cf7801@stein>
References: <20110709164226.519a81fe@stein> <20110709164322.2deb2f36@stein>
	<20110709164737.53cf7801@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Randy Dunlap <rdunlap@xenotime.net>, linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org

On Jul 09 Stefan Richter wrote:
> @@ -672,7 +661,7 @@ struct fw_cdev_remove_descriptor {
>   * @handle:	Handle to context, written back by kernel
>   *
>   * Prior to sending or receiving isochronous I/O, a context must be created.
> - * The context records information about the transmit or receive configuration
> + * The context records information about the transmit or receive Configuration
>   * and typically maps to an underlying hardware resource.  A context is set up
>   * for either sending or receiving.  It is bound to a specific isochronous
>   * @channel.

Disregard this hunk.
-- 
Stefan Richter
-=====-==-== -=== -=--=
http://arcgraph.de/sr/



