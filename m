Message-ID: <4C346B44.2020407@ladisch.de>
Date: Wed, 07 Jul 2010 13:55:48 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH v3] firewire: cdev: check write quadlet request length
	to avoid buffer overflow
References: <4C29C1CA.1050705@ladisch.de>
	<tkrat.cb22c58cc57838c0@s5r6.in-berlin.de>
	<tkrat.e922615a6f88a33e@s5r6.in-berlin.de>
	<tkrat.b2582c62a3eaf0ab@s5r6.in-berlin.de>
In-Reply-To: <tkrat.b2582c62a3eaf0ab@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Stefan Richter wrote:
> [...] Thus the only problem is that a bogus write quadlet
> request with user-specified length of < 3 will put 1...4 random bytes
> into the packet payload.  But this is the user's problem then, not the
> kernel's.

But not being initialized, these are the kernel's bytes that get
disclosed.


Regards,
Clemens



