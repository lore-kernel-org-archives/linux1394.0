Message-ID: <479A6737.20106@s5r6.in-berlin.de>
Date: Fri, 25 Jan 2008 23:48:23 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [RFC PATCH] Use device-provided orb timeout for login attempts
References: <200801251319.50596.jwilson@redhat.com>
	<200801251340.29581.jwilson@redhat.com>
	<479A6585.9040609@s5r6.in-berlin.de>
In-Reply-To: <479A6585.9040609@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Jarod Wilson wrote:
>>> - Should we bother with the notification if we override the timeout
>>>   value provided by the device config rom?
> 
> I think so, yes.

Perhaps only if the ROM's value was bigger than what we chose though.
If the target says 3s and we choose 5s, then that's not so interesting.
-- 
Stefan Richter
-=====-==--- ---= ==--=
http://arcgraph.de/sr/



