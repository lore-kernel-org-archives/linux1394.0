Date: Thu, 14 Jul 2011 21:08:39 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: cdev: ABI documentation enhancements
Message-ID: <20110714210839.6d1b11b6@stein>
In-Reply-To: <20110709164737.53cf7801@stein>
References: <20110709164226.519a81fe@stein> <20110709164322.2deb2f36@stein>
	<20110709164737.53cf7801@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Jul 09 Stefan Richter wrote:
> --- /dev/null
> +++ b/Documentation/ABI/stable/firewire-cdev
[...]
> +		The following file operations are supported:
> +
> +		open(2)
> +		Currently the only useful flags are O_RDWR.
> +
> +		ioctl(2)
> +		Initiate various actions.  Some take immediate effect, others
> +		are performed asynchronously while or after the ioctl returns.
> +		See the inline documentation in <linux/firewire-cdev.h> for
> +		descriptions of all ioctls.
> +
> +		poll(2), epoll(2)

Should be: poll(2), select(2), epoll_wait(2) etc.

> +		Watch for events to become available to be read.
> +
> +		read(2)
> +		Receive various events.  There are solicited events like
> +		outbound asynchronous transaction completion, and unsolicited
> +		events such as bus reset events, isochronous DMA buffer
> +		completion, or PHY packet reception.
[...]

Rather:  "There are solicited events like outbound asynchronous
transaction completion or isochronous buffer completion, and unsolicited
events such as bus reset events, request reception, or PHY packet
reception."
-- 
Stefan Richter
-=====-==-== -=== -===-
http://arcgraph.de/sr/



