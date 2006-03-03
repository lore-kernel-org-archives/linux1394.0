From: Dan Dennedy <dan@dennedy.org>
Subject: Re: [PATCH] Raw1394 patch implementing retry response from the callback
References: <4406CBAE.4000605@joow.be>
In-Reply-To: <4406CBAE.4000605@joow.be>
MIME-Version: 1.0
Message-Id: <200603031730.47423.dan@dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Mar  3 17:33:00 2006
Content-Type: text/plain;
  charset="iso-8859-6"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Pieter Palmers <pieterp@joow.be>

On Thursday 02 March 2006 02:40, Pieter Palmers wrote:
> I would like to propose to add a new callback response for xmit
> handlers: RAW1394_ISO_AGAIN
>
> This would be returned when the callback doesn't have enough data to
> create a complete packet. This can occur when the xmit buffers are
> bigger than the buffers supplying the data. It is not nescessarily an
> error, because there are enough packets in the xmit buffer. This
> response could give the data supplyer more time to fill the intermediate
> buffer without losing any packets.
>
> I attached a patch implementing this.

applied



