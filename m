Subject: Re: Minimize the latancy of DVTS
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20030227192118.C25793@morpheus>
References: <OFC2A8EAEE.B470395E-ONC1256CDA.00816106@guardianit.se>
	 <20030227192118.C25793@morpheus>
Message-Id: <1046438194.967.36.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 28 05:18:13 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Mathias Sundman <Mathias.Sundman@sungard.se>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Thu, 2003-02-27 at 19:21, Dan Maas wrote:
> > 1, The small: How can I get notified of bus resets in dv1394.
> 
> This is one of the problems with dv1394 and the reason we eventually
> want to do everything with rawiso. There is no easy way to get bus
> reset notifications. 
> 
> The best I can suggest is to use raw1394 - init a raw1394 handle for
> the device and set a raw1394 bus reset handler. (You can operate both
> dv1394 and raw1394 on the same card).

You will have to run a thread polling libraw1394's fd and calling on
raw1394_loop_iterate as well.






