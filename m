Date: Mon, 26 Jul 2010 16:58:20 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: multichannel isochronous reception
In-Reply-To: <tkrat.eacf53701807c008@s5r6.in-berlin.de>
Message-ID: <tkrat.0c8236c5536e4fa2@s5r6.in-berlin.de>
References: <4C4C1FE5.6060107@s5r6.in-berlin.de> <4C4D4433.3000604@ladisch.de>
	<tkrat.eacf53701807c008@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>

Stefan Richter wrote:
>  /**
>   * struct fw_cdev_queue_iso - Queue isochronous packets for I/O
> - * @packets:	Userspace pointer to packet data
> + * @packets:	Userspace pointer to any arry of &fw_cdev_iso_packet
		                     ^^^^^^^^
		                  to an array of &fw_cdev_iso_packet
-- 
Stefan Richter
-=====-==-=- -=== ==-=-
http://arcgraph.de/sr/




