From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Problems with new rawISO - API.
Message-ID: <20021126143042.B10981@morpheus>
References: <JLEJKDDDJJPLMPDKAIMOKEPPCAAA.kuebler@ira.uka.de> <1038319870.19638.267.camel@kino.dennedy.org>
Mime-Version: 1.0
In-Reply-To: <1038319870.19638.267.camel@kino.dennedy.org>; from dan@dennedy.org on Tue, Nov 26, 2002 at 09:11:10AM -0500
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov 26 11:31:10 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Carsten K?bler <kuebler@ira.uka.de>, "Linux1394-Devel@Lists.   Sourceforge. Net" <linux1394-devel@lists.sourceforge.net>

* Dan Dennedy (dan@dennedy.org) wrote:
> Your problem is the use of start_on_cycle, second parameter to
> raw1394_iso_xmit_start() in ISOPutter.c. Change it from 50 to -1,
> and it iterates.

This should not be necessary anymore - rawiso should work for any
value of starting cycle and prebuffer packets. (of course it may take
a second to start up while it waits for the named cycle to roll
around). If not, that is a bug in rawiso...

Regards,
Dan



