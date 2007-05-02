Date: Wed, 2 May 2007 22:03:02 +0200
From: Olaf Hering <olh@suse.de>
Subject: Re: [git pull] New firewire stack
Message-ID: <20070502200302.GA7331@suse.de>
References: <4637A29F.6070302@redhat.com> <20070502122147.GA31215@suse.de>
	<4638EC24.2020703@redhat.com>
MIME-Version: 1.0
In-Reply-To: <4638EC24.2020703@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian =?utf-8?B?SMO4Z3NiZXJn?= <krh@redhat.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Stefan Richter <stefanr@s5r6.in-berlin.de>, Linus Torvalds <torvalds@linux-foundation.org>, LKML <linux-kernel@vger.kernel.org>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

On Wed, May 02, Kristian Høgsberg wrote:

> Olaf Hering wrote:
> >On Tue, May 01, Kristian Høgsberg wrote:
> >
> >>  drivers/firewire/Kconfig          |   60 ++
> >
> >NACK.
> >Upgrade the current drivers/ieee1394/ with the new code, and keep all
> >existing module names.
> 
> What's your reasoning here? 

Whats the upgrade path for root on sbp2?
Right now mkinitrd puts 'ohci1394 spb2' into the initrd because both
names are stored in a config file. How does one configure that config
file to have a setup that works with kernels which provide only
drivers/ieee1394 and a newer ones which provide only drivers/firewire?



