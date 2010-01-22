Message-ID: <4B59BAAD.8040807@s5r6.in-berlin.de>
Date: Fri, 22 Jan 2010 15:48:13 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: read_cycle_timer backwards for sub-cycle 0000, 0001
References: <alpine.DEB.1.10.0912302251280.19198@org-pc51.fy.chalmers.se>	<4B3BE2B7.5030301@s5r6.in-berlin.de>	<4B4AE827.8090205@s5r6.in-berlin.de>
	<alpine.DEB.1.10.1001112115100.4054@org-pc51.fy.chalmers.se>
	<4B541DE6.7070004@ladisch.de> <4B546B9E.5010509@s5r6.in-berlin.de>
	<4B56C59A.9090902@ladisch.de> <4B573D98.1020303@joow.be>
In-Reply-To: <4B573D98.1020303@joow.be>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>, =?ISO-8859-15?Q?H=E5kan_Johansson?= <f96hajo@chalmers.se>

Pieter Palmers wrote:
> Clemens Ladisch wrote:
>> What other controllers have cycle counter problems?
> 
> NEC uPD72874.

When you have this one with you, could you check its IDs with "lspci
-nn"?  A web search finds:  "NEC Corporation uPD72874 IEEE1394 OHCI 1.1
3-port PHY-Link Ctrlr [1033:00f2] (rev 01)"
                       ^^^^ ^^^^
-- 
Stefan Richter
-=====-==-=- ---= =-==-
http://arcgraph.de/sr/



