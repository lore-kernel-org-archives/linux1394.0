From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Latest dv1394 driver breaks using xine to view "live" DV streams
Message-ID: <20030517225549.A5710@morpheus>
References: <20030517220248.4c40f965.billfink@mindspring.com>
Mime-Version: 1.0
In-Reply-To: <20030517220248.4c40f965.billfink@mindspring.com>; from billfink@mindspring.com on Sat, May 17, 2003 at 10:02:48PM -0400
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat May 17 19:56:22 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bill Fink <billfink@mindspring.com>
Cc: Linux IEEE1394 Developers <linux1394-devel@lists.sourceforge.net>

* Bill Fink (billfink@mindspring.com) wrote:
> I decided to try out the latest 2.4 ieee1394 code, so pulled down
> a tarball today of branches/linux-2.4 and built it, and then discovered
> that xine no longer works with the new dv1394 driver for viewing
> 
> If it would help, I could send a diff between the working (from a
> 2.4.20-ben10 kernel) and broken versions.

Yes, it would be helpful if you could narrow down the diff that broke
your application. I don't think dv1394 has changed in a long
time. Maybe something in ohci1394 caused the problem.

Dan



