Subject: Re: Hanging on dc1394_dma_multi_capture
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <Pine.LNX.4.56.0308180926360.1475@nemesis.cs.yorku.ca>
References: <Pine.LNX.4.56.0308141502540.2333@nemesis.cs.yorku.ca>
	 <1060891904.23297.192.camel@dan>
	 <Pine.LNX.4.56.0308180844020.1517@nemesis.cs.yorku.ca>
	 <Pine.LNX.4.56.0308180926360.1475@nemesis.cs.yorku.ca>
Message-Id: <1061299913.31347.12.camel@dan>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Aug 19 06:38:04 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Hogue <hogue@cs.yorku.ca>
Cc: linux1394-devel@lists.sourceforge.net, libdc1394-devel <libdc1394-devel@lists.sourceforge.net>

On Mon, 2003-08-18 at 09:29, Andrew Hogue wrote:

> I can't grab any images even from a single camera, I'm using kernel
> 2.4.21, and the latest dc1394 code from cvs.... now the output from dmesg
> is :
> 
> ieee1394: unsolicited response packet received - np

As Time Evers pointed out, this is not a critical error. There was a
bugfix in a recent ieee1394 rev in our Subversion regarding this. I do
not know the details.

> any ideas?

Just the obvious... is your root node cycle master capable?





