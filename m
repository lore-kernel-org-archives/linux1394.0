From: Dan Maas <dmaas@maasdigital.com>
Subject: rawiso 2.4 backport / ioctl stuff
Message-ID: <20030228211110.A29918@morpheus>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 28 18:12:08 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, Ben Collins <bcollins@debian.org>
Cc: Travis Griggs <tgriggs@keyww.com>

I've now back-ported the rawiso API to the linux-2.4 branch. So, you
should be able to use rawiso with either the latest linux-2.4 rev or
the latest trunk rev (both cases also require the latest libraw1394
rev).

The code works for me, but I've only tested it lightly, there might be
bugs.

I am planning to hold off further rawiso development for a while, so
that I can get libiec61883 off the ground, and sync the 2.4 branch a
little better.

Ben, are we planning to implement the ioctl32 conversions in linux-2.4?
It looks like some, but not all, arches have the ioctl32 stuff in Linus
2.4.x at the moment. It would be easier to sync the drivers if ioctl32
was in both branch and trunk.

Also, since the ieee1394 trunk is tracking 2.5.x, is there any point
in keeping the 2.5.x compat macros in ieee1394_types.h?
(e.g. hpsb_schedule_work)

And finally, a plea to all ieee1394 developers - if you have been
working on either the linux-2.4 branch or the trunk only, please take
the time to apply your changes to both code bases. I've done some
basic merging but they are still quite out of sync at the moment.

Oh and one more thing - we should probably do an official libraw
release (maybe 1.0?) around the time the next 2.4.x kernel comes
out. This will be necessary because the new ioctls break compatibility
with existing releases of libraw! ...Ideally the 2.4 kernel should
continue to recognize the old ioctls, so existing compiled software
won't suddenly break when people upgrade from 2.4.20 to 2.4.21 - minor
kernel releases really shouldn't break anything in userspace... (OK,
rawiso is guilty of this, but hardly anyone is using it in production
yet :)

Regards,
Dan



