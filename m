From: Rob Miller <rob@janerob.com>
Subject: Re: TSB43AB22/A Toshiba patch
In-Reply-To: <20050209214436.GE16141@conscoop.ottawa.on.ca>
Message-ID: <Pine.LNX.4.61.0502092322300.5813@vista.rtm.home>
References: <d120d50005020806122befb341@mail.gmail.com>
 <Pine.LNX.4.61.0502082142380.10635@vista.rtm.home> <20050209195506.GC16141@conscoop.ottawa.on.ca>
 <Pine.LNX.4.61.0502092111140.16823@vista.rtm.home> <20050209214436.GE16141@conscoop.ottawa.on.ca>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb  9 14:33:31 2005
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Jody McIntyre scjody-at-modernduck.com |random|" <8gj2ibnz690t@sneakemail.com>
Cc: dtor_core@ameritech.net, linux1394-devel@lists.sourceforge.net, willy@debian.org

On Wed, 9 Feb 2005, Jody McIntyre scjody-at-modernduck.com |random| wrote:

> Good that the PCI_CACHE_LINE_SIZE stuff isn't required.  Can you add
> printk("dev->current_state=%d\n", dev->current_state);
> before you set the current_state and report what's shown in your kernel
> logs?

it is 0 after the resume, 4 otherwise.

rob.



