Subject: Re: finding the busmgr
From: Mark Knecht <markknecht@comcast.net>
In-Reply-To: <1080336274.27032.61.camel@stevek.sncorp.intranet.com>
References: <200403261927.i2QJRWRo030617@einhorn.in-berlin.de>
	 <1080336274.27032.61.camel@stevek.sncorp.intranet.com>
Message-Id: <1080350600.3242.33.camel@marksmusic.myvnc.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Mar 26 17:24:07 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Fri, 2004-03-26 at 13:24, Steve Kinneberg wrote:

> If a node is not going to take the role of bus manager, then it has no
> business setting its BMC flag. 

Hum...I think it has to set its BMC flag. The node doesn't know if a
more capable BMC capable device is on the net. It sets its bit, then
finds out that it's not the most capable (I.e. - the 1394.1 bridge on
the bus has more capabilities) so it defers. It still has to set its BMC
bit and leave it set since after a bus reset the .1 bridge may be gone
and it will become the bus manager...

- Mark




