Subject: Re: Multi Hardware Issue!
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <00c001c3565c$36fdab80$3572510a@Z8712.wabu.com>
References: <003901c35584$61289740$3572510a@Z8712.wabu.com>
	 <1059488999.845.41.camel@dan>
	 <00c001c3565c$36fdab80$3572510a@Z8712.wabu.com>
Message-Id: <1059569437.845.139.camel@dan>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul 30 05:52:08 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Yang Chang <cyang@psl.com.sg>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, 2003-07-30 at 01:34, Yang Chang wrote:
> Dear Dan and all,
> 
> I have a further question about multi-hardware. Is device driver which
> support multi-hardware the same as device driver which only support
> one piece of hardware? What I want to know is whether Linux kernol can
> automaticly process multi-hardware issue, or device driver must be
> made multi-hardware enabled before multi-hardware could be supported,
> such as including some multi-entity mangement module to handle
> different entity.

I am not aware of any examples where you can install a driver more than
once to support multi-hardware. Howewever, it is necessary that the
driver be specifically written to support multiple hardware. Most common
things are supported this way: ide, scsi, serial, usb, 1394. If you have
some special piece of hardware you are concerned about, you should
investigate it.





