From: Patrick Mansfield <patmans@us.ibm.com>
Subject: Re: oops when removing sbp2 module
Message-ID: <20031005203606.A3829@beaverton.ibm.com>
References: <16256.6322.388402.857084@cargo.ozlabs.ibm.com> <20031005074902.A26284@beaverton.ibm.com> <16256.56491.671416.205944@cargo.ozlabs.ibm.com>
Mime-Version: 1.0
In-Reply-To: <16256.56491.671416.205944@cargo.ozlabs.ibm.com>; from paulus@samba.org on Mon, Oct 06, 2003 at 01:08:27PM +1000
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct  5 20:38:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Paul Mackerras <paulus@samba.org>
Cc: linux-kernel@vger.kernel.org, linux-scsi@vger.kernel.org, linux1394-devel@lists.sourceforge.net

On Mon, Oct 06, 2003 at 01:08:27PM +1000, Paul Mackerras wrote:

> That fixes it, it no longer oopses on removing sbp2.  As before I get
> a message saying "Device 'fw-host0' does not have a release()
> function, it is broken and must be fixed."  I assume that is a problem
> with the sbp2 module.
> 
> The code in the patch looks a little worrying to me, though.  Is there
> some lock we have taken to ensure that no other process could be
> modifying sdev->access_count at the same time?  Also, what is to stop
> some other process from noticing that sdev->access_count is 0 and
> calling device_del(&sdev->sdev_gendev) ?

Yes, it's a known problem, there is also a comment in the code, Christoph
was working on it.

-- Patrick Mansfield



