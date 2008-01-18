Message-ID: <4790B62E.8080302@s5r6.in-berlin.de>
Date: Fri, 18 Jan 2008 15:22:38 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Implementing a SBP2 device on Linux
References: <C1E68D9F9D8BDD46AEDBFE23D29F3A7302BA1F8A@Navajo.BLACKBIRD.BLACKBIRDTECH.COM>	<478F8AA0.4070607@s5r6.in-berlin.de>	<C1E68D9F9D8BDD46AEDBFE23D29F3A7302BA1F8D@Navajo.BLACKBIRD.BLACKBIRDTECH.COM>	<4790A1A3.3060900@s5r6.in-berlin.de>	<4790A441.7050401@s5r6.in-berlin.de>
	<C1E68D9F9D8BDD46AEDBFE23D29F3A7302BA1F8E@Navajo.BLACKBIRD.BLACKBIRDTECH.COM>
	<4790B4BB.3070407@s5r6.in-berlin.de>
In-Reply-To: <4790B4BB.3070407@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: John Bowen <jbowen@BlackbirdTech.com>
Cc: linux1394-devel@lists.sourceforge.net

PS:
> John Bowen wrote:
>> The device status shows "This device cannot start. (Code 10)".

Perhaps the problem is already at the FireWire I/O level of that Windows
box or with the bus as a whole, not with the disk image.

>> It doesn't seem to like the vendor and model in the configuration rom.

Endpoint's config ROM was fine for me.
-- 
Stefan Richter
-=====-==--- ---= =--=-
http://arcgraph.de/sr/



