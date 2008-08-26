Message-ID: <48B4811F.7010105@s5r6.in-berlin.de>
Date: Wed, 27 Aug 2008 00:18:07 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 3/3] firewire: Consolidate packet-per-buffer payloads
References: <1219726887.9741.32.camel@pisces.mit.edu>
	<1219727449.9741.42.camel@pisces.mit.edu>
In-Reply-To: <1219727449.9741.42.camel@pisces.mit.edu>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: linux1394-devel@lists.sourceforge.net

David Moore wrote:
> - I have successfully tested these patches using IIDC cameras and both
> packet-per-buffer and dual-buffer mode on my TI controller.  However,
> considering the large extent of the change, I would really appreciate
> testing on other controllers and other applications, such as dvgrab,
> avc, or audio applications which I have not tested.

I will try to set aside some time for tests with DV later this week. 
Alas I feel unable to give solid technical comments, as always with 
everything isochronous.

(But one thing which I will try to do is to look at what's left in the 
tasklet after your patches.  Perhaps there are parts which can be 
sensibly moved into the irq_handler, for the reasons that Pieter 
mentioned here recently.)
-- 
Stefan Richter
-=====-==--- =--- ==-==
http://arcgraph.de/sr/



