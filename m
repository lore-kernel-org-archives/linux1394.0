Subject: Iso header timestamp
From: David Moore <dcm@MIT.EDU>
Date: Sat, 12 Jul 2008 20:41:19 -0700
Message-Id: <1215920480.17963.35.camel@pisces.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi folks,

I'd like to write a patch to juju so userspace get can a copy of the
timestamp quadlet from each isochronous packet header.

To refresh your memory, struct fw_cdev_create_iso_context has a field
"header_size" which contains the number of bytes of header to store for
each iso packet.  If header_size (call it N) is 0, no header is saved.
If N=4, the header for each iso packet is saved.  If N > 4, then N-4
bytes are taken from each payload and stored with the header.  I don't
know of any application that actually uses that third option (please
tell me if there is one).

I'd like to change this semantics as follows:

If N = 0, no header is saved.
If N = 4, the iso header is saved.
If N = 8, the iso timestamp is saved in addition to the header.
If N > 8, then N-8 bytes are taken from the payload and stored with the
header.

The good news about this change is there are no API differences.

Now, as long as no existing application uses the N>4 case, there is no
backwards compatibility problem.  However, new applications that would
use the N>4 case would need to detect whether this feature exists in the
kernel or not.

Is this what FW_CDEV_VERSION is for?

I notice that it still equals 1 in my Fedora 9 kernel, despite the
addition of new features such as the GET_CYCLE_TIMER ioctl.  Was that
intentional?

Anyway, if I get the okay that this can work
backwards-compatibility-wise, I will proceed with the patch.  It should
be a relatively easy change.

Any advice or comments appreciated.

Thanks,
David




