Message-ID: <4792D15C.9090902@redhat.com>
Date: Sat, 19 Jan 2008 23:43:08 -0500
From: Jarod Wilson <jwilson@redhat.com>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: fw-sbp2: skip unnecessary logout
References: <tkrat.ac5a36b212d922e4@s5r6.in-berlin.de>
In-Reply-To: <tkrat.ac5a36b212d922e4@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Don't attempt to send a logout ORB if the target was already unplugged
> or had its link switched off.  If two targets are attached, this
> enhances the chance to quickly reconnect to the remaining target when
> one target is plugged out.
> 
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> ---
> 
> This obsoletes patch "fw-sbp2: quiet logout errors on device removal".

Definitely seems like the right thing to do here, and then yeah, we don't miss
out on logging actual logout errors.

Acked-by: Jarod Wilson <jwilson@redhat.com>

-- 
Jarod Wilson
jwilson@redhat.com




