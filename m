Subject: Re: TYPE_RBC cache fixes (sbp2.c affected)
From: James Bottomley <James.Bottomley@SteelEye.com>
In-Reply-To: <20050516015955.GL1150@parcelfarce.linux.theplanet.co.uk>
References: <20050516015955.GL1150@parcelfarce.linux.theplanet.co.uk>
Message-Id: <1116687698.4999.3.camel@mulgrave>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat May 21 08:07:36 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Al Viro <viro@parcelfarce.linux.theplanet.co.uk>
Cc: SCSI Mailing List <linux-scsi@vger.kernel.org>, linux1394-devel@lists.sourceforge.net

On Mon, 2005-05-16 at 02:59 +0100, Al Viro wrote:

>  static int sbp2scsi_slave_configure (struct scsi_device *sdev)
>  {
>  	blk_queue_dma_alignment(sdev->request_queue, (512 - 1));
> -
> +	sdev->use_10_for_rw = 1;
> +	sdev->use_10_for_ms = 1;
>  	return 0;
>  }

This looks wrong.  The RBC standard only specifies the six byte commands
to be mandatory ... so shouldn't this be sdev->use_10_for_ms = 0?

James





