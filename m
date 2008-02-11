Message-ID: <47B07D8B.10905@redhat.com>
Date: Mon, 11 Feb 2008 11:53:31 -0500
From: Jarod Wilson <jwilson@redhat.com>
MIME-Version: 1.0
Subject: Re: [PATCH 1/9] firewire: log GUID of new devices
References: <tkrat.f34e34fd91a0695f@s5r6.in-berlin.de>
	<tkrat.4304cda1ec1be99d@s5r6.in-berlin.de>
In-Reply-To: <tkrat.4304cda1ec1be99d@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Stefan Richter wrote:
> This should help to interpret user reports.  E.g. one can look up the
> vendor OUI (first three bytes of the GUID) and thus tell what is what.
> 
> Also simplifies the math in the GUID sysfs attribute.
> 
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

Rather liking this one, makes it much easier to figure out what's what 
without having to poke around in config roms.

Signed-off-by: Jarod Wilson <jwilson@redhat.com>

-- 
Jarod Wilson
jwilson@redhat.com



