From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: ISO testing problems
Message-ID: <20021106225749.A6815@morpheus>
References: <3DC2E026.3070203@keyww.com>
Mime-Version: 1.0
In-Reply-To: <3DC2E026.3070203@keyww.com>; from tgriggs@keyww.com on Fri, Nov 01, 2002 at 12:12:22PM -0800
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov  6 19:59:05 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@keyww.com>
Cc: Linux1394 <linux1394-devel@lists.sourceforge.net>

Hi Travis, good news for you. I've done some more work on rawiso. Your
howdyget and howdysend programs work fine now. (with the one change
that your xmit/recv packet handlers should return zero if there is no
error). 

You'll need to get the latest code from SVN for both ieee1394 (main
trunk) and libraw1394 (rawiso branch).

I didn't have two PCs to test this with, so I tested it using two
FireWire cards in the same PC with a cable looped between them. I'm
pretty sure this is an accurate enough simulation.

Regards,
Dan



