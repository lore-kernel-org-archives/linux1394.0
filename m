From: Dan Maas <dmaas@maasdigital.com>
Subject: Tag matching / multi-channel support
Message-ID: <20030115035041.A15758@morpheus>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan 15 00:51:06 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Travis Griggs <tgriggs@keyww.com>

I have implemented tag matching for the new ISO reception API. You'll
need to upgrade to the latest ieee1394 (rev 747) and libraw (rev 101).

Two new parameters have been added to raw1394_iso_recv_start():
"tag_mask" and "sync". 

"tag_mask" is a 4-bit mask of the tags you want to receive. This
should be a bitwise-OR of (1<<N) where N is the tag value to
match. e.g. if you want to receive only packets with tags of 1 or 2,
pass a value of (1<<1) | (1<<2). If you want to receive all tags,
pass either 0xF or -1.

"sync" is reserved for future use.

I have also made ohci1394 allocate the legacy ISO reception context
on-demand. This means that new rawiso-based programs can use
multi-channel reception, as long as no legacy ISO programs are
operating at the same time.

Regards,
Dan



