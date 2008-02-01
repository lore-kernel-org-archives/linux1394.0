Message-ID: <47A3811C.20003@s5r6.in-berlin.de>
Date: Fri, 01 Feb 2008 21:29:16 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Bug 9870] general protection fault loading and unloading modules
References: <20080201192944.C75EF108017@picon.linux-foundation.org>
In-Reply-To: <20080201192944.C75EF108017@picon.linux-foundation.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bugme-daemon@bugzilla.kernel.org
Cc: linux1394-devel@lists.sourceforge.net

bugme-daemon@bugzilla.kernel.org wrote:
> http://bugzilla.kernel.org/show_bug.cgi?id=9870
> ------- Comment #1 from jwilson@redhat.com  2008-02-01 11:29 -------
> Of possible relevance is that when things *don't* lock up, I'm usually seeing a
> "firewire_core: BM lock failed, making local node (ffc0) root." message for the
> Via controller.

So then the time spent in the bus manager workqueue job is different and
avoids whatever race condition caused the GPF.
-- 
Stefan Richter
-=====-==--- --=- ----=
http://arcgraph.de/sr/



