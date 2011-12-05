Date: Mon, 5 Dec 2011 14:57:43 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: 28079.198652] firewire_ohci : Register Access failure - please
	notify linux1394-devel@lists.sf.net
Message-ID: <20111205145743.58ac0b78@stein>
In-Reply-To: <4E9C8025.6090509@yahoo.fr>
References: <4E9C8025.6090509@yahoo.fr>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Vianney <vidac2000@yahoo.fr>
Cc: linux1394-devel@lists.sf.net

On Oct 17 Vianney wrote:
> when I hibernate and wake up my computador, I always get this message and, from times to times it doesn't wake up, it blocks on the message :
> 
> 28079.198652] firewire_ohci : Register Access failure - please notify linux1394-devel@lists.sf.net
> 
> So I notify you!

Thank you for taking the time to report this.  The driver evidently lacks
proper handling for this condition.

What do the following commands show?
# uname -a
# lspci -nn | grep 1394

And does the "Register Access failure" happen just once at wake-up, or
several times per wake-up?

To avoid the wake-up problem until the driver was fixed, you can specify
the firewire-ohci driver to be unloaded before hibernation --- or never to
be loaded at boot-up in the first place.  How to configure this somewhat
depends on your particular distribution.  Which one do you use?
-- 
Stefan Richter
-=====-==-== ==-- --=-=
http://arcgraph.de/sr/

