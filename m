From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20021023183024.A10580@morpheus>
References: <1035408874.13377.14.camel@kino.dennedy.org>
	<20021023175209.A10547@morpheus>
	<1035410883.13377.27.camel@kino.dennedy.org> 
	<20021023183024.A10580@morpheus>
Message-Id: <1035421680.13377.66.camel@kino.dennedy.org>
Mime-Version: 1.0
Subject: Re: libraw1394 branches
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Oct 23 18:15:06 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

On Wed, 2002-10-23 at 18:30, Dan Maas wrote:
> 
> I would prefer if direct usage of the IOCTL interface were
> discouraged. libraw1394 provide sa layer of indirection that allows us
> to make changes in the kernel interface without breaking user-space
> programs.
> 
OK, from a change-management and interface-oriented perspective I whole
heartedly agree, and if someone wants to directly use raw1394 ioctl,
then they will have to deal with managing changes at raw1394 or its
kernel header. I'm still interested to hear Manfred's opinion though. 





