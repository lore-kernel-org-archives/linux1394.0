Message-ID: <46E85982.2070904@s5r6.in-berlin.de>
Date: Wed, 12 Sep 2007 23:26:26 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [patch] replace fw_notify() and fw_error() with dev_notice()
	and	dev_err() (and printk() sometimes)
References: <20070912163025.GA2865@redhat.com>
In-Reply-To: <20070912163025.GA2865@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jay Fenlason wrote:
> In response to the update of http://wiki.linux1394.org/ToDo and a slow
> Monday, I wrote this patch, which replaces fw_notify() and fw_error()
> with dev_notice() and dev_err().  I replaced a couple of calls early
> in the initialization path with bare printk()s, because dev_*() on an
> uninitialized struct device seemed somewhat pointless.

I'm playing with it now and it turns out that these dev_printk variants
aren't as effective as I thought.  In fw-ohci, all is well because
ohci->card.device->driver->name happens to be firewire-ohci's
KBUILD_MODNAME.

At the same time this means that card->device cannot be used for
dev_printks in fw-core and fw-sbp2.  Otherwise there messages would be
misleadingly prepended with "firewire_ohci".

Throughout fw-sbp2, we should always use unit->device because that's
what fw-sbp2 binds to.

fw-core should use [fw_]device->device for dev_printks, if at all.  Much
of the printks in fw-core relate to the card and cannot be easily
related to a device->device.  There are so few dev_printks remaining
which can use device->device (three occurrences or so) that it makes
more sense to leave everything in fw-core as is.  Also, fw-core doesn't
provide a dev->driver->name to device->device, hence dev_printk will
pick dev->bus->name which is "firewire".

So I suggest we limit the removal of fw_error and fw_notify to fw-ohci
and fw-sbp2.  I will post a modified patch in a minute.
-- 
Stefan Richter
-=====-=-=== =--= -==--
http://arcgraph.de/sr/



