Message-ID: <488667C0.5070708@s5r6.in-berlin.de>
Date: Wed, 23 Jul 2008 01:05:36 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: fw-ohci: TSB43AB22/A dualbuffer workaround
References: <tkrat.6a555e76ba524e73@s5r6.in-berlin.de>
	<200807221811.26653.jwilson@redhat.com>
In-Reply-To: <200807221811.26653.jwilson@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Jarod Wilson wrote:
> Still hoping we can get some confirmation of a chipset bug or a fix from TI 
> for this controller,

Well, indeed, a chipset/board bug isn't entirely ruled out yet.  But 
given that data buffers above 2G don't hurt, only descriptors do, the 
controller is definitely the primary suspect here.
-- 
Stefan Richter
-=====-==--- -=== =-===
http://arcgraph.de/sr/



