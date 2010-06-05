Message-ID: <20100605202901.24218.qmail@stuge.se>
Date: Sat, 5 Jun 2010 22:29:00 +0200
From: Peter Stuge <peter@stuge.se>
Subject: Re: [PATCH libraw1394 0/7] misc libraw1394 fixlets
References: <tkrat.d11bf14137977e95@s5r6.in-berlin.de>
	<tkrat.0a1f68f373e3e503@s5r6.in-berlin.de>
MIME-Version: 1.0
In-Reply-To: <tkrat.0a1f68f373e3e503@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Alas, after the above commits, I still get one of the following types
> of crashes at jackd shutdown when running on firewire-core and
> -ohci:

Does valgrind help if jack and ffado are built with debug symbols?


//Peter



