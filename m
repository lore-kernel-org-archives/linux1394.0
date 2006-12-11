Message-ID: <457D5DF1.5040101@s5r6.in-berlin.de>
Date: Mon, 11 Dec 2006 14:32:33 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 0/3] New firewire stack
References: <20061205052229.7213.38194.stgit@dinky.boston.redhat.com>	<1165308400.2756.2.camel@localhost>
	<45758CB3.80701@redhat.com>	<20061205160530.GB6043@harddisk-recovery.com>	<20060712145650.GA4403@ucw.cz>
	<45798022.2090104@s5r6.in-berlin.de>	<59ad55d30612091144s8356d7dw7c68530238ac79e7@mail.gmail.com>	<457C042F.3040903@s5r6.in-berlin.de>
	<457C8791.9000201@redhat.com>
	<1165836839.5480.20.camel@buzzard.ncl.ac.uk>
In-Reply-To: <1165836839.5480.20.camel@buzzard.ncl.ac.uk>
Content-Type: text/plain; charset=windows-1252
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jonathan Buzzard <jonathan@buzzard.me.uk>
Cc: linux1394-devel@lists.sourceforge.net

Jonathan Buzzard wrote:
> If fw really is a problem, how about ilink, shorter than ieee1394
> and an accepted name for the standard, if primarily (only?) used by
> Sony.

"i.LINK" is how a single vendor named a specialized implementation of
IEEE 1394 (initially non-compliant, then adopted in amendment 1394a).
"ilink" is not a good choice for in-kernel API names.
-- 
Stefan Richter
-=====-=-==- ==-- -=-==
http://arcgraph.de/sr/



