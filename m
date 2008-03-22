Message-ID: <47E4DDFB.4050600@s5r6.in-berlin.de>
Date: Sat, 22 Mar 2008 11:22:51 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: wait until PHY configuration packet was
	transmitted
References: <tkrat.47c2348a94015e02@s5r6.in-berlin.de>
	<200803212312.41277.jwilson@redhat.com>
In-Reply-To: <200803212312.41277.jwilson@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Jarod Wilson wrote:
> Will double-check Monday that this solves never-ending (until panic) bus

s/that/whether/? :-)

> resets with a jmicron controller in the office, but this does indeed prevent 
> a very similar looking case with a via vt6307 ohci 1.0 controller + iogear 
> hub + unibrain fire-i camera:
> 
>   http://bugzilla.kernel.org/show_bug.cgi?id=10128

The wonders of brainstorming on IRC.  Let's implement all far-off and 
weird ideas we can possibly get, distill those which don't cause 
regressions, and we will end up with perfectly working drivers. :-)
-- 
Stefan Richter
-=====-==--- --== =-==-
http://arcgraph.de/sr/



