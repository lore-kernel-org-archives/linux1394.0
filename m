Subject: Re: pending libraw1394 release (was Re: libiec61883 update)
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20041101164622.79319b05.hugo@hugovil.com>
References: <1093658780.8987.11.camel@localhost.localdomain>
	 <20040924085304.0841987e.hvilleneuve@cvds.com>
	 <17525.64.6.108.100.1096041410.squirrel@www.dennedy.org>
	 <20040929001232.2faaf045.hugo@hugovil.com>
	 <20041006004025.50067944.hugo@hugovil.com>
	 <1097128768.3676.8.camel@localhost.localdomain>
	 <20041007084837.6a623d44.hugo@hugovil.com>
	 <25881.64.6.108.100.1097254714.squirrel@www.dennedy.org>
	 <20041017124151.1d30f4d4.hugo@hugovil.com>
	 <1098038977.5116.21.camel@localhost.localdomain>
	 <41745E37.7030501@bitplanet.net>
	 <1098149275.2547.10.camel@localhost.localdomain>
	 <20041021225526.263311eb.hugo@hugovil.com>
	 <1099178184.9917.13.camel@localhost.localdomain>
	 <20041101164622.79319b05.hugo@hugovil.com>
Message-Id: <1099350365.7133.12.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov  1 15:12:25 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Hugo Villeneuve <hugo@hugovil.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Mon, 2004-11-01 at 16:46 -0500, Hugo Villeneuve wrote:
> 
> As for the versioning, I would find it strange if it jumped from 0.10.1 to 1.1.0 ...

That is what it will be. It has to be for any sanity because 0.10
contains a pkg-config file that contained 1.0.0 in it. libtool versions
bumped appropriately too.

BTW, all, I did checkin a number of things to libraw1394 over the
weekend to prepare it for release including many things mentioned
previously by Kristian Hogsberg and Manfred Weihs. Unfortunately, I can
not bump raw1394 kernel protocol version to 5 because it is rejected.
Without the version bump, this libraw1394 will support kernels as old as
2.4.22 for nearly all rawiso features, and I do not want to give up that
level of backwards compatibility. 

I want to get some feedback on removing the old, deprecated,
hardly-working raw1394_iso_write(). Also, I would like to just kill
tools/sendiso(). We have libiec61883, which contains code showing how to
use the raw1394_iso_xmit_* api.






