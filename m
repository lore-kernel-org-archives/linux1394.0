From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Best way to iso receive in kernel space?
Message-ID: <20021022145303.A8137@morpheus>
References: <3DB54DC5.9030205@softwarekombinat.de>
Mime-Version: 1.0
In-Reply-To: <3DB54DC5.9030205@softwarekombinat.de>; from nw@softwarekombinat.de on Tue, Oct 22, 2002 at 03:08:21PM +0200
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 22 11:54:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

* Norbert Wagner (nw@softwarekombinat.de) wrote:
> Is the new rawiso - interface someone mentioned on the list something I might be 
> able to use? ( Didn't have a look at it by now )

Yes, definitely! The exisitng raw1384 ISO API is IMHO broken and
non-functional. Please try rawiso...

Note that rawiso puts all of the protocol handling in
user-space. dv1394 etc. will be replaced with a small user-space
library that handles the packetization. It is much simpler and safer
to handle this stuff outside the kernel. (I hope V4L2 allows drivers
to be implemented in user space?)

rawiso should be portable to other kinds of 1394 cards, but it is only
implemented on ohci at the moment.

I've been neglecting the rawiso code for a while so I'll try to find
time to work on it ASAP. I am going to make a few minor changes to the
API (to better hide the layout of the ringbuffer from applications),
check that a PCILynx implementation looks possible (thoguh I don't
have specs or hardware so I can't actually write it), and then we'll
see about merging it.

Regards,
Dan



