From: Rob Miller <rob@janerob.com>
Subject: Re: TSB43AB22/A Toshiba patch
In-Reply-To: <20050209195506.GC16141@conscoop.ottawa.on.ca>
Message-ID: <Pine.LNX.4.61.0502092111140.16823@vista.rtm.home>
References: <d120d50005020806122befb341@mail.gmail.com>
 <Pine.LNX.4.61.0502082142380.10635@vista.rtm.home> <20050209195506.GC16141@conscoop.ottawa.on.ca>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb  9 12:30:31 2005
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: dtor_core@ameritech.net, linux1394-devel@lists.sourceforge.net, willy@debian.org

On Wed, 9 Feb 2005, Jody McIntyre wrote:

> First of all, sorry I didn't get to this yesterday.  Please understand
> that, while this is presumably the only 1394 issue you're dealing with,
> I'm tracking at least 10.

You are correct in your presumption, and I'm pleased to have the help and 
interest on this.  I have been e-mailing a few folk on the web to come up 
with some more DMI Product Names to use, but am surprised that seemingly 
similar laptops do/do not have this problem.

> Can you try the fix without
> pci_write_config_word(dev,PCI_CACHE_LINE_SIZE,toshiba_pcls);
> or pci_read_config_word(dev,PCI_CACHE_LINE_SIZE,&toshiba_pcls);
> and report if it still works?

it still works !  with both the read_config and write_config commented 
out.  Still required is the dev->current_state = 4; before the 
pci_enable_device(dev); or it works only on a fresh boot and not on the 
kernel's swsusp.




