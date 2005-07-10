From: Christoph Hellwig <hch@infradead.org>
Subject: Re: sbp2: modprobe -r fails, module allegedly in use
Message-ID: <20050710174054.GA28623@infradead.org>
References: <42D133EE.9090204@s5r6.in-berlin.de> <20050710153126.GB14956@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20050710153126.GB14956@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jul 10 10:42:28 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux-scsi@vger.kernel.org, linux1394-devel@lists.sourceforge.net

On Sun, Jul 10, 2005 at 11:31:26AM -0400, Ben Collins wrote:
> Yeah, seems like every two months we have to change sbp2 to accomodate
> changes to the scsi layers whole reference scheme which never seems
> simple, and never stays the same.

While the implementation has changed a little the exposed interface
never changed at all since before 2.6.0.




