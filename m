From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: effects on libdc1394?
Message-ID: <20030302214221.A2310@morpheus>
References: <3E627061.9010005@cs.unc.edu>
Mime-Version: 1.0
In-Reply-To: <3E627061.9010005@cs.unc.edu>; from hensley@cs.unc.edu on Sun, Mar 02, 2003 at 03:58:09PM -0500
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Mar  2 18:45:17 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Justin Hensley <hensley@cs.unc.edu>
Cc: linux1394-devel@lists.sourceforge.net

* Justin Hensley (hensley@cs.unc.edu) wrote:
> Will the latest linux1394 code (2.4 kernel) still work with libdc1394? 

It should work fine. (libdv1394 uses raw1394 and video1394, both are
stable drivers)

> What about rawiso support?

Eventually I would like to enhance rawiso so that it can replace all
uses of video1394, however more work still needs to be done before
that can happen. (libdc1394 needs a contiguous-data reception mode,
and slightly more control over the packet queue than rawiso currently
allows).

Regards,
Dan



