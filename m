From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: affect of plugging/unplugging running isoc apps
Message-ID: <20030402133126.A13127@morpheus>
References: <3E8B125E.2010408@keyww.com>
Mime-Version: 1.0
In-Reply-To: <3E8B125E.2010408@keyww.com>; from tgriggs@keyww.com on Wed, Apr 02, 2003 at 08:39:58AM -0800
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr  2 10:34:16 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@keyww.com>
Cc: Linux1394 <linux1394-devel@lists.sourceforge.net>

* Travis Griggs (tgriggs@keyww.com) wrote:
> I *believe* I have observed that with an app that is generating isoc 
> data, when the cable was unpulled, though the app _acted_ like it could 
> start and stop and still send data, it was not being received. And 
> remained in that state, until i unloaded/reloaded the 1394 modules.

The best thing to do in this case is to stop and restart the iso
transmission. You can detect bus resets by registering a bus reset
handler with libraw1394. 

Although Mark's comments are all correct, there is a more basic issue
with the OHCI chipset: it freezes all iso DMA contexts after a bus
reset. So you must manually stop and start all transmissions and
receptions, otherwise everything will remain frozen after the bus
reset.

Let me know if stopping and starting doesn't work for you. As a
fallback you can always completely shut down and reinitialize the iso
contexts, which will always work, but I don't think such drastic
measures are necessary. Simply stopping and re-starting should do it.

Regards,
Dan



