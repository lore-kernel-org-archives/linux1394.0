Message-ID: <4545349C.1070009@s5r6.in-berlin.de>
Date: Mon, 30 Oct 2006 00:09:16 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: 2.6 git kernel reporting bug in knodemgrd_0 during boot
References: <76366b180610291341y7342a968ycd244753ce9bbbb7@mail.gmail.com>
	<20061029223822.GH27968@stusta.de>
In-Reply-To: <20061029223822.GH27968@stusta.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Paprocki <andrew@ishiboo.com>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org, Adrian Bunk <bunk@stusta.de>

Adrian Bunk wrote:
> On Sun, Oct 29, 2006 at 04:41:54PM -0500, Andrew Paprocki wrote:
>> I just upgraded my dev box to the latest 2.6 source via git and this
>> is now printing out in dmesg upon every boot.
...

Andrew, what was the last kernel which didn't log this?

This seems to be either a previously unknown but old problem in the
csr1212 library or a new problem outside of the ieee1394 subsystem.

> The ieee1394 maintainers (Cc'ed) might be the best contact.
...
Thanks Adrian. (I watch lkml but it's easy to miss posts due to lkml's
high traffic.)
-- 
Stefan Richter
-=====-=-==- =-=- ===-=
http://arcgraph.de/sr/



