Message-ID: <47B082F9.6020306@redhat.com>
Date: Mon, 11 Feb 2008 12:16:41 -0500
From: Jarod Wilson <jwilson@redhat.com>
MIME-Version: 1.0
Subject: Re: [PATCH 5/9] firewire: fw-sbp2: log bus_id at management request
	failures
References: <tkrat.f34e34fd91a0695f@s5r6.in-berlin.de>
	<tkrat.4fc5a11f66e8358c@s5r6.in-berlin.de>
In-Reply-To: <tkrat.4fc5a11f66e8358c@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Stefan Richter wrote:
> for easier readable logs if more than one SBP-2 device is present.
> 
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

Agree this makes for easier to follow logs, esp. with lots of devices 
(not just spb2).

Signed-off-by: Jarod Wilson <jwilson@redhat.com>

-- 
Jarod Wilson
jwilson@redhat.com



