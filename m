Subject: Re: bug in iec61883_plug_get ?
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <41B1D492.3020807@joow.be>
References: <41B1D492.3020807@joow.be>
Message-Id: <1102171520.3794.91.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Dec  4 06:51:02 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Are you sure you are passing a valid node ID?
You can not use just a simple number like 1 or 2 (the phy id). It needs
to be (0xffc0 | phyid). The upper bits set the bus id portion of the
node id.





