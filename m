Subject: Re: Problems with new rawISO - API.
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20021126143042.B10981@morpheus>
References: <JLEJKDDDJJPLMPDKAIMOKEPPCAAA.kuebler@ira.uka.de>
	 <1038319870.19638.267.camel@kino.dennedy.org>
	 <20021126143042.B10981@morpheus>
Message-Id: <1038339663.19637.358.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov 26 11:50:07 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Carsten K?bler <kuebler@ira.uka.de>, "Linux1394-Devel@Lists.     Sourceforge. Net" <linux1394-devel@lists.sourceforge.net>

On Tue, 2002-11-26 at 14:30, Dan Maas wrote:
> * Dan Dennedy (dan@dennedy.org) wrote:
> > Your problem is the use of start_on_cycle, second parameter to
> > raw1394_iso_xmit_start() in ISOPutter.c. Change it from 50 to -1,
> > and it iterates.
> 
> This should not be necessary anymore - rawiso should work for any
> value of starting cycle and prebuffer packets. (of course it may take
> a second to start up while it waits for the named cycle to roll
> around). If not, that is a bug in rawiso...
> 
Correct,  I just tested with start_on_cycle and it works. It must be a
combination of start_on_cycle and a callback return status of DEFER that
appears a block on raw1394_loop_iterate.





