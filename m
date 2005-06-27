Subject: Re: memory mapped I/O / DMA for ISO streams
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <42714578.2010804@joow.be>
References: <42653884.8000706@joow.be>
	 <1113942113.5016.86.camel@kino.dennedy.org>  <42714578.2010804@joow.be>
Message-Id: <1119931393.19799.74.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jun 27 21:13:07 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Thu, 2005-04-28 at 22:20 +0200, Pieter Palmers wrote:
> - the irq_interrupt parameter doesn't do what it is supposed to do
> (to 
> my understanding). If I specify a value of e.g. 50, the poll() still 
> returns after 15 packets or so. It just doesn't make sense to me.

I was just working around in the rawiso code, and in the init for both
xmit and recv:
	if ((irq_interval < 0) || (irq_interval > buf_packets / 4))
 		irq_interval = buf_packets / 4;

probably explains what you were seeing





