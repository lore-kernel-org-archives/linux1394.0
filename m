From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Problems with new rawISO - API.
Message-ID: <20021126150345.A11056@morpheus>
References: <JLEJKDDDJJPLMPDKAIMOKEPPCAAA.kuebler@ira.uka.de> <1038319870.19638.267.camel@kino.dennedy.org> <20021126143042.B10981@morpheus> <1038339663.19637.358.camel@kino.dennedy.org>
Mime-Version: 1.0
In-Reply-To: <1038339663.19637.358.camel@kino.dennedy.org>; from dan@dennedy.org on Tue, Nov 26, 2002 at 02:41:03PM -0500
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov 26 12:04:25 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Carsten K?bler <kuebler@ira.uka.de>, "Linux1394-Devel@Lists.     Sourceforge. Net" <linux1394-devel@lists.sourceforge.net>

* Dan Dennedy (dan@dennedy.org) wrote:
> Correct, I just tested with start_on_cycle and it works. It must be
> a combination of start_on_cycle and a callback return status of
> DEFER that appears a block on raw1394_loop_iterate.

Yes, I don't think DEFER works correctly. The problem is that
ISO_ACTIVITY events are edge-triggered rather than level-triggered, so
if the handler defers, then the next call to raw1394_loop_iterate will
block.

I think a solution would be to add an ioctl() or a write() event to
raw1394 that simply queues a new ISO_ACTIVITY event. So DEFER would
queue an event, and raw1394_loop_iterate would pick it up next time
around.

Regards,
Dan



