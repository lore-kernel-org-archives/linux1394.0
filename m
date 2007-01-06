Message-ID: <459F6EBB.3050207@monom.org>
Date: Sat, 06 Jan 2007 10:41:15 +0100
From: Daniel Wagner <wagi@monom.org>
MIME-Version: 1.0
Subject: Re: [Freebob-devel] Presonus Firepod dies every once in a while...
References: <e2d049c50701052124m243fa7fcl4c719e4050c75050@mail.gmail.com>
In-Reply-To: <e2d049c50701052124m243fa7fcl4c719e4050c75050@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Arthur Moore <arthur.moore@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net, freebob-devel@lists.sourceforge.net

Arthur Moore wrote:
> Trying to figure this out. I've been running the presonus firepod with
> freebob and it dies unexpectantly with this error in dmesg:
> 
> ohci1394: fw-host0: Unrecoverable error!
> ohci1394: fw-host0: Iso Xmit 0 Context died: ctrl[60649806] cmdptr[f000e2c3]

The DMA for the iso context does not work anymore. We have seen that 
kind of error with the Ricoh chipset [1][2]. IRC, it is not resolved 
yet. I have promised to look into but haven't found the time for it.


[1] http://article.gmane.org/gmane.linux.kernel.firewire.devel/7349
[2] http://article.gmane.org/gmane.linux.kernel.firewire.user/2174

daniel



