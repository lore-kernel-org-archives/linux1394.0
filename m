From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: updated versions of satsend/satget
Message-ID: <20030121000730.A32109@morpheus>
References: <3E2338ED.4070603@keyww.com> <m3n0m42qk1.fsf@lugabout.jhcloos.org> <3E23B1AD.3010906@keyww.com> <3E2BF28F.92DE4C9F@emt.iis.fhg.de>
Mime-Version: 1.0
In-Reply-To: <3E2BF28F.92DE4C9F@emt.iis.fhg.de>; from dga@emt.iis.fhg.de on Mon, Jan 20, 2003 at 01:58:55PM +0100
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jan 20 21:09:01 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Joachim Deguara <dga@emt.iis.fhg.de>
Cc: Travis Griggs <tgriggs@keyww.com>, linux1394-devel@lists.sourceforge.net

* Joachim Deguara (dga@emt.iis.fhg.de) wrote:
> satget.c:126: too few arguments to function `raw1394_iso_recv_start'
> 
> It used to wand (handle, start_on_cycle) now it wants
> (handle,start_on_cycle,tag_mask,sync).  I included a diff. Its really
> nothing.

Sorry about that - I try very hard not to break APIs without good
reason but it seemed justified in this case :)... The extra parameters
are for tag and sync matching. You can just pass -1 to get the old
behavior.

I am hoping this will be the final API change for rawiso. New
functions might be added but the existing ones shouldn't change.

> What is the difference between the rawiso folder and trunk anyway?
> As I though that I would need rawiso for this but trunk had all the
> right parts, just a newer version of one function.

All the rawiso code has been merged into trunk. The rawiso branch
("folder") is obsolete and should be ignored.

Regards,
Dan



