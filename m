From: Dan Maas <dmaas@maasdigital.com>
Subject: raw1394.h issues
Message-ID: <20021216014950.A28799@morpheus>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Dec 15 22:51:01 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi all - there are some issues with raw1394.h that I'd like to
discuss.

First, would it be OK to split the kernel-only parts of
ieee1394/raw1394.h into a separate raw1394-private.h that is not
exported to user-space?

Second, which fixed-width data types should be used in raw1394.h?
Currently I see three different sets of types, e.g. __u32, u32, and
u_int32_t. Surely we should use only one set of these types? (I
believe the answer is to use the __u32 form, as per the comment in
linux/include/asm/types.h...)

Finally, assuming we remove the parts of raw1394.h that are not
visible to user-space, should we move raw1394.h to
linux/include/linux?  (actually, should all ieee1394 headers with
user-visible API - like dv1394.h and video1394.h - all go into
linux/include/linux/ieee1394?) Or, should libraw1394 continue to ship
its own copy of raw1394.h?

I understand it's possibly more convenient to ship the user API
headers with user-space packages, but is that a reasoned decision or
just a historical accident? In the case of dv1394, we started shipping
dv1394.h with user packages, but now that the interface is frozen,
shouldn't we add it to all the other kernel API headers?

Thanks for your attention.

Regards,
Dan



