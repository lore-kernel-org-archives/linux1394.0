Date: Tue, 21 Feb 2012 16:49:10 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Register access failure
Message-ID: <20120221164910.4ddc4b5b@stein>
In-Reply-To: <CAH=PsmrB1w3_t3zXdFwvEkbPS29wmvMgE__-Zq-JCdtEtp4WAQ@mail.gmail.com>
References: <CAH=PsmrB1w3_t3zXdFwvEkbPS29wmvMgE__-Zq-JCdtEtp4WAQ@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Steve Kroon <kroon@sun.ac.za>
Cc: linux1394-devel@lists.sf.net

On Feb 10 Steve Kroon wrote:
> When attempting to hibernate my computer, I received the message: "Register
> access failure - please report to linux1394-devel@lists.sf.net".

Thanks for the report, and sorry for the somewhat delayed reply.  Can you
tell us which make and model your computer is and which FireWire controller
is built in (run "lspci -nn | grep 1394")?

Also, does the message appear just once or multiple times per hibernation
attempt?  And before or after?  Is the PC able to hibernate despite the
error?

Thanks,
-- 
Stefan Richter
-=====-===-- --=- =-=-=
http://arcgraph.de/sr/

