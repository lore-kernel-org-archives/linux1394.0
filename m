From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Newbie Setup Questions - Re: threaded set port that breaks	example
Message-ID: <20030201162741.B22241@morpheus>
References: <3E2F05F3.3050608@keyww.com> <20030131161948.A20573@morpheus> <1044124092.1255.12.camel@Godzilla> <1044125981.2199.2.camel@Godzilla>
Mime-Version: 1.0
In-Reply-To: <1044125981.2199.2.camel@Godzilla>; from markknecht@attbi.com on Sat, Feb 01, 2003 at 10:59:41AM -0800
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Feb  1 13:29:14 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <markknecht@attbi.com>
Cc: linux1394-user@lists.sourceforge.net, linux1394-devel@lists.sourceforge.net

* Mark Knecht (markknecht@attbi.com) wrote:
> Has libraw1394 changed and this causes my RPM to be out of step with
> this example code?

Yes, dramatically! The example code uses the very new isochronous API
that is only available in the latest SVN version of libraw1394.

You will also need the latest SVN version of the ieee1394 drivers for
this to work.

The easiest way to obtain this code is from a tarball snapshot of the
SVN repository. Download the following two URLs:

http://www.linux1394.org/viewcvs/trunk/ieee1394_trunk.tar.gz?tarball=1&root=Linux+IEEE-1394
http://www.linux1394.org/viewcvs/trunk/libraw1394_trunk.tar.gz?tarball=1&root=Libraw+1394

The first URL will get you a tarball of the ieee1394 drivers. These
files are a drop-in replacement for the directory 'drivers/ieee1394'
in the Linux kernel sources. Copy the contents of this tarball into
drivers/ieee1394 in a fully-configured kernel source tree, and make
modules... You should enable CONFIG_IEEE1394, CONFIG_IEEE1394_OHCI1394,
and CONFIG_IEEE1394_RAWIO at least, which will compile ieee1394.o (the 
core 1394 stack), ohci1394.o (the OHCI PCI card driver), and raw1394.o
(the user-space interface).

Next, compile and install libraw1394 from the second
tarball. (./configure; make; make install).

Now you should be able to use the new isochronous API!

(hopefully this code will trickle down into the kernel and libraw1394
releases before too long!)

Regards,
Dan




