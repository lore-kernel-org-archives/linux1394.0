Message-ID: <47615E00.7020404@s5r6.in-berlin.de>
Date: Thu, 13 Dec 2007 17:29:52 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: what to do with hpsb_lock
References: <6d5911bf0712130148q4e160ad3pb38bc82204c8bca6@mail.gmail.com>
	<47612BE2.2070801@s5r6.in-berlin.de>
	<001a01c83d8e$045cf370$0d16da50$@com>
In-Reply-To: <001a01c83d8e$045cf370$0d16da50$@com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Backx <ben@bbackx.com>
Cc: linux1394-devel@lists.sourceforge.net

Ben Backx wrote:
> Recompiling the kernel with the modified header might be a solution, but I'm
> thinking: can't I better implement my own 'hpsb_lock' that does exactly the
> same, but in my own code?
> I'm guessing that the actual function itself will also be removed from the
> .c file sometime? Since it's removed from the header-file and not used
> within ieee1394_transactions...

Yes, better implement your own, especially if you plan to maintain your
driver outside mainline for now.
-- 
Stefan Richter
-=====-=-=== ==-- -==-=
http://arcgraph.de/sr/



