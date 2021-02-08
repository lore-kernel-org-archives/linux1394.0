Date: Mon, 8 Feb 2021 10:19:40 +0100
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Subject: Re: firewire-ohci fails to initialize Texas Instruments
 XIO2213A/B/XIO2221 based controller on realtime kernels [5.4.91-rt50,
 5.10.8-rt24]
Message-ID: <20210208091940.csuyf7l73n4ofpmz@linutronix.de>
References: <YBVG/PG7syFIUBno@hmbx>
 <20210201083441.ocucdvdrv37goz2s@linutronix.de>
 <20210205112638.xuduvuefy3auycht@linutronix.de>
 <YB3TLNN39/XhUyUY@hmbx> <YB+5tdIpbTfnDnIi@hmbx>
MIME-Version: 1.0
In-Reply-To: <YB+5tdIpbTfnDnIi@hmbx>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Runge <dave@sleepmap.de>
Cc: "Ahmed S. Darwish" <a.darwish@linutronix.de>, linux-rt-users@vger.kernel.org, linux1394-devel@lists.sourceforge.net, Stefan Richter <stefanr@s5r6.in-berlin.de>

On 2021-02-07 10:58:13 [+0100], David Runge wrote:
> With 5.10.12-rt26 the controller still does not initialize at all
> though (/dev/fw0 does not appear):
> https://pkgbuild.com/~dvzrv/bugs/2021/01/linux-5.10.12-rt26-kernel.log

So it is either config or chipset specific. Did you posted a link to
your .config?

> Best,
> David
> 

Sebastian



