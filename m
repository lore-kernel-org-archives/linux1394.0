From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: 2.4.21-pre5 hotplug oops
Message-ID: <20030310151549.A4299@morpheus>
References: <20030310160539.GB17386@suse.de> <20030310165945.GC753@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20030310165945.GC753@phunnypharm.org>; from bcollins@debian.org on Mon, Mar 10, 2003 at 11:59:45AM -0500
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar 10 12:16:54 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Olaf Hering <olh@suse.de>, linux1394-devel@lists.sourceforge.net

* Ben Collins (bcollins@debian.org) wrote:
> Do you actually have two cards in the machine? I've been noticing that
> the nodemgr isn't safe for multiple hosts.

Maybe that's why I'm still seeing occasional lock-ups... I use two
OHCI cards, with a cable looped between them (so they are both on the
same bus).

It works well most of the time, but once in a while I see kernel
problems with loading/unloading ohci1394 and bus resets. When I get a
readable OOPS I will of course send it to the list.

Regards,
Dan



