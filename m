Message-ID: <46AE10D0.9090908@s5r6.in-berlin.de>
Date: Mon, 30 Jul 2007 18:24:48 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: fw-sbp2 can not login to momobay
References: <20070630193711.GA10325@suse.de>	<4686DF54.8060705@s5r6.in-berlin.de>
	<20070701124936.GA15561@suse.de>
	<4687B458.2040804@s5r6.in-berlin.de>
In-Reply-To: <4687B458.2040804@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Olaf Hering <olh@suse.de>
Cc: linux1394-devel@lists.sourceforge.net

I wrote on 2007-07-01: (What, one month ago?)
> looking once more into the spec I see that we can't send a logout.
> 
> The logout requires the login_ID of the previous login, which we don't
> have.  The only chances to get out of this are [...]

Since I have the Momobay CX-1 myself, I could simply change the fw-sbp2
driver to not log out when the driver is unloaded to simulate your
scenario.  Then I could directly try the various possibilities.  It's
just that I currently don't have much spare time.
-- 
Stefan Richter
-=====-=-=== -=== ====-
http://arcgraph.de/sr/



