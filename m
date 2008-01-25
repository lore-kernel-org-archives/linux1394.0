Message-ID: <479A1AB1.9010408@s5r6.in-berlin.de>
Date: Fri, 25 Jan 2008 18:21:53 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 4/4 update] firewire: fw-core: react on bus resets while
	the config ROM is being fetched
References: <tkrat.66a8b3070e07d80f@s5r6.in-berlin.de>	<4798E664.2040405@redhat.com>	<tkrat.34be174a07a7f85e@s5r6.in-berlin.de>
	<200801251216.35291.jwilson@redhat.com>
In-Reply-To: <200801251216.35291.jwilson@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>, Nick Piggin <nickpiggin@59.167.57.211>, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Jarod Wilson wrote:
> On Friday 25 January 2008 11:53:49 am Stefan Richter wrote:
>> Update:  Barrier stays.
> 
> This is essentially what I've been beating on locally, and I've yet to hit 
> another config rom read failure with it.
> 
> Signed-off-by: Jarod Wilson <jwilson@redhat.com>

Thanks.  I already pushed to linux1394-2.6.git but I will add your
sign-off before I ask Linus to pull.
-- 
Stefan Richter
-=====-==--- ---= ==--=
http://arcgraph.de/sr/



