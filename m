From: Olaf Hering <olh@suse.de>
Subject: Re: rmmod ohci1394 hangs in OHCI_INIT_HAVE_TXRX_BUFFERS__MAYBE
Message-ID: <20050928065518.GA11300@suse.de>
References: <20050926154924.GA2389@suse.de> <20050927082108.GA23998@suse.de> <1127812186.15882.129.camel@gaston>
Mime-Version: 1.0
In-Reply-To: <1127812186.15882.129.camel@gaston>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Sep 27 23:56:13 2005
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Benjamin Herrenschmidt <benh@kernel.crashing.org>
Cc: linux1394-devel@lists.sourceforge.net

 On Tue, Sep 27, Benjamin Herrenschmidt wrote:

> Nope, no idea. Might not be specific to the pismo, but rather the pismo
> exposing a latent bug, like DMA not properly stopped...

Maybe this is one of the side effects why firewire doesnt really work
for me in 2.6 on the pismo. I will see how 2.4 goes.

-- 
short story of a lazy sysadmin:
 alias appserv=wotan



