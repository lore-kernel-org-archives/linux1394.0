Subject: Re: affect of plugging/unplugging running isoc apps
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20030402234534.A14751@morpheus>
References: <3E8B125E.2010408@keyww.com> <20030402133126.A13127@morpheus>
	 <3E8B8B34.7080004@keyww.com>  <20030402234534.A14751@morpheus>
Message-Id: <1049741728.4339.373.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr  7 11:57:11 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Travis Griggs <tgriggs@keyww.com>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Wed, 2003-04-02 at 23:45, Dan Maas wrote:

> > 2) As near as I can tell from reading the libraw source, there is an 
> > initial handler which makes the sole call:
> > raw1394_update_generation(handle, generation);
> > If I do my own handler, do I need to include this line? 
> 
> No idea. It could be an oversight in libraw1394. My intuition would be
> that if the default handler does this, then maybe libraw1394 should
> automatically call update_generation() independent of the handler. But
> I'm not sure.

When I implement bus reset handlers, I add the call update_generation()
since I am overriding the default. If I understood correctly, generation
controls whether newly generated and transmitted asynch (only?) packets
belong to the old bus generation or the new one so receivers can discard
old requests.





