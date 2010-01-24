Date: Mon, 25 Jan 2010 00:46:42 +0100
From: =?ISO-8859-15?Q?H=E5kan_Johansson?= <f96hajo@chalmers.se>
Subject: Re: read_cycle_timer backwards for sub-cycle 0000, 0001
In-Reply-To: <tkrat.4e8598ce0a59e1b3@s5r6.in-berlin.de>
Message-ID: <alpine.DEB.1.10.1001250041250.8902@org-pc51.fy.chalmers.se>
References: <alpine.DEB.1.10.0912302251280.19198@org-pc51.fy.chalmers.se>
	<4B3BE2B7.5030301@s5r6.in-berlin.de>
	<4B4AE827.8090205@s5r6.in-berlin.de>
	<alpine.DEB.1.10.1001112115100.4054@org-pc51.fy.chalmers.se>
	<4B541DE6.7070004@ladisch.de>
	<4B546B9E.5010509@s5r6.in-berlin.de> <4B56C59A.9090902@ladisch.de>
	<alpine.DEB.1.10.1001241314270.11880@org-pc51.fy.chalmers.se>
	<tkrat.4e8598ce0a59e1b3@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="276953968-338683081-1264376811=:8902"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>, Pieter Palmers <pieterp@joow.be>

--276953968-338683081-1264376811=:8902
Content-Type: text/plain; charset="iso-8859-1"; format=flowed
Content-Transfer-Encoding: 8bit


> Next I am going to test how well Clemens' routine is able to work around
> the ALi's and NEC's (and others' VIAs') bug, i.e. what average increase
> of runtime per ioctl it is going to cost and what the maximum number of
> register read retries is going to be encountered...

When you are anyhow testing, if possible, it would be interesting to know 
what minimum cycleOffset between two reads that can be achieved by some 
chip.

Cheers,
Håkan
--276953968-338683081-1264376811=:8902--



