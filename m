Subject: libiec61883 interface change committed
From: Dan Dennedy <dan@dennedy.org>
Message-Id: <1089862917.28844.11.camel@localhost.localdomain>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul 14 20:44:09 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Hugo Villeneuve <hugo@hugovil.com>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

I checked in the changes to the public interface to allocate structs in
the init calls. And I added close functions to cease operations and
deallocate.

I just noticed on this new system that dv transmission with rawiso is
not working at all regardless of libiec61883 rev. I even have this old
utility Dan Maas wrote shortly after he made rawiso, and it does not
work either. Weird, and disturbing :( Funny thing is.. mpeg-2
transmission is working fine. I tried different versions of libraw1394
and kernels 2.4 and 2.6 too. This is going to be fun to debug.

+-DRD-+





