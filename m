Message-ID: <4BE99F74.6000004@s5r6.in-berlin.de>
Date: Tue, 11 May 2010 20:18:28 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Mysterious FCP request
References: <20100511162835.GC11700@redhat.com>
In-Reply-To: <20100511162835.GC11700@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jay Fenlason wrote:
> As soon as I allocate the FCP memmory area and modify my config rom, I
> get a fcp request of 01ff31ff ffffffff from somewhere.  But there are
> no devices on the FireWire bus, and I'm not running any other FireWire
> apps.  Could they be from the firedtv driver?

firedtv only talks to nodes to which it is being bound to by the driver
core, and that's only FireDTV devices (recognized by vendor ID etc. in
the config ROM).

Is there an FCP-talking hald helper or the likes?
-- 
Stefan Richter
-=====-==-=- -=-= -=-==
http://arcgraph.de/sr/



