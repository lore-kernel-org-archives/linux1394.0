From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: rawiso update & documentation
Message-ID: <20021029193325.A24026@morpheus>
References: <20021025233437.A15431@morpheus> <20021027171303.A19648@morpheus> <20021028225631.A22518@morpheus> <3DBEBCB5.2010703@keyww.com>
Mime-Version: 1.0
In-Reply-To: <3DBEBCB5.2010703@keyww.com>; from tgriggs@keyww.com on Tue, Oct 29, 2002 at 08:52:05AM -0800
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 29 16:34:03 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@keyww.com>
Cc: linux1394-devel@lists.sourceforge.net

* Travis Griggs (tgriggs@keyww.com) wrote:
> You, no doubt, expected the following results, but just so you're aware. 
> I have dl'd the latest and rebuilt. At this point howdysend and howdyget 
> are still not working. No big surprise really, I'll look forward to the 
> merged libraw later in the week.

OK, roger.

Maybe while I'm gone, try modifying the dvin.c and dvout.c I sent to
the list. I *know* these work fine, I tested them myself.

It could be as simple as not passing -1 as the starting cycle to
raw1394_iso_xmit_start(). (libraw neglects to choose the proper cycle
in that case)

Regards,
Dan



