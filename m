Message-ID: <e2d049c50701061030l4d2529aekfd0b04649b5887bb@mail.gmail.com>
Date: Sat, 6 Jan 2007 11:30:52 -0700
From: "Arthur Moore" <arthur.moore@gmail.com>
Subject: Re: [Freebob-devel] Presonus Firepod dies every once in a while...
In-Reply-To: <459F6EBB.3050207@monom.org>
MIME-Version: 1.0
References: <e2d049c50701052124m243fa7fcl4c719e4050c75050@mail.gmail.com>
	<459F6EBB.3050207@monom.org>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Daniel Wagner <wagi@monom.org>
Cc: linux1394-devel@lists.sourceforge.net, freebob-devel@lists.sourceforge.net

yep that's what I have.

>>>From lspci:

03:01.0 FireWire (IEEE 1394): Ricoh Co Ltd Unknown device 0832

I guess I'll just have to suffer through it until it gets fixed. It
only cuts out every once in a while, not constantly or consistently.

Art


On 1/6/07, Daniel Wagner <wagi@monom.org> wrote:
> Arthur Moore wrote:
> > Trying to figure this out. I've been running the presonus firepod with
> > freebob and it dies unexpectantly with this error in dmesg:
> >
> > ohci1394: fw-host0: Unrecoverable error!
> > ohci1394: fw-host0: Iso Xmit 0 Context died: ctrl[60649806]
> cmdptr[f000e2c3]
>
> The DMA for the iso context does not work anymore. We have seen that
> kind of error with the Ricoh chipset [1][2]. IRC, it is not resolved
> yet. I have promised to look into but haven't found the time for it.
>
>
> [1] http://article.gmane.org/gmane.linux.kernel.firewire.devel/7349
> [2] http://article.gmane.org/gmane.linux.kernel.firewire.user/2174
>
> daniel
>



