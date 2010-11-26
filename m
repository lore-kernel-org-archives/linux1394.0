Message-ID: <4CEFD8C3.5080708@ladisch.de>
Date: Fri, 26 Nov 2010 16:56:51 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH v3] firewire: ohci: AR rewrite
References: <4CE4E5AD.6060100@ladisch.de>	
	<1290396143.24787.1.camel@maxim-laptop>
	<4CEA73BF.6060400@ladisch.de>	 <1290485181.6743.12.camel@MAIN>
	<4CEB96D1.6010102@ladisch.de>	 <4CECBDCA.4000208@ladisch.de>
	<1290676656.4130.14.camel@maxim-laptop>	
	<4CEE3897.9060508@ladisch.de> <20101125152645.2cf9a0be@stein>	
	<1290725186.31337.1.camel@maxim-laptop>
	<4CEF686B.4020604@ladisch.de>
	<1290784267.13342.4.camel@maxim-laptop>
In-Reply-To: <1290784267.13342.4.camel@maxim-laptop>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Maxim Levitsky <maximlevitsky@gmail.com>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

Maxim Levitsky wrote:
> I can still see RCODE_BUSY errors sometimes, not very often though.
> 64K here eliminates these errors completely.
> This is most likely due to nouveau drivers and lowest perf level I use
> to lower card temperature.
> That increases latencies too much I think.

32 KB / 50 MB/s = 0.7 ms
64 KB / 50 MB/s = 1.3 ms

These maximum tasklet latencies will be even worse for S800.


Regards,
Clemens



