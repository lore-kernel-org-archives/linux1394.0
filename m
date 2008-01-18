Message-ID: <479110E6.9040707@s5r6.in-berlin.de>
Date: Fri, 18 Jan 2008 21:49:42 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: current fw-sbp2 stability
References: <478D49F6.6000201@s5r6.in-berlin.de> <4791083D.2080203@redhat.com>
	<47911061.1020705@s5r6.in-berlin.de>
In-Reply-To: <47911061.1020705@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Jarod Wilson wrote:
>> for a short-term fw-sbp2 fix, we could simply
>> slap an extra zero onto SPB2_ORB_TIMEOUT to give it the same value as the old
>> stack.
> 
> Or multiply it by ten if it is for a login ORB.
> 
> 2s should be fine for reconnect; sbp2 uses 1s there.
> logout should also have at most 2s timeout, better 1s.

Otherwise, logout will needlessly clog the sbp2 workqueue thread.
-- 
Stefan Richter
-=====-==--- ---= =--=-
http://arcgraph.de/sr/



